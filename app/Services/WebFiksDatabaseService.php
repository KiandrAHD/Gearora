<?php

namespace App\Services;

use Carbon\Carbon;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Str;

/**
 * Mengelola seluruh koneksi database GEARORA agar 1:1 dengan 12 entitas pada ERD.
 */
class WebFiksDatabaseService
{
    /** @var array<int, string> */
    public const ERD_TABLES = [
        'users',
        'pelanggan',
        'kategori_produk',
        'produk',
        'stok_barang',
        'pemesanan',
        'detail_pemesanan',
        'pembayaran',
        'pengembalian',
        'panduan_penggunaan',
        'aturan_rekomendasi',
        'detail_rekomendasi',
    ];

    /** @var array<string, array<string, string>> */
    private const CURATED_CATEGORY_META = [
        'Tenda & Shelter' => [
            'id' => 'Tenda',
            'code' => 'GR-CAT//01',
            'elev' => '2.500–3.700 MDPL',
            'tag' => 'STORM SHELTER',
            'img' => '/images/products/tenda/1-tenda-1.jpg',
        ],
        'Tas & Carrier' => [
            'id' => 'Carrier',
            'code' => 'GR-CAT//02',
            'elev' => 'MULTI-DAY TREK',
            'tag' => 'LOAD HAULER',
            'img' => '/images/products/backpack-carrier/1-backpack-carrier-1.jpg',
        ],
        'Sleeping Bag & Matras' => [
            'id' => 'Sleeping Bag',
            'code' => 'GR-CAT//03',
            'elev' => '-5°C COMFORT',
            'tag' => 'THERMAL CORE',
            'img' => '/images/products/sleeping-bag/1-sleeping-bag-1.jpg',
        ],
        'Jaket & Apparel' => [
            'id' => 'Jaket',
            'code' => 'GR-CAT//04',
            'elev' => 'WIND & RAIN SHELL',
            'tag' => 'OUTER ARMOR',
            'img' => '/images/products/jacket/1-jacket-1.jpg',
        ],
        'Sepatu & Trail Run' => [
            'id' => 'Sepatu',
            'code' => 'GR-CAT//05',
            'elev' => 'ROCK & MUD GRIP',
            'tag' => 'ALL-TERRAIN',
            'img' => '/images/products/hiking-shoes/1-hiking-shoes-1.jpg',
        ],
        'Kompor & Penerangan' => [
            'id' => 'Masak & Lampu',
            'code' => 'GR-CAT//06',
            'elev' => 'BASECAMP UTILS',
            'tag' => 'FIELD SUPPLY',
            'img' => '/images/products/stove-portable/1-stove-portable-1.jpg',
        ],
        'Trekking Pole & Aksesori' => [
            'id' => 'Trekking & Aksesori',
            'code' => 'GR-CAT//07',
            'elev' => 'SUMMIT SUPPORT',
            'tag' => 'TRAIL ESSENTIALS',
            'img' => '/images/products/tracking-pole/1-tracking-pole-1.jpg',
        ],
    ];

    public function isInitialized(): bool
    {
        try {
            return Schema::hasTable('users')
                && Schema::hasColumn('users', 'id_user')
                && Schema::hasTable('produk')
                && Schema::hasColumn('produk', 'id_produk')
                && Schema::hasTable('pengembalian')
                && DB::table('users')->count() > 0;
        } catch (\Throwable) {
            return false;
        }
    }

    public function ensureInitialized(): void
    {
        if (! Schema::hasTable('users') || ! Schema::hasColumn('users', 'id_user')) {
            $this->recreateErd12Schema(true);
            $this->seedCuratedDataset(false);

            return;
        }

        if (! $this->isInitialized()) {
            $this->createMissingErdTables();
            $this->seedCuratedDataset(false);
        }
    }

    public function recreateErd12Schema(bool $dropAllExisting = true): void
    {
        Schema::disableForeignKeyConstraints();
        try {
            if ($dropAllExisting) {
                Schema::dropAllTables();
            }
            $this->createMissingErdTables();
        } finally {
            Schema::enableForeignKeyConstraints();
        }
    }

