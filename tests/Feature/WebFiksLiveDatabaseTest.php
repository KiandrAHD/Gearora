<?php

namespace Tests\Feature;

use App\Services\WebFiksDatabaseService;
use Database\Seeders\WebFiksSeeder;
use Illuminate\Foundation\Testing\RefreshDatabaseState;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Tests\TestCase;

class WebFiksLiveDatabaseTest extends TestCase
{
    private WebFiksDatabaseService $webFiksDb;

    protected function setUp(): void
    {
        parent::setUp();
        $this->webFiksDb = app(WebFiksDatabaseService::class);
        $this->webFiksDb->recreateErd12Schema(true);
        $this->seed(WebFiksSeeder::class);
    }

    protected function tearDown(): void
    {
        DB::disconnect();
        RefreshDatabaseState::$migrated = false;
        parent::tearDown();
    }

    public function test_database_has_exact_12_erd_tables_and_hydrates_pages(): void
    {
        $tables = Schema::getTableListing(schemaQualified: false);
        sort($tables);

        $expected = WebFiksDatabaseService::ERD_TABLES;
        sort($expected);

        $this->assertCount(12, $tables);
        $this->assertSame($expected, $tables);

        $this->assertSame(24, DB::table('produk')->count());
        $this->assertSame(7, DB::table('kategori_produk')->count());
        $this->assertSame(5, DB::table('pemesanan')->where('jenis_pemesanan', 'Sewa')->count());
        $this->assertSame(4, DB::table('pemesanan')->where('jenis_pemesanan', 'Beli')->count());
        $this->assertSame(7, DB::table('users')->count());

        $this->get('/')
            ->assertOk()
            ->assertSee('Eiger Stormhaven')
            ->assertSee('INITIAL_LIVE_DB_STATE');

        $this->get('/admin-panel')
            ->assertOk()
            ->assertSee('Eiger Stormhaven');
    }

    public function test_customer_rental_decrements_stock_and_cancel_restores_stock(): void
    {
        $product = DB::table('produk')->where('nama_produk', 'Eiger Stormhaven')->first();
        $this->assertNotNull($product);

        $sizesBefore = $this->webFiksDb->parseSizeOptions($product->opsi_ukuran);
        $size4P = collect($sizesBefore)->firstWhere('label', '4P');
        $this->assertSame(4, $size4P['stock']);

        // Rent 2 units -> stock 4P drops 4 -> 2
        $res = $this->postJson(route('webfiks.orders.store'), [
            'tx_type' => 'sewa',
            'product_id' => $product->id_produk,
            'size_label' => '4P',
            'qty' => 2,
            'start_date' => '2026-12-10',
            'end_date' => '2026-12-12',
            'payment_method' => 'QRIS',
        ])->assertOk()->assertJsonPath('ok', true);

        $orderId = $res->json('orderId');
        $freshProd = DB::table('produk')->where('id_produk', $product->id_produk)->first();
        $sizesAfter = $this->webFiksDb->parseSizeOptions($freshProd->opsi_ukuran);
        $this->assertSame(2, collect($sizesAfter)->firstWhere('label', '4P')['stock']);
        $this->assertDatabaseHas('pemesanan', ['id_pemesanan' => $orderId, 'jenis_pemesanan' => 'Sewa']);
        $this->assertDatabaseHas('detail_pemesanan', [
            'id_pemesanan' => $orderId,
            'id_produk' => $product->id_produk,
            'ukuran_dipilih' => '4P',
            'jumlah' => 2,
        ]);

        // Overselling more than remaining 2 units is rejected
        $this->postJson(route('webfiks.orders.store'), [
            'tx_type' => 'sewa',
            'product_id' => $product->id_produk,
            'size_label' => '4P',
            'qty' => 5,
            'start_date' => '2026-12-10',
            'end_date' => '2026-12-12',
        ])->assertStatus(422)->assertJsonPath('ok', false);

        // Cancel order -> stock returns 2 -> 4
        $this->postJson(route('webfiks.orders.cancel', $orderId))
            ->assertOk()
            ->assertJsonPath('ok', true);

        $restoredProd = DB::table('produk')->where('id_produk', $product->id_produk)->first();
        $sizesRestored = $this->webFiksDb->parseSizeOptions($restoredProd->opsi_ukuran);
        $this->assertSame(4, collect($sizesRestored)->firstWhere('label', '4P')['stock']);
        $this->assertDatabaseHas('pemesanan', [
            'id_pemesanan' => $orderId,
            'status_pemesanan' => 'Dibatalkan',
        ]);
    }

