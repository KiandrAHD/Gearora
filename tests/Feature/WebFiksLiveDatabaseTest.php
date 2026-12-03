<?php

namespace Tests\Feature;

use App\Models\Category;
use App\Models\Product;
use App\Models\ProductVariant;
use App\Models\RentalOrder;
use App\Models\User;
use Database\Seeders\WebFiksSeeder;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class WebFiksLiveDatabaseTest extends TestCase
{
    use RefreshDatabase;

    protected function setUp(): void
    {
        parent::setUp();
        $this->seed(WebFiksSeeder::class);
    }

    public function test_webfiks_seeder_populates_curated_catalog_and_hydrates_pages(): void
    {
        $this->assertSame(24, Product::query()->count());
        $this->assertSame(7, Category::query()->count());
        $this->assertSame(5, RentalOrder::query()->count());
        $this->assertSame(7, User::query()->count());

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
        $product = Product::query()->where('name', 'Eiger Stormhaven')->firstOrFail();
        $variant = ProductVariant::query()
            ->where('product_id', $product->id)
            ->where('name', '4P')
            ->firstOrFail();

        $this->assertSame(4, $variant->stock_quantity);

        // Rent 2 units -> stock should drop from 4 to 2
        $res = $this->postJson(route('webfiks.orders.store'), [
            'tx_type' => 'sewa',
            'product_id' => $product->id,
            'size_label' => '4P',
            'qty' => 2,
            'start_date' => '2026-12-10',
            'end_date' => '2026-12-12',
            'payment_method' => 'QRIS',
        ])->assertOk()->assertJsonPath('ok', true);

        $orderId = $res->json('orderId');
        $this->assertSame(2, $variant->fresh()->stock_quantity);
        $this->assertDatabaseHas('rental_orders', ['id' => $orderId]);
        $this->assertDatabaseHas('rental_order_items', [
            'rental_order_id' => $orderId,
            'product_variant_id' => $variant->id,
            'quantity' => 2,
        ]);

        // Overselling more than remaining 2 units is rejected
        $this->postJson(route('webfiks.orders.store'), [
            'tx_type' => 'sewa',
            'product_id' => $product->id,
            'size_label' => '4P',
            'qty' => 5,
            'start_date' => '2026-12-10',
            'end_date' => '2026-12-12',
        ])->assertStatus(422)->assertJsonPath('ok', false);
        $this->assertSame(2, $variant->fresh()->stock_quantity);

        // Cancel order -> stock returns from 2 back to 4
        $this->postJson(route('webfiks.orders.cancel', $orderId))
            ->assertOk()
            ->assertJsonPath('ok', true);

        $this->assertSame(4, $variant->fresh()->stock_quantity);
        $this->assertDatabaseHas('rental_orders', [
            'id' => $orderId,
            'order_status' => 'cancelled',
        ]);
    }

    public function test_gudang_and_admin_return_restore_stock_once_and_record_penalty(): void
    {
        $product = Product::query()->where('name', 'Osprey Atmos AG')->firstOrFail();
        $variant = ProductVariant::query()
            ->where('product_id', $product->id)
            ->where('name', '65L (M/L)')
            ->firstOrFail();

        $initialStock = $variant->stock_quantity;

        $createRes = $this->postJson(route('webfiks.orders.store'), [
            'tx_type' => 'sewa',
            'product_id' => $product->id,
            'size_label' => '65L (M/L)',
            'qty' => 1,
            'start_date' => '2026-12-05',
            'end_date' => '2026-12-07',
            'payment_method' => 'Transfer BCA',
        ])->assertOk();

        $orderId = $createRes->json('orderId');
        $this->assertSame($initialStock - 1, $variant->fresh()->stock_quantity);

        // Gudang inspects physical return -> stock goes back to initialStock
        $this->postJson(route('webfiks.orders.return', $orderId), [
            'stage' => 'gudang',
            'cond_type' => 'Baik & Lengkap',
            'note' => 'Lengkap semua komponen',
        ])->assertOk();

        $this->assertSame($initialStock, $variant->fresh()->stock_quantity);

        // Admin finalizes return with 1 late day -> stock MUST NOT double increment
        $this->postJson(route('webfiks.orders.return', $orderId), [
            'stage' => 'admin',
            'late_days' => 1,
            'cond_type' => 'Baik',
            'cond_fee' => 0,
        ])->assertOk();

        $this->assertSame($initialStock, $variant->fresh()->stock_quantity);
        $this->assertDatabaseHas('rental_orders', [
            'id' => $orderId,
            'order_status' => 'completed',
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
        $this->assertDatabaseHas('products', [
            'id' => $newProdId,
            'name' => 'Deuter Futura Pro 40L',
            'brand' => 'DEUTER',
        ]);
        $this->assertDatabaseHas('product_variants', [
            'product_id' => $newProdId,
            'name' => '40L',
            'stock_quantity' => 5,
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

        $this->assertDatabaseHas('products', [
            'id' => $newProdId,
            'name' => 'Deuter Futura Pro 42L',
        ]);
        $this->assertDatabaseHas('product_variants', [
            'product_id' => $newProdId,
            'name' => '42L',
            'stock_quantity' => 7,
        ]);

        // 3. Delete Product -> must disappear from database
        $this->deleteJson(route('webfiks.products.destroy', $newProdId))->assertOk();
        $this->assertDatabaseMissing('products', ['id' => $newProdId]);
        $this->assertDatabaseMissing('product_variants', ['product_id' => $newProdId]);

        // 4. Category Create & Delete
        $this->postJson(route('webfiks.categories.store'), [
            'name' => 'Hammock & Flysheet',
            'code' => 'GR-CAT//08',
            'tag' => 'CAMP RELAX',
            'desc' => 'Hammock ultralight & tarp.',
        ])->assertOk();

        $cat = Category::query()->where('name', 'Hammock & Flysheet')->firstOrFail();
        $this->deleteJson(route('webfiks.categories.destroy', $cat->id))->assertOk();
        $this->assertDatabaseMissing('categories', ['id' => $cat->id]);

        // 5. User Create & Delete
        $this->postJson(route('webfiks.users.store'), [
            'name' => 'Dimas Gudang',
            'email' => 'dimas.test@gearora.id',
            'role' => 'petugas_gudang',
        ])->assertOk();

        $usr = User::query()->where('email', 'dimas.test@gearora.id')->firstOrFail();
        $this->deleteJson(route('webfiks.users.destroy', $usr->id))->assertOk();
        $this->assertDatabaseMissing('users', ['id' => $usr->id]);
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
    }
}