    public function createMissingErdTables(): void
    {
        if (! Schema::hasTable('users')) {
            Schema::create('users', function (Blueprint $table): void {
                $table->increments('id_user');
                $table->string('username', 50)->unique();
                $table->string('password', 255);
                $table->string('nama_lengkap', 100);
                $table->string('email', 100)->unique();
                $table->string('no_hp', 20)->nullable();
                $table->string('role', 20)->default('pelanggan');
                $table->boolean('status_aktif')->default(true);
            });
        }

        if (! Schema::hasTable('pelanggan')) {
            Schema::create('pelanggan', function (Blueprint $table): void {
                $table->increments('id_pelanggan');
                $table->unsignedInteger('id_user');
                $table->text('alamat')->nullable();
                $table->string('status_verifikasi', 50)->default('KTP Terverifikasi');
                $table->foreign('id_user')->references('id_user')->on('users')->cascadeOnDelete();
            });
        }

        if (! Schema::hasTable('kategori_produk')) {
            Schema::create('kategori_produk', function (Blueprint $table): void {
                $table->increments('id_kategori');
                $table->string('nama_kategori', 50);
                $table->string('deskripsi', 100)->nullable();
            });
        }

        if (! Schema::hasTable('produk')) {
            Schema::create('produk', function (Blueprint $table): void {
                $table->increments('id_produk');
                $table->unsignedInteger('id_kategori')->nullable();
                $table->string('kode_seri', 30)->nullable();
                $table->string('nama_produk', 100);
                $table->string('merek', 50);
                $table->text('deskripsi')->nullable();
                $table->text('spesifikasi')->nullable();
                $table->string('opsi_ukuran', 100)->nullable();
                $table->decimal('harga_sewa', 10, 2)->default(0);
                $table->decimal('harga_jual', 10, 2)->default(0);
                $table->integer('stok')->default(0);
                $table->string('kondisi', 50)->default('Baik · Lulus Inspeksi Basecamp');
                $table->string('foto_produk', 255)->nullable();
                $table->boolean('dapat_disewa')->default(true);
                $table->boolean('dapat_dijual')->default(true);
                $table->foreign('id_kategori')->references('id_kategori')->on('kategori_produk')->nullOnDelete();
            });
        }

        if (! Schema::hasTable('stok_barang')) {
            Schema::create('stok_barang', function (Blueprint $table): void {
                $table->increments('id_stok');
                $table->unsignedInteger('id_produk');
                $table->unsignedInteger('id_user')->nullable();
                $table->string('ukuran_terkait', 30)->nullable();
                $table->string('jenis_perubahan', 20);
                $table->integer('jumlah_perubahan')->default(0);
                $table->dateTime('tanggal_perubahan');
                $table->string('keterangan', 255)->nullable();
                $table->foreign('id_produk')->references('id_produk')->on('produk')->cascadeOnDelete();
                $table->foreign('id_user')->references('id_user')->on('users')->nullOnDelete();
            });
        }

        if (! Schema::hasTable('pemesanan')) {
            Schema::create('pemesanan', function (Blueprint $table): void {
                $table->increments('id_pemesanan');
                $table->unsignedInteger('id_pelanggan');
                $table->string('kode_pemesanan', 20)->unique();
                $table->dateTime('tanggal_pemesanan');
                $table->string('jenis_pemesanan', 20);
                $table->date('tanggal_mulai_sewa')->nullable();
                $table->date('tanggal_akhir_sewa')->nullable();
                $table->decimal('uang_jaminan', 10, 2)->default(0);
                $table->decimal('total_harga', 10, 2)->default(0);
                $table->string('status_pemesanan', 20)->default('Diajukan');
                $table->foreign('id_pelanggan')->references('id_pelanggan')->on('pelanggan')->cascadeOnDelete();
            });
        }

        if (! Schema::hasTable('detail_pemesanan')) {
            Schema::create('detail_pemesanan', function (Blueprint $table): void {
                $table->increments('id_detail');
                $table->unsignedInteger('id_pemesanan');
                $table->unsignedInteger('id_produk');
                $table->string('ukuran_dipilih', 30)->nullable();
                $table->integer('jumlah')->default(1);
                $table->decimal('harga_satuan', 10, 2)->default(0);
                $table->decimal('subtotal', 10, 2)->default(0);
                $table->foreign('id_pemesanan')->references('id_pemesanan')->on('pemesanan')->cascadeOnDelete();
                $table->foreign('id_produk')->references('id_produk')->on('produk')->cascadeOnDelete();
            });
        }

        if (! Schema::hasTable('pembayaran')) {
            Schema::create('pembayaran', function (Blueprint $table): void {
                $table->increments('id_pembayaran');
                $table->unsignedInteger('id_pemesanan');
                $table->unsignedInteger('id_user')->nullable();
                $table->dateTime('tanggal_pembayaran');
                $table->string('jenis_pembayaran', 30);
                $table->string('metode_pembayaran', 30);
                $table->decimal('jumlah_bayar', 10, 2)->default(0);
                $table->string('status_pembayaran', 20)->default('Lunas');
                $table->foreign('id_pemesanan')->references('id_pemesanan')->on('pemesanan')->cascadeOnDelete();
                $table->foreign('id_user')->references('id_user')->on('users')->nullOnDelete();
            });
        }

        if (! Schema::hasTable('pengembalian')) {
            Schema::create('pengembalian', function (Blueprint $table): void {
                $table->increments('id_pengembalian');
                $table->unsignedInteger('id_detail');
                $table->unsignedInteger('id_user')->nullable();
                $table->dateTime('tanggal_pengembalian');
                $table->integer('hari_terlambat')->default(0);
                $table->string('kondisi_barang', 40)->default('Baik');
                $table->decimal('biaya_kondisi', 10, 2)->default(0);
                $table->decimal('denda', 10, 2)->default(0);
                $table->string('keterangan', 255)->nullable();
                $table->foreign('id_detail')->references('id_detail')->on('detail_pemesanan')->cascadeOnDelete();
                $table->foreign('id_user')->references('id_user')->on('users')->nullOnDelete();
            });
        }

        if (! Schema::hasTable('panduan_penggunaan')) {
            Schema::create('panduan_penggunaan', function (Blueprint $table): void {
                $table->increments('id_panduan');
                $table->unsignedInteger('id_user')->nullable();
                $table->unsignedInteger('id_kategori')->nullable();
                $table->unsignedInteger('id_produk');
                $table->string('judul', 150);
                $table->string('estimasi_waktu', 50)->nullable();
                $table->text('langkah_pemasangan')->nullable();
                $table->text('catatan_perawatan')->nullable();
                $table->string('url_media', 255)->nullable();
                $table->dateTime('tanggal_dibuat');
                $table->foreign('id_user')->references('id_user')->on('users')->nullOnDelete();
                $table->foreign('id_kategori')->references('id_kategori')->on('kategori_produk')->nullOnDelete();
                $table->foreign('id_produk')->references('id_produk')->on('produk')->cascadeOnDelete();
            });
        }

        if (! Schema::hasTable('aturan_rekomendasi')) {
            Schema::create('aturan_rekomendasi', function (Blueprint $table): void {
                $table->increments('id_aturan');
                $table->unsignedInteger('id_user')->nullable();
                $table->string('nama_paket', 100);
                $table->string('tujuan_kegiatan', 100)->nullable();
                $table->string('jenis_aktivitas', 50)->nullable();
                $table->integer('durasi_min')->default(1);
                $table->integer('durasi_max')->default(2);
                $table->integer('peserta_min')->default(1);
                $table->integer('peserta_max')->default(4);
                $table->foreign('id_user')->references('id_user')->on('users')->nullOnDelete();
            });
        }

        if (! Schema::hasTable('detail_rekomendasi')) {
            Schema::create('detail_rekomendasi', function (Blueprint $table): void {
                $table->increments('id_detail_rek');
                $table->unsignedInteger('id_aturan');
                $table->unsignedInteger('id_produk');
                $table->string('ukuran_disarankan', 30)->nullable();
                $table->integer('jumlah_per_orang')->default(1);
                $table->foreign('id_aturan')->references('id_aturan')->on('aturan_rekomendasi')->cascadeOnDelete();
                $table->foreign('id_produk')->references('id_produk')->on('produk')->cascadeOnDelete();
            });
        }
    }

    /**
     * @return array<string, mixed>
     */
    public function loadRawDataset(): array
    {
        $path = database_path('seeders/data/webfiks_dataset.json');
        if (! is_file($path)) {
            return [];
        }

        return json_decode((string) file_get_contents($path), true) ?: [];
    }