    public function test_gudang_and_admin_return_restore_stock_once_and_record_penalty(): void
    {
        $product = DB::table('produk')->where('nama_produk', 'Osprey Atmos AG')->first();
        $this->assertNotNull($product);

        $sizes = $this->webFiksDb->parseSizeOptions($product->opsi_ukuran);
        $initialStock = collect($sizes)->firstWhere('label', '65L (M/L)')['stock'];

        $createRes = $this->postJson(route('webfiks.orders.store'), [
            'tx_type' => 'sewa',
            'product_id' => $product->id_produk,
            'size_label' => '65L (M/L)',
            'qty' => 1,
            'start_date' => '2026-12-05',
            'end_date' => '2026-12-07',
            'payment_method' => 'Transfer BCA',
        ])->assertOk();

        $orderId = $createRes->json('orderId');

        // Gudang inspects physical return -> stock goes back to initialStock
        $this->postJson(route('webfiks.orders.return', $orderId), [
            'stage' => 'gudang',
            'cond_type' => 'Baik & Lengkap',
            'note' => 'Lengkap semua komponen',
        ])->assertOk();

        $afterGudang = $this->webFiksDb->parseSizeOptions(
            DB::table('produk')->where('id_produk', $product->id_produk)->value('opsi_ukuran')
        );
        $this->assertSame($initialStock, collect($afterGudang)->firstWhere('label', '65L (M/L)')['stock']);

        // Admin finalizes return with 1 late day -> stock MUST NOT double increment
        $this->postJson(route('webfiks.orders.return', $orderId), [
            'stage' => 'admin',
            'late_days' => 1,
            'cond_type' => 'Baik',
            'cond_fee' => 0,
        ])->assertOk();

        $afterAdmin = $this->webFiksDb->parseSizeOptions(
            DB::table('produk')->where('id_produk', $product->id_produk)->value('opsi_ukuran')
        );
        $this->assertSame($initialStock, collect($afterAdmin)->firstWhere('label', '65L (M/L)')['stock']);
        $this->assertDatabaseHas('pemesanan', [
            'id_pemesanan' => $orderId,
            'status_pemesanan' => 'Selesai',
        ]);
        $this->assertDatabaseHas('pengembalian', [
            'hari_terlambat' => 1,
        ]);
    }

    public function test_admin_product_category_and_user_crud_persist_and_delete_in_database(): void
    {
        // 1. Create Product
        $createProd = $this->postJson(route('webfiks.products.store'), [
            'name' => 'Deuter Futura Pro 40L',
            'brand' => 'DEUTER',
            'category' => 'Carrier',
            'rent_price' => 65000,
            'buy_price' => 1650000,
            'specs' => 'Aircomfort Sensic Pro Mesh',
            'size_options' => [
                ['label' => '36L', 'stock' => 3],
                ['label' => '40L', 'stock' => 5],
            ],
        ])->assertOk();

        $newProdId = $createProd->json('productId');
        $this->assertDatabaseHas('produk', [
            'id_produk' => $newProdId,
            'nama_produk' => 'Deuter Futura Pro 40L',
            'merek' => 'DEUTER',
            'stok' => 8,
        ]);

        // 2. Update Product & Sizes
        $this->putJson(route('webfiks.products.update', $newProdId), [
            'name' => 'Deuter Futura Pro 42L',
            'brand' => 'DEUTER',
            'category' => 'Carrier',
            'rent_price' => 70000,
            'buy_price' => 1750000,
            'specs' => 'Updated Spec',
            'size_options' => [
                ['label' => '42L', 'stock' => 7],
            ],
        ])->assertOk();

        $this->assertDatabaseHas('produk', [
            'id_produk' => $newProdId,
            'nama_produk' => 'Deuter Futura Pro 42L',
            'stok' => 7,
        ]);

        // 3. Delete Product -> must disappear from database
        $this->deleteJson(route('webfiks.products.destroy', $newProdId))->assertOk();
        $this->assertDatabaseMissing('produk', ['id_produk' => $newProdId]);

        // 4. Category Create & Delete
        $this->postJson(route('webfiks.categories.store'), [
            'name' => 'Hammock & Flysheet',
            'desc' => 'Hammock ultralight & tarp.',
        ])->assertOk();

        $cat = DB::table('kategori_produk')->where('nama_kategori', 'Hammock & Flysheet')->first();
        $this->assertNotNull($cat);
        $this->deleteJson(route('webfiks.categories.destroy', $cat->id_kategori))->assertOk();
        $this->assertDatabaseMissing('kategori_produk', ['id_kategori' => $cat->id_kategori]);

        // 5. User Create, Register & Delete
        $this->postJson(route('webfiks.users.store'), [
            'name' => 'Dimas Gudang',
            'email' => 'dimas.test@gearora.id',
            'role' => 'petugas_gudang',
        ])->assertOk();

        $usr = DB::table('users')->where('email', 'dimas.test@gearora.id')->first();
        $this->assertNotNull($usr);
        $this->deleteJson(route('webfiks.users.destroy', $usr->id_user))->assertOk();
        $this->assertDatabaseMissing('users', ['id_user' => $usr->id_user]);

        $this->postJson(route('webfiks.auth.register'), [
            'name' => 'Nadia Tester',
            'email' => 'nadia.tester@gearora.id',
            'phone' => '081299988877',
            'address' => 'Purwokerto Utara',
            'password' => 'rahasia123',
        ])->assertOk()->assertJsonPath('ok', true);

        $regUser = DB::table('users')->where('email', 'nadia.tester@gearora.id')->first();
        $this->assertNotNull($regUser);
        $this->assertDatabaseHas('pelanggan', [
            'id_user' => $regUser->id_user,
            'alamat' => 'Purwokerto Utara',
        ]);
    }