    public function seedCuratedDataset(bool $wipeExisting = true): void
    {
        if (! Schema::hasTable('users') || ! Schema::hasColumn('users', 'id_user')) {
            $this->recreateErd12Schema(true);
        } elseif ($wipeExisting) {
            Schema::disableForeignKeyConstraints();
            try {
                foreach (array_reverse(self::ERD_TABLES) as $table) {
                    if (Schema::hasTable($table)) {
                        DB::table($table)->truncate();
                    }
                }
            } finally {
                Schema::enableForeignKeyConstraints();
            }
        }

        if (! $wipeExisting && DB::table('users')->count() > 0) {
            return;
        }

        $dataset = $this->loadRawDataset();
        if (empty($dataset)) {
            return;
        }

        DB::transaction(function () use ($dataset): void {
            // 1. Seed Users & Pelanggan
            $userIdByEmail = [];
            $userIdByName = [];
            $pelangganIdByUserId = [];
            $pelangganIdByProtoId = [];

            foreach ($dataset['users'] ?? [] as $u) {
                $email = strtolower(trim((string) $u['email']));
                $name = (string) $u['name'];
                $role = $this->normalizeRole((string) ($u['role'] ?? 'pelanggan'));
                $username = match ($email) {
                    'kiandra@gearora.id' => 'admin',
                    'salman.gudang@gearora.id' => 'salman',
                    'queenza.owner@gearora.id' => 'queenza',
                    '541251139@student.smktelkom-pwt.sch.id' => 'heikmatiar',
                    default => $this->uniqueUsername($email, $name),
                };

                $idUser = (int) DB::table('users')->insertGetId([
                    'username' => $username,
                    'password' => Hash::make(
                        in_array($email, ['kiandra@gearora.id', 'salman.gudang@gearora.id', 'queenza.owner@gearora.id'], true)
                            ? '123456'
                            : 'password123'
                    ),
                    'nama_lengkap' => $this->clip($name, 100),
                    'email' => $this->clip($email, 100),
                    'no_hp' => '0812-0000-1111',
                    'role' => $role,
                    'status_aktif' => (bool) ($u['active'] ?? true),
                ]);

                $userIdByEmail[$email] = $idUser;
                $userIdByName[strtolower($name)] = $idUser;
            }

            foreach ($dataset['customers'] ?? [] as $cust) {
                $email = strtolower(trim((string) $cust['email']));
                $name = (string) $cust['name'];

                if (isset($userIdByEmail[$email])) {
                    $idUser = $userIdByEmail[$email];
                    DB::table('users')->where('id_user', $idUser)->update([
                        'no_hp' => $this->clip((string) ($cust['hp'] ?? '0812-3456-7890'), 20),
                    ]);
                } else {
                    $idUser = (int) DB::table('users')->insertGetId([
                        'username' => $this->uniqueUsername($email, $name),
                        'password' => Hash::make('password123'),
                        'nama_lengkap' => $this->clip($name, 100),
                        'email' => $this->clip($email, 100),
                        'no_hp' => $this->clip((string) ($cust['hp'] ?? '0812-3456-7890'), 20),
                        'role' => 'pelanggan',
                        'status_aktif' => true,
                    ]);
                    $userIdByEmail[$email] = $idUser;
                    $userIdByName[strtolower($name)] = $idUser;
                }

                $idPelanggan = (int) DB::table('pelanggan')->insertGetId([
                    'id_user' => $idUser,
                    'alamat' => (string) ($cust['address'] ?? 'Purwokerto, Banyumas'),
                    'status_verifikasi' => $this->clip((string) ($cust['ktpStatus'] ?? 'KTP Terverifikasi'), 50),
                ]);

                $pelangganIdByUserId[$idUser] = $idPelanggan;
                $pelangganIdByProtoId[(int) $cust['id']] = $idPelanggan;
            }

            // Pastikan setiap user memiliki entri pelanggan jika memesan lewat simulasi/testing
            foreach ($userIdByEmail as $idUser) {
                if (! isset($pelangganIdByUserId[$idUser])) {
                    $pelangganIdByUserId[$idUser] = (int) DB::table('pelanggan')->insertGetId([
                        'id_user' => $idUser,
                        'alamat' => 'Basecamp GEARORA Purwokerto',
                        'status_verifikasi' => 'Terverifikasi Internal',
                    ]);
                }
            }

            $adminUserId = $userIdByEmail['kiandra@gearora.id'] ?? reset($userIdByEmail) ?: null;

            // 2. Seed Kategori Produk
            $categoryIdByKey = [];
            foreach ($dataset['categories'] ?? [] as $cat) {
                $catKey = (string) $cat['id'];
                $idKategori = (int) DB::table('kategori_produk')->insertGetId([
                    'nama_kategori' => $this->clip((string) $cat['name'], 50),
                    'deskripsi' => $this->clip((string) ($cat['desc'] ?? ''), 100),
                ]);
                $categoryIdByKey[$catKey] = $idKategori;
            }

            // 3. Seed Produk & Panduan Penggunaan
            $productMap = [];
            $productIdByName = [];

            foreach ($dataset['products'] ?? [] as $pIdx => $prod) {
                $catKey = (string) ($prod['category'] ?? 'Tenda');
                $catId = $categoryIdByKey[$catKey] ?? reset($categoryIdByKey) ?: null;
                $sizeOptions = array_values($prod['sizeOptions'] ?? [['label' => 'All-Size', 'stock' => 4]]);
                $totalStock = array_sum(array_map(fn (array $s) => max(0, (int) ($s['stock'] ?? 0)), $sizeOptions));

                $specMeta = [
                    'categoryKey' => $catKey,
                    'elevGrade' => (string) ($prod['elevGrade'] ?? '3.000M · EXPEDITION GRADE'),
                    'specs' => (string) ($prod['specs'] ?? ''),
                    'hasSize' => (bool) ($prod['hasSize'] ?? true),
                    'sizeLabel' => (string) ($prod['sizeLabel'] ?? 'Pilih Opsi Size'),
                    'defaultSize' => (string) ($prod['defaultSize'] ?? ($sizeOptions[0]['label'] ?? 'All-Size')),
                    'rentedStock' => (int) ($prod['rentedStock'] ?? 0),
                    'gallery' => array_values($prod['gallery'] ?? [$prod['img'] ?? '/images/products/tenda/1-tenda-1.jpg']),
                    'sizeOptions' => $sizeOptions,
                ];

                $idProduk = (int) DB::table('produk')->insertGetId([
                    'id_kategori' => $catId,
                    'kode_seri' => $this->clip((string) ($prod['serial'] ?? ('GR-EQ//0'.($pIdx + 1))), 30),
                    'nama_produk' => $this->clip((string) $prod['name'], 100),
                    'merek' => $this->clip((string) ($prod['brand'] ?? 'GEARORA'), 50),
                    'deskripsi' => (string) ($prod['specs'] ?? ''),
                    'spesifikasi' => json_encode($specMeta, JSON_UNESCAPED_UNICODE),
                    'opsi_ukuran' => $this->formatSizeOptions($sizeOptions),
                    'harga_sewa' => (int) ($prod['rentPrice'] ?? 50000),
                    'harga_jual' => (int) ($prod['buyPrice'] ?? 950000),
                    'stok' => $totalStock,
                    'kondisi' => $this->clip((string) ($prod['condition'] ?? 'Baik · Lulus Inspeksi Basecamp'), 50),
                    'foto_produk' => $this->clip((string) ($prod['img'] ?? '/images/products/tenda/1-tenda-1.jpg'), 255),
                    'dapat_disewa' => true,
                    'dapat_dijual' => true,
                ]);

                $productMap[(int) $prod['id']] = [
                    'id_produk' => $idProduk,
                    'id_kategori' => $catId,
                    'nama_produk' => (string) $prod['name'],
                    'rentPrice' => (int) ($prod['rentPrice'] ?? 50000),
                    'img' => (string) ($prod['img'] ?? '/images/products/tenda/1-tenda-1.jpg'),
                    'defaultSize' => (string) ($sizeOptions[0]['label'] ?? 'All-Size'),
                ];
                $productIdByName[strtolower((string) $prod['name'])] = $idProduk;

                DB::table('panduan_penggunaan')->insert([
                    'id_user' => $adminUserId,
                    'id_kategori' => $catId,
                    'id_produk' => $idProduk,
                    'judul' => $this->clip((string) ($prod['guideTitle'] ?? ('Panduan Penggunaan '.$prod['name'])), 150),
                    'estimasi_waktu' => $this->clip((string) ($prod['guideTime'] ?? '± 5 Menit Persiapan'), 50),
                    'langkah_pemasangan' => json_encode(array_values($prod['guideSteps'] ?? []), JSON_UNESCAPED_UNICODE),
                    'catatan_perawatan' => (string) ($prod['guideWarning'] ?? 'Bersihkan dan keringkan perlengkapan sebelum dikembalikan.'),
                    'url_media' => $this->clip((string) ($prod['img'] ?? '/images/products/tenda/1-tenda-1.jpg'), 255),
                    'tanggal_dibuat' => now()->format('Y-m-d H:i:s'),
                ]);
            }

            // 4. Seed Pemesanan (Sewa), Detail Pemesanan, Pembayaran, Pengembalian
            $orderIdByCode = [];
            $datePairs = [
                1 => ['2026-11-26', '2026-11-28'],
                2 => ['2026-11-27', '2026-11-28'],
                3 => ['2026-11-24', '2026-11-26'],
                4 => ['2026-11-25', '2026-11-27'],
                5 => ['2026-11-18', '2026-11-20'],
            ];

            foreach ($dataset['orders'] ?? [] as $ord) {
                $protoId = (int) $ord['id'];
                $idPelanggan = $pelangganIdByProtoId[(int) ($ord['customerId'] ?? 1)] ?? reset($pelangganIdByUserId);
                $prodInfo = $productMap[(int) ($ord['productId'] ?? 1)] ?? reset($productMap);
                if (! $idPelanggan || ! $prodInfo) {
                    continue;
                }

                [$startStr, $endStr] = $datePairs[$protoId] ?? ['2026-11-26', '2026-11-28'];
                $total = (int) ($ord['total'] ?? 100000);
                $dp50 = (int) ($ord['dp50'] ?? round($total * 0.5));
                $statusStr = (string) ($ord['status'] ?? 'Diajukan');
                $cleanCode = ltrim((string) $ord['no'], '#');
                $sizeLabel = (string) ($ord['sizeLabel'] ?? $prodInfo['defaultSize']);
                $qty = max(1, (int) ($ord['qty'] ?? 1));
                $dailyRate = (int) ($ord['dailyRate'] ?? $prodInfo['rentPrice']);

                $idPemesanan = (int) DB::table('pemesanan')->insertGetId([
                    'id_pelanggan' => $idPelanggan,
                    'kode_pemesanan' => $this->clip($cleanCode, 20),
                    'tanggal_pemesanan' => Carbon::parse($startStr)->subDay()->setTime(9, 0)->format('Y-m-d H:i:s'),
                    'jenis_pemesanan' => 'Sewa',
                    'tanggal_mulai_sewa' => $startStr,
                    'tanggal_akhir_sewa' => $endStr,
                    'uang_jaminan' => $dp50,
                    'total_harga' => $total,
                    'status_pemesanan' => $this->clip($statusStr, 20),
                ]);

                $idDetail = (int) DB::table('detail_pemesanan')->insertGetId([
                    'id_pemesanan' => $idPemesanan,
                    'id_produk' => $prodInfo['id_produk'],
                    'ukuran_dipilih' => $this->clip($sizeLabel, 30),
                    'jumlah' => $qty,
                    'harga_satuan' => $dailyRate,
                    'subtotal' => $total,
                ]);

                if (in_array($statusStr, ['Dikembalikan', 'Selesai'], true)) {
                    DB::table('pengembalian')->insert([
                        'id_detail' => $idDetail,
                        'id_user' => $adminUserId,
                        'tanggal_pengembalian' => Carbon::parse($endStr)->setTime(16, 0)->format('Y-m-d H:i:s'),
                        'hari_terlambat' => (int) ($ord['lateDays'] ?? 0),
                        'kondisi_barang' => 'Baik',
                        'biaya_kondisi' => (int) ($ord['condFee'] ?? 0),
                        'denda' => ((int) ($ord['lateDays'] ?? 0) * $dailyRate) + (int) ($ord['condFee'] ?? 0),
                        'keterangan' => 'Pengembalian selesai diverifikasi.',
                    ]);
                }

                $orderIdByCode[(string) $ord['no']] = $idPemesanan;
            }

            foreach ($dataset['payments'] ?? [] as $pm) {
                $idPemesanan = $orderIdByCode[(string) ($pm['orderNo'] ?? '')] ?? null;
                if (! $idPemesanan) {
                    continue;
                }
                DB::table('pembayaran')->insert([
                    'id_pemesanan' => $idPemesanan,
                    'id_user' => $adminUserId,
                    'tanggal_pembayaran' => now()->format('Y-m-d H:i:s'),
                    'jenis_pembayaran' => $this->clip((string) ($pm['type'] ?? 'Jaminan Awal (50%)'), 30),
                    'metode_pembayaran' => $this->clip((string) ($pm['method'] ?? 'Transfer BCA'), 30),
                    'jumlah_bayar' => (int) ($pm['amount'] ?? 0),
                    'status_pembayaran' => $this->clip((string) ($pm['status'] ?? 'Lunas'), 20),
                ]);
            }

            // 5. Seed Pemesanan Pembelian (Beli) + Pembayaran
            foreach ($dataset['sales'] ?? [] as $sIdx => $sale) {
                $buyerName = (string) ($sale['buyer'] ?? 'Heikmatiar Rabbaniy');
                $matchedUserId = $userIdByName[strtolower($buyerName)] ?? null;
                if (! $matchedUserId) {
                    foreach ($userIdByName as $nm => $uid) {
                        if (str_contains($nm, strtolower(explode(' ', $buyerName)[0]))) {
                            $matchedUserId = $uid;
                            break;
                        }
                    }
                }
                $matchedUserId ??= reset($userIdByEmail);
                $idPelanggan = $pelangganIdByUserId[$matchedUserId] ?? reset($pelangganIdByUserId);

                $brandName = strtoupper((string) ($sale['brand'] ?? 'EIGER'));
                $prodRow = DB::table('produk')->whereRaw('UPPER(merek) = ?', [$brandName])->first()
                    ?? DB::table('produk')->first();
                if (! $idPelanggan || ! $prodRow) {
                    continue;
                }

                $qtySale = max(1, (int) ($sale['qty'] ?? 1));
                $totalSale = (int) ($sale['total'] ?? 1000000);
                $codeSale = ltrim((string) ($sale['no'] ?? ('SL-2026-00'.($sIdx + 1))), '#');
                $saleDate = now()->subDays($sIdx + 1)->format('Y-m-d H:i:s');
                $sizes = $this->parseSizeOptions($prodRow->opsi_ukuran);

                $idPemesananSale = (int) DB::table('pemesanan')->insertGetId([
                    'id_pelanggan' => $idPelanggan,
                    'kode_pemesanan' => $this->clip($codeSale, 20),
                    'tanggal_pemesanan' => $saleDate,
                    'jenis_pemesanan' => 'Beli',
                    'tanggal_mulai_sewa' => null,
                    'tanggal_akhir_sewa' => null,
                    'uang_jaminan' => 0,
                    'total_harga' => $totalSale,
                    'status_pemesanan' => 'Selesai',
                ]);

                DB::table('detail_pemesanan')->insert([
                    'id_pemesanan' => $idPemesananSale,
                    'id_produk' => $prodRow->id_produk,
                    'ukuran_dipilih' => $this->clip((string) ($sizes[0]['label'] ?? 'All-Size'), 30),
                    'jumlah' => $qtySale,
                    'harga_satuan' => (int) round($totalSale / $qtySale),
                    'subtotal' => $totalSale,
                ]);

                DB::table('pembayaran')->insert([
                    'id_pemesanan' => $idPemesananSale,
                    'id_user' => $adminUserId,
                    'tanggal_pembayaran' => $saleDate,
                    'jenis_pembayaran' => 'Pembelian Lunas',
                    'metode_pembayaran' => $this->clip((string) ($sale['method'] ?? 'QRIS Instant'), 30),
                    'jumlah_bayar' => $totalSale,
                    'status_pembayaran' => $this->clip((string) ($sale['status'] ?? 'Lunas'), 20),
                ]);
            }

            // 6. Seed Stok Barang Logs
            $firstProduct = reset($productMap);
            if ($firstProduct) {
                foreach (array_reverse($dataset['stockLogs'] ?? []) as $lg) {
                    $tag = (string) ($lg['tag'] ?? 'UPDATE STOK');
                    $jenis = str_contains($tag, 'KEMBALI')
                        ? 'KEMBALI'
                        : (str_contains($tag, 'DISEWA') ? 'DISEWA' : (str_contains($tag, 'SERVIS') ? 'SERVIS' : 'PENYESUAIAN'));

                    DB::table('stok_barang')->insert([
                        'id_produk' => $firstProduct['id_produk'],
                        'id_user' => $adminUserId,
                        'ukuran_terkait' => $this->clip($firstProduct['defaultSize'], 30),
                        'jenis_perubahan' => $this->clip($jenis, 20),
                        'jumlah_perubahan' => str_contains($tag, '-4') ? -4 : 1,
                        'tanggal_perubahan' => now()->format('Y-m-d H:i:s'),
                        'keterangan' => $this->clip((string) ($lg['text'] ?? ''), 255),
                    ]);
                }
            }

            // 7. Seed Aturan Rekomendasi & Detail Rekomendasi
            foreach ($dataset['rekomRules'] ?? [] as $rIdx => $rule) {
                $title = (string) ($rule['title'] ?? 'GUNUNG PRAU · 2H1M');
                $idAturan = (int) DB::table('aturan_rekomendasi')->insertGetId([
                    'id_user' => $adminUserId,
                    'nama_paket' => $this->clip($title, 100),
                    'tujuan_kegiatan' => $this->clip(trim(explode('·', $title)[0] ?? $title), 100),
                    'jenis_aktivitas' => 'Pendakian Gunung',
                    'durasi_min' => $rIdx === 0 ? 2 : 3,
                    'durasi_max' => $rIdx === 0 ? 2 : 3,
                    'peserta_min' => 4,
                    'peserta_max' => 4,
                ]);

                $this->seedDetailRekomendasiFromGearText($idAturan, (string) ($rule['gear'] ?? ''));
            }
        });
    }

    /**
     * @return array<string, mixed>
     */
    public function buildLiveState(?object $currentUser = null): array
    {
        $productsRaw = DB::table('produk')
            ->leftJoin('kategori_produk', 'produk.id_kategori', '=', 'kategori_produk.id_kategori')
            ->select([
                'produk.*',
                'kategori_produk.nama_kategori',
            ])
            ->orderBy('produk.id_produk')
            ->get();

        $categoriesRaw = DB::table('kategori_produk')->orderBy('id_kategori')->get();
        $guidesByProduct = DB::table('panduan_penggunaan')
            ->orderBy('id_panduan')
            ->get()
            ->keyBy('id_produk');

        $categories = [];
        foreach ($categoriesRaw as $idx => $c) {
            $meta = self::CURATED_CATEGORY_META[$c->nama_kategori] ?? null;
            $catKey = $meta['id'] ?? $c->nama_kategori;
            $prodCount = $productsRaw->filter(function (object $p) use ($c, $catKey): bool {
                $spec = json_decode((string) $p->spesifikasi, true) ?: [];

                return (int) $p->id_kategori === (int) $c->id_kategori || ($spec['categoryKey'] ?? null) === $catKey;
            })->count();

            $categories[] = [
                'dbId' => (int) $c->id_kategori,
                'id' => $catKey,
                'code' => $meta['code'] ?? ('GR-CAT//'.str_pad((string) ($idx + 1), 2, '0', STR_PAD_LEFT)),
                'elev' => $meta['elev'] ?? 'ALL-TERRAIN',
                'name' => $c->nama_kategori,
                'count' => $prodCount,
                'tag' => $meta['tag'] ?? 'OUTDOOR GEAR',
                'img' => $meta['img'] ?? '/images/products/tenda/1-tenda-1.jpg',
                'desc' => $c->deskripsi ?: 'Perlengkapan ekspedisi outdoor terkurasi.',
            ];
        }

        $products = [];
        $productById = [];
        foreach ($productsRaw as $p) {
            $spec = json_decode((string) $p->spesifikasi, true) ?: [];
            $catMeta = $p->nama_kategori ? (self::CURATED_CATEGORY_META[$p->nama_kategori] ?? null) : null;
            $catKey = (string) ($catMeta['id'] ?? $spec['categoryKey'] ?? $p->nama_kategori ?? 'Tenda');

            $sizeOptions = $this->parseSizeOptions($p->opsi_ukuran, $spec['sizeOptions'] ?? null);
            if (empty($sizeOptions)) {
                $sizeOptions = [['variantId' => 1, 'label' => 'All-Size', 'stock' => max(0, (int) $p->stok)]];
            }

            $totalAvail = array_sum(array_column($sizeOptions, 'stock'));
            $defaultSize = (string) ($spec['defaultSize'] ?? $sizeOptions[0]['label']);
            $hasDefault = collect($sizeOptions)->contains(fn (array $so) => $so['label'] === $defaultSize);
            if (! $hasDefault) {
                $defaultSize = $sizeOptions[0]['label'];
            }

            $rentPrice = (int) round((float) $p->harga_sewa);
            $buyPrice = (int) round((float) ($p->harga_jual ?: ($rentPrice * 16)));
            $img = $p->foto_produk ?: '/images/products/tenda/1-tenda-1.jpg';
            $gallery = ! empty($spec['gallery']) && is_array($spec['gallery']) ? $spec['gallery'] : [$img];
            $guide = $guidesByProduct->get($p->id_produk);
            $guideSteps = $guide ? (json_decode((string) $guide->langkah_pemasangan, true) ?: []) : [];

            $prodEntry = [
                'id' => (int) $p->id_produk,
                'serial' => (string) ($p->kode_seri ?: ('GR-EQ//'.str_pad((string) $p->id_produk, 2, '0', STR_PAD_LEFT))),
                'brand' => (string) ($p->merek ?: 'GEARORA'),
                'elevGrade' => (string) ($spec['elevGrade'] ?? '3.000M · EXPEDITION GRADE'),
                'name' => $p->nama_produk,
                'category' => $catKey,
                'rentPrice' => $rentPrice,
                'buyPrice' => $buyPrice,
                'type' => 'SEWA & BELI',
                'status' => $totalAvail > 0 ? 'Tersedia' : 'Habis',
                'stock' => $totalAvail,
                'totalStock' => $totalAvail + (int) ($spec['rentedStock'] ?? 0),
                'rentedStock' => (int) ($spec['rentedStock'] ?? 0),
                'hasSize' => (bool) ($spec['hasSize'] ?? (count($sizeOptions) > 1)),
                'sizeLabel' => (string) ($spec['sizeLabel'] ?? 'Pilih Opsi Size'),
                'sizeOptions' => $sizeOptions,
                'defaultSize' => $defaultSize,
                'size' => 'Opsi Size: '.implode(' · ', array_map(fn (array $s) => "{$s['label']} ({$s['stock']})", $sizeOptions)),
                'condition' => (string) ($p->kondisi ?: 'Baik · Lulus Inspeksi Basecamp'),
                'img' => $img,
                'gallery' => $gallery,
                'specs' => (string) ($spec['specs'] ?? $p->deskripsi ?? 'Standar ekspedisi Gearora.'),
                'guideTitle' => (string) ($guide?->judul ?? ('Panduan Penggunaan '.$p->nama_produk)),
                'guideTime' => (string) ($guide?->estimasi_waktu ?? '± 5 Menit Persiapan'),
                'guideSteps' => ! empty($guideSteps) ? $guideSteps : [
                    ['step' => '01 · Pemeriksaan Awal', 'desc' => 'Pastikan seluruh komponen lengkap sebelum digunakan di lapangan.'],
                    ['step' => '02 · Pemasangan Standar', 'desc' => 'Ikuti prosedur pemasangan sesuai spesifikasi teknis perlengkapan.'],
                ],
                'guideWarning' => (string) ($guide?->catatan_perawatan ?? 'Bersihkan dan keringkan perlengkapan sebelum dikembalikan ke basecamp.'),
            ];

            $products[] = $prodEntry;
            $productById[(int) $p->id_produk] = $prodEntry;
        }

        // Users & Pelanggan
        $allUsers = DB::table('users')->orderBy('id_user')->get();
        $pelangganByUserId = DB::table('pelanggan')->get()->keyBy('id_user');
        $adminUsers = [];
        $adminCustomers = [];

        foreach ($allUsers as $u) {
            $protoRole = $this->normalizeRole((string) $u->role);
            $adminUsers[] = [
                'id' => (int) $u->id_user,
                'name' => $u->nama_lengkap,
                'email' => $u->email,
                'role' => $protoRole,
                'active' => (bool) $u->status_aktif,
            ];

            if ($protoRole === 'pelanggan') {
                $pel = $pelangganByUserId->get($u->id_user);
                $adminCustomers[] = [
                    'id' => (int) $u->id_user,
                    'name' => $u->nama_lengkap,
                    'email' => $u->email,
                    'hp' => $u->no_hp ?: '0812-3456-7890',
                    'address' => $pel?->alamat ?: 'Purwokerto, Banyumas',
                    'ktpStatus' => $pel?->status_verifikasi ?: 'KTP Terverifikasi',
                ];
            }
        }

        // Pemesanan (Sewa & Beli)
        $ordersRaw = DB::table('pemesanan')
            ->join('pelanggan', 'pemesanan.id_pelanggan', '=', 'pelanggan.id_pelanggan')
            ->join('users', 'pelanggan.id_user', '=', 'users.id_user')
            ->select([
                'pemesanan.*',
                'pelanggan.id_user',
                'users.nama_lengkap as customer_name',
            ])
            ->orderByDesc('pemesanan.id_pemesanan')
            ->get();

        $detailsGrouped = DB::table('detail_pemesanan')
            ->leftJoin('produk', 'detail_pemesanan.id_produk', '=', 'produk.id_produk')
            ->select([
                'detail_pemesanan.*',
                'produk.nama_produk',
                'produk.merek',
                'produk.foto_produk',
                'produk.harga_sewa',
            ])
            ->get()
            ->groupBy('id_pemesanan');

        $paymentsRaw = DB::table('pembayaran')
            ->join('pemesanan', 'pembayaran.id_pemesanan', '=', 'pemesanan.id_pemesanan')
            ->join('pelanggan', 'pemesanan.id_pelanggan', '=', 'pelanggan.id_pelanggan')
            ->join('users', 'pelanggan.id_user', '=', 'users.id_user')
            ->select([
                'pembayaran.*',
                'pemesanan.kode_pemesanan',
                'pemesanan.total_harga',
                'users.nama_lengkap as customer_name',
            ])
            ->orderByDesc('pembayaran.id_pembayaran')
            ->get();

        $paidSumByOrder = [];
        $methodByOrder = [];
        foreach ($paymentsRaw as $pm) {
            $paidSumByOrder[(int) $pm->id_pemesanan] = ($paidSumByOrder[(int) $pm->id_pemesanan] ?? 0) + (int) round((float) $pm->jumlah_bayar);
            $methodByOrder[(int) $pm->id_pemesanan] ??= $pm->metode_pembayaran;
        }

        $returnsByDetailId = DB::table('pengembalian')->get()->keyBy('id_detail');

        $adminOrders = [];
        $ownerSales = [];

        foreach ($ordersRaw as $o) {
            $details = $detailsGrouped->get($o->id_pemesanan, collect());
            $firstDet = $details->first();
            $codeDisplay = str_starts_with($o->kode_pemesanan, '#') ? $o->kode_pemesanan : '#'.$o->kode_pemesanan;
            $totalInt = (int) round((float) $o->total_harga);

            $itemsSummary = $details->map(function (object $d): string {
                $sz = $d->ukuran_dipilih ? " (Size {$d->ukuran_dipilih})" : '';

                return "{$d->jumlah}x ".($d->nama_produk ?: 'Perlengkapan Outdoor').$sz;
            })->implode(', ');

            if (strcasecmp($o->jenis_pemesanan, 'Beli') === 0) {
                $ownerSales[] = [
                    'id' => (int) $o->id_pemesanan,
                    'no' => $codeDisplay,
                    'date' => Carbon::parse($o->tanggal_pemesanan)->format('d M Y'),
                    'buyer' => $o->customer_name ?: 'Pelanggan Gearora',
                    'item' => $itemsSummary ?: '1x Perlengkapan Outdoor',
                    'brand' => $firstDet?->merek ?: 'GEARORA',
                    'qty' => max(1, (int) ($firstDet?->jumlah ?? 1)),
                    'total' => $totalInt,
                    'method' => $methodByOrder[(int) $o->id_pemesanan] ?? 'QRIS Instant',
                    'status' => 'Lunas',
                ];

                continue;
            }

            $startDate = $o->tanggal_mulai_sewa ? Carbon::parse($o->tanggal_mulai_sewa) : Carbon::parse('2026-11-26');
            $endDate = $o->tanggal_akhir_sewa ? Carbon::parse($o->tanggal_akhir_sewa) : Carbon::parse('2026-11-28');
            $days = max(1, (int) $startDate->diffInDays($endDate));
            $dpInt = (int) round((float) ($o->uang_jaminan ?: ($totalInt * 0.5)));
            $paidAmt = $paidSumByOrder[(int) $o->id_pemesanan] ?? $dpInt;
            $ret = $firstDet ? $returnsByDetailId->get($firstDet->id_detail) : null;

            $payStatus = $o->status_pemesanan === 'Selesai' || $paidAmt >= $totalInt
                ? 'Lunas 100%'
                : 'Jaminan 50% Masuk';

            $adminOrders[] = [
                'id' => (int) $o->id_pemesanan,
                'no' => $codeDisplay,
                'customerId' => (int) $o->id_user,
                'cust' => $o->customer_name ?: 'Pelanggan Gearora',
                'startDate' => $startDate->toDateString(),
                'endDate' => $endDate->toDateString(),
                'dates' => $startDate->format('d M').' – '.$endDate->format('d M Y'),
                'days' => $days,
                'items' => $itemsSummary ?: '1x Perlengkapan Outdoor',
                'productId' => (int) ($firstDet?->id_produk ?? ($products[0]['id'] ?? 1)),
                'productImg' => $firstDet?->foto_produk ?: '/images/products/tenda/1-tenda-1.jpg',
                'sizeLabel' => $firstDet?->ukuran_dipilih ?: 'All-Size',
                'qty' => max(1, (int) ($firstDet?->jumlah ?? 1)),
                'dailyRate' => (int) round((float) ($firstDet?->harga_satuan ?? 50000)),
                'total' => $totalInt,
                'dp50' => $dpInt,
                'paidAmount' => $paidAmt,
                'payStatus' => $payStatus,
                'status' => $o->status_pemesanan,
                'lateDays' => (int) ($ret?->hari_terlambat ?? 0),
                'condFee' => (int) round((float) ($ret?->biaya_kondisi ?? 0)),
            ];
        }

        $adminPayments = [];
        foreach ($paymentsRaw as $pm) {
            $ordCode = str_starts_with($pm->kode_pemesanan, '#') ? $pm->kode_pemesanan : '#'.$pm->kode_pemesanan;
            $adminPayments[] = [
                'id' => (int) $pm->id_pembayaran,
                'orderNo' => $ordCode,
                'cust' => $pm->customer_name ?: 'Pelanggan Gearora',
                'totalRent' => (int) round((float) $pm->total_harga),
                'type' => $pm->jenis_pembayaran,
                'amount' => (int) round((float) $pm->jumlah_bayar),
                'method' => $pm->metode_pembayaran,
                'status' => $pm->status_pembayaran,
            ];
        }

        // Stock Logs
        $logsRaw = DB::table('stok_barang')
            ->leftJoin('produk', 'stok_barang.id_produk', '=', 'produk.id_produk')
            ->select(['stok_barang.*', 'produk.nama_produk'])
            ->orderByDesc('stok_barang.id_stok')
            ->limit(30)
            ->get();

        $stockLogs = [];
        foreach ($logsRaw as $lg) {
            $jenis = strtoupper((string) $lg->jenis_perubahan);
            $tag = match ($jenis) {
                'KEMBALI', 'MASUK' => '+STOK KEMBALI',
                'DISEWA' => '-DISEWA',
                'TERJUAL' => '-TERJUAL',
                'SERVIS' => 'PERLU SERVIS',
                default => $jenis,
            };
            $color = match ($jenis) {
                'KEMBALI', 'MASUK', 'PRODUK BARU' => 'text-emerald-300',
                'SERVIS' => 'text-red-300',
                default => 'text-amber-300',
            };
            $stockLogs[] = [
                'id' => (int) $lg->id_stok,
                'tag' => $tag,
                'color' => $color,
                'time' => $lg->tanggal_perubahan ? Carbon::parse($lg->tanggal_perubahan)->format('d M H:i') : 'Baru saja',
                'text' => $lg->keterangan ?: (($lg->nama_produk ?: 'Produk')." ({$lg->ukuran_terkait})"),
            ];
        }

        // Aturan Rekomendasi
        $rulesRaw = DB::table('aturan_rekomendasi')->orderByDesc('id_aturan')->get();
        $ruleDetailsGrouped = DB::table('detail_rekomendasi')
            ->leftJoin('produk', 'detail_rekomendasi.id_produk', '=', 'produk.id_produk')
            ->select(['detail_rekomendasi.*', 'produk.nama_produk'])
            ->get()
            ->groupBy('id_aturan');

        $rekomRules = [];
        foreach ($rulesRaw as $r) {
            $items = $ruleDetailsGrouped->get($r->id_aturan, collect());
            $gearSummary = $items->map(function (object $d): string {
                $sz = $d->ukuran_disarankan ? " (Size {$d->ukuran_disarankan})" : '';

                return "{$d->jumlah_per_orang}x ".($d->nama_produk ?: 'Gear Outdoor').$sz;
            })->implode(', ');

            $rekomRules[] = [
                'id' => (int) $r->id_aturan,
                'title' => $r->nama_paket,
                'gear' => $gearSummary !== '' ? $gearSummary : ($r->tujuan_kegiatan ?: 'Paket Ekspedisi Gearora'),
            ];
        }

        $profileUser = $currentUser
            ?? DB::table('users')->where('email', '541251139@student.smktelkom-pwt.sch.id')->first()
            ?? DB::table('users')->first();
        $profilePel = $profileUser ? $pelangganByUserId->get($profileUser->id_user) : null;

        return [
            'categories' => $categories,
            'products' => $products,
            'customers' => $adminCustomers,
            'orders' => $adminOrders,
            'payments' => $adminPayments,
            'sales' => $ownerSales,
            'stockLogs' => $stockLogs,
            'rekomRules' => $rekomRules,
            'users' => $adminUsers,
            'currentProfile' => $profileUser ? [
                'id' => (int) $profileUser->id_user,
                'name' => $profileUser->nama_lengkap,
                'email' => $profileUser->email,
                'phone' => $profileUser->no_hp ?: '0812-3456-7890',
                'address' => $profilePel?->alamat ?: 'Jl. DI Panjaitan, Purwokerto Selatan',
                'role' => $this->normalizeRole((string) $profileUser->role),
            ] : null,
        ];
    }