    public function test_unregistered_account_and_wrong_password_cannot_login(): void
    {
        $this->postJson(route('webfiks.auth.login'), [
            'email' => 'belum.pernah.daftar@gmail.com',
            'password' => 'asal1234',
            'mode' => 'password',
        ])->assertStatus(422)->assertJsonPath('ok', false);

        $this->postJson(route('webfiks.auth.login'), [
            'email' => 'kiandra@gearora.id',
            'password' => 'salahpassword',
            'mode' => 'password',
        ])->assertStatus(422)->assertJsonPath('ok', false);

        $this->postJson(route('webfiks.auth.login'), [
            'email' => 'admin',
            'password' => '123456',
            'mode' => 'password',
        ])->assertOk()->assertJsonPath('ok', true)->assertJsonPath('role', 'admin');

        $this->postJson(route('webfiks.auth.login'), [
            'email' => 'kiandra@gearora.id',
            'password' => '123456',
            'mode' => 'password',
        ])->assertOk()->assertJsonPath('ok', true)->assertJsonPath('role', 'admin');

        $this->postJson(route('webfiks.auth.login'), [
            'email' => 'gudang',
            'password' => '123456',
            'mode' => 'password',
        ])->assertOk()->assertJsonPath('ok', true)->assertJsonPath('role', 'gudang');

        $this->postJson(route('webfiks.auth.login'), [
            'email' => 'owner',
            'password' => '123456',
            'mode' => 'password',
        ])->assertOk()->assertJsonPath('ok', true)->assertJsonPath('role', 'owner');
    }