    public function resolveUserFromSession(Request $request, bool $fallbackToDefault = false): ?object
    {
        $sessionUserId = $request->session()->get('webfiks_user_id');
        if ($sessionUserId) {
            $found = DB::table('users')->where('id_user', (int) $sessionUserId)->first();
            if ($found) {
                return $found;
            }
        }

        if (! $fallbackToDefault) {
            return null;
        }

        return DB::table('users')->where('email', '541251139@student.smktelkom-pwt.sch.id')->first()
            ?? DB::table('users')->first();
    }

    public function ensurePelangganRowForUser(int $idUser): int
    {
        $existing = DB::table('pelanggan')->where('id_user', $idUser)->first();
        if ($existing) {
            return (int) $existing->id_pelanggan;
        }

        return (int) DB::table('pelanggan')->insertGetId([
            'id_user' => $idUser,
            'alamat' => 'Purwokerto, Banyumas',
            'status_verifikasi' => 'KTP Terverifikasi',
        ]);
    }

    /**
     * @param  array<int, array<string, mixed>>|null  $fallback
     * @return array<int, array{variantId:int, label:string, stock:int}>
     */
    public function parseSizeOptions(?string $opsiUkuran, ?array $fallback = null): array
    {
        $parsed = [];
        if (is_string($opsiUkuran) && trim($opsiUkuran) !== '') {
            $chunks = array_filter(array_map('trim', explode('|', $opsiUkuran)));
            foreach (array_values($chunks) as $idx => $chunk) {
                $pos = strrpos($chunk, ':');
                if ($pos === false) {
                    $parsed[] = ['variantId' => $idx + 1, 'label' => $chunk, 'stock' => 0];
                } else {
                    $label = trim(substr($chunk, 0, $pos)) ?: 'All-Size';
                    $stock = max(0, (int) trim(substr($chunk, $pos + 1)));
                    $parsed[] = ['variantId' => $idx + 1, 'label' => $label, 'stock' => $stock];
                }
            }
        }

        if (! empty($parsed)) {
            return $parsed;
        }

        if (is_array($fallback) && ! empty($fallback)) {
            $out = [];
            foreach (array_values($fallback) as $idx => $item) {
                $out[] = [
                    'variantId' => $idx + 1,
                    'label' => trim((string) ($item['label'] ?? 'All-Size')) ?: 'All-Size',
                    'stock' => max(0, (int) ($item['stock'] ?? 0)),
                ];
            }

            return $out;
        }

        return [];
    }

    /**
     * @param  array<int, array<string, mixed>>  $sizeOptions
     */
    public function formatSizeOptions(array $sizeOptions): string
    {
        $parts = array_map(
            fn (array $s) => trim((string) ($s['label'] ?? 'All-Size')).':'.max(0, (int) ($s['stock'] ?? 0)),
            array_values($sizeOptions),
        );

        return $this->clip(implode(' | ', $parts), 100);
    }

    public function seedDetailRekomendasiFromGearText(int $idAturan, string $gearText, bool $fallbackToFirst = true): void
    {
        $products = DB::table('produk')->select(['id_produk', 'nama_produk', 'opsi_ukuran'])->get();
        $inserted = false;

        foreach (array_filter(array_map('trim', explode(',', $gearText))) as $itemStr) {
            $qty = 1;
            if (preg_match('/^(\d+)\s*x\s+(.+)$/i', $itemStr, $m)) {
                $qty = max(1, (int) $m[1]);
                $itemBody = trim($m[2]);
            } else {
                $itemBody = $itemStr;
            }

            $sizeHint = '';
            if (preg_match('/\((?:Size\s*)?([^)]+)\)\s*$/i', $itemBody, $sm)) {
                $sizeHint = trim($sm[1]);
                $nameHint = trim(substr($itemBody, 0, -strlen($sm[0])));
            } else {
                $nameHint = $itemBody;
            }

            $matched = $products->first(function (object $p) use ($nameHint): bool {
                $pLower = strtolower($p->nama_produk);
                $hLower = strtolower($nameHint);

                return $hLower !== '' && (str_contains($pLower, $hLower) || str_contains($hLower, $pLower));
            });

            if ($matched) {
                $sizes = $this->parseSizeOptions($matched->opsi_ukuran);
                $chosenSize = $sizeHint !== '' ? $sizeHint : ($sizes[0]['label'] ?? 'All-Size');
                DB::table('detail_rekomendasi')->insert([
                    'id_aturan' => $idAturan,
                    'id_produk' => $matched->id_produk,
                    'ukuran_disarankan' => $this->clip($chosenSize, 30),
                    'jumlah_per_orang' => $qty,
                ]);
                $inserted = true;
            }
        }

        if (! $inserted && $fallbackToFirst && $products->isNotEmpty()) {
            $first = $products->first();
            $sizes = $this->parseSizeOptions($first->opsi_ukuran);
            DB::table('detail_rekomendasi')->insert([
                'id_aturan' => $idAturan,
                'id_produk' => $first->id_produk,
                'ukuran_disarankan' => $this->clip((string) ($sizes[0]['label'] ?? 'All-Size'), 30),
                'jumlah_per_orang' => 1,
            ]);
        }
    }