    public function test_all_remaining_admin_crud_and_retail_purchase_sync_to_12_tables(): void
    {
        // 1. Update Category -> kategori_produk
        $cat = DB::table('kategori_produk')->first();
        $this->putJson(route('webfiks.categories.update', $cat->id_kategori), [
            'name' => 'Tenda Ekspedisi',
            'desc' => 'Tenda double-layer.',
        ])->assertOk();
        $this->assertDatabaseHas('kategori_produk', [
            'id_kategori' => $cat->id_kategori,
            'nama_kategori' => 'Tenda Ekspedisi',
        ]);

        // 2. Update Stock & Condition -> produk + stok_barang
        $prod = DB::table('produk')->where('nama_produk', 'Eiger Stormhaven')->first();
        $this->putJson(route('webfiks.products.stock', $prod->id_produk), [
            'condition' => 'Baik · Lulus Inspeksi Lengkap',
            'stocks' => [5, 6, 3],
        ])->assertOk();
        $this->assertDatabaseHas('produk', [
            'id_produk' => $prod->id_produk,
            'kondisi' => 'Baik · Lulus Inspeksi Lengkap',
            'stok' => 14,
        ]);
        $this->assertDatabaseHas('stok_barang', [
            'id_produk' => $prod->id_produk,
            'jenis_perubahan' => 'PENYESUAIAN',
        ]);

        // 3. Advance Order Status -> pemesanan + stok_barang + pembayaran
        $pending = DB::table('pemesanan')->where('jenis_pemesanan', 'Sewa')->where('status_pemesanan', 'Diajukan')->first();
        $this->postJson(route('webfiks.orders.status', $pending->id_pemesanan), [
            'status' => 'Dikonfirmasi',
        ])->assertOk();
        $this->assertDatabaseHas('pemesanan', [
            'id_pemesanan' => $pending->id_pemesanan,
            'status_pemesanan' => 'Dikonfirmasi',
        ]);

        // 4. Record Payment -> pembayaran
        $this->postJson(route('webfiks.payments.store'), [
            'order_id' => $pending->id_pemesanan,
            'type' => 'Pelunasan Sisa (50%)',
            'method' => 'QRIS',
            'amount' => 100000,
        ])->assertOk();
        $this->assertDatabaseHas('pembayaran', [
            'id_pemesanan' => $pending->id_pemesanan,
            'jenis_pembayaran' => 'Pelunasan Sisa (50%)',
            'metode_pembayaran' => 'QRIS',
            'jumlah_bayar' => 100000,
        ]);

        // 5. Update Guide -> panduan_penggunaan
        $this->putJson(route('webfiks.products.guide', $prod->id_produk), [
            'guide_title' => 'Panduan Stormhaven Revisi',
            'guide_warning' => 'Jemur sebelum lipat.',
            'guide_steps' => [['step' => '01', 'desc' => 'Pasang pasak.']],
        ])->assertOk();
        $this->assertDatabaseHas('panduan_penggunaan', [
            'id_produk' => $prod->id_produk,
            'judul' => 'Panduan Stormhaven Revisi',
        ]);

        // 6. Store & Delete Recommendation -> aturan_rekomendasi + detail_rekomendasi
        $this->postJson(route('webfiks.recommendations.store'), [
            'title' => 'GUNUNG SINDORO · 2H1M',
            'gear' => '1x Eiger Stormhaven (4P)',
        ])->assertOk();
        $rule = DB::table('aturan_rekomendasi')->where('nama_paket', 'GUNUNG SINDORO · 2H1M')->first();
        $this->assertNotNull($rule);
        $this->assertDatabaseHas('detail_rekomendasi', [
            'id_aturan' => $rule->id_aturan,
            'id_produk' => $prod->id_produk,
        ]);
        $this->deleteJson(route('webfiks.recommendations.destroy', $rule->id_aturan))->assertOk();
        $this->assertDatabaseMissing('aturan_rekomendasi', ['id_aturan' => $rule->id_aturan]);

        // 7. Update User Role & Active -> users
        $salman = DB::table('users')->where('email', 'salman.gudang@gearora.id')->first();
        $this->patchJson(route('webfiks.users.update', $salman->id_user), [
            'role' => 'admin',
            'active' => false,
        ])->assertOk();
        $this->assertDatabaseHas('users', [
            'id_user' => $salman->id_user,
            'role' => 'admin',
            'status_aktif' => 0,
        ]);

        // 8. Retail Purchase (Beli) -> pemesanan(Beli) + detail_pemesanan + pembayaran + stok_barang
        $this->postJson(route('webfiks.orders.store'), [
            'tx_type' => 'beli',
            'product_id' => $prod->id_produk,
            'size_label' => '4P',
            'qty' => 1,
            'payment_method' => 'Transfer BCA',
        ])->assertOk()->assertJsonPath('txType', 'beli');
        $this->assertDatabaseHas('pemesanan', ['jenis_pemesanan' => 'Beli']);
        $this->assertDatabaseHas('stok_barang', [
            'id_produk' => $prod->id_produk,
            'jenis_perubahan' => 'TERJUAL',
        ]);

        // 9. Profile Update -> users + pelanggan
        $this->putJson(route('webfiks.profile.update'), [
            'name' => 'Heikmatiar Update',
            'email' => '541251139@student.smktelkom-pwt.sch.id',
            'phone' => '081111222333',
            'address' => 'Purwokerto Baru',
        ])->assertOk();
        $this->assertDatabaseHas('users', ['nama_lengkap' => 'Heikmatiar Update', 'no_hp' => '081111222333']);
        $this->assertDatabaseHas('pelanggan', ['alamat' => 'Purwokerto Baru']);
    }
}