    public function normalizeRole(string $role): string
    {
        return match (strtolower(trim($role))) {
            'admin' => 'admin',
            'petugas_gudang', 'gudang', 'warehouse_staff' => 'petugas_gudang',
            'pemilik_usaha', 'owner' => 'pemilik_usaha',
            default => 'pelanggan',
        };
    }

    public function uiRoleFor(string $protoRole): string
    {
        return match ($this->normalizeRole($protoRole)) {
            'admin' => 'admin',
            'petugas_gudang' => 'gudang',
            'pemilik_usaha' => 'owner',
            default => 'customer',
        };
    }

    public function uniqueUsername(string $email, string $name): string
    {
        $base = strtolower(explode('@', $email)[0] ?: Str::slug($name, '_'));
        $base = preg_replace('/[^a-z0-9._-]/', '', $base) ?: 'user';
        $base = substr($base, 0, 42);
        $candidate = $base;
        $counter = 1;

        while (DB::table('users')->where('username', $candidate)->exists()) {
            $suffix = '_'.$counter;
            $candidate = substr($base, 0, 50 - strlen($suffix)).$suffix;
            $counter++;
        }

        return $candidate;
    }

    public function clip(string $value, int $max): string
    {
        return mb_substr(trim($value), 0, $max, 'UTF-8');
    }
}
