<?php

namespace App\Services;

use App\Enums\PaymentMethod;
use App\Enums\PaymentStatus;
use App\Enums\ProductStatus;
use App\Enums\ProductType;
use App\Enums\RentalOrderStatus;
use App\Enums\RoleName;
use App\Enums\SalesOrderStatus;
use App\Enums\StockMovementType;
use App\Models\Category;
use App\Models\Payment;
use App\Models\Product;
use App\Models\ProductImage;
use App\Models\ProductVariant;
use App\Models\RentalOrder;
use App\Models\RentalOrderItem;
use App\Models\Role;
use App\Models\SalesOrder;
use App\Models\SalesOrderItem;
use App\Models\SalesPayment;
use App\Models\Setting;
use App\Models\StockMovement;
use App\Models\User;
use Carbon\Carbon;
use Database\Seeders\RolePermissionSeeder;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Str;

class WebFiksDatabaseService
{
    public function isInitialized(): bool
    {
        try {
            return Schema::hasTable('settings')
                && Setting::get('webfiks_initialized') === '1';
        } catch (\Throwable) {
            return false;
        }
    }

    public function ensureInitialized(): void
    {
        if (! $this->isInitialized()) {
            $this->seedCuratedDataset(false);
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
        $dataset = $this->loadRawDataset();
        if (empty($dataset)) {
            return;
        }

        if (Role::query()->count() === 0) {
            app(RolePermissionSeeder::class)->run();
        }

        Schema::disableForeignKeyConstraints();
        try {
            if ($wipeExisting) {
                foreach ([
                    'rental_return_items',
                    'rental_returns',
                    'rental_handover_items',
                    'rental_handovers',
                    'inspection_photos',
                    'inspections',
                    'additional_charges',
                    'deposit_transactions',
                    'deposits',
                    'refunds',
                    'payment_proofs',
                    'payment_attempts',
                    'payments',
                    'rental_asset_assignments',
                    'rental_order_items',
                    'rental_orders',
                    'sales_payment_attempts',
                    'sales_payments',
                    'sales_stock_reservations',
                    'sales_order_items',
                    'sales_orders',
                    'stock_movements',
                    'rental_assets',
                    'product_images',
                    'product_variants',
                    'products',
                    'categories',
                    'activity_logs',
                    'sessions',
                    'role_user',
                    'users',
                ] as $table) {
                    if (Schema::hasTable($table)) {
                        DB::table($table)->truncate();
                    }
                }
            }
        } finally {
            Schema::enableForeignKeyConstraints();
        }

        DB::transaction(function () use ($dataset): void {
            $catMetaMap = [];
            $categoryIdByKey = [];

            foreach ($dataset['categories'] ?? [] as $idx => $cat) {
                $catKey = (string) $cat['id'];
                $slug = Str::slug($catKey);
                $category = Category::query()->updateOrCreate(
                    ['slug' => $slug],
                    [
                        'name' => (string) $cat['name'],
                        'description' => (string) ($cat['desc'] ?? ''),
                        'icon' => 'mountain',
                        'image_path' => (string) ($cat['img'] ?? '/images/products/tenda/1-tenda-1.jpg'),
                        'is_active' => true,
                        'sort_order' => $idx + 1,
                    ],
                );
                $categoryIdByKey[$catKey] = $category->id;
                $catMetaMap[(string) $category->id] = [
                    'catKey' => $catKey,
                    'code' => (string) ($cat['code'] ?? ('GR-CAT//0'.($idx + 1))),
                    'elev' => (string) ($cat['elev'] ?? 'ALL-TERRAIN'),
                    'tag' => (string) ($cat['tag'] ?? 'OUTDOOR GEAR'),
                ];
            }

            Setting::put('webfiks_category_meta', json_encode($catMetaMap, JSON_UNESCAPED_UNICODE), 'webfiks');

            $productIdMap = [];
            $variantMap = [];

            foreach ($dataset['products'] ?? [] as $pIdx => $prod) {
                $catKey = (string) ($prod['category'] ?? 'Tenda');
                $catId = $categoryIdByKey[$catKey] ?? reset($categoryIdByKey) ?: null;
                $slug = Str::slug($prod['name'].'-'.$prod['id']);
                $rentPrice = (int) ($prod['rentPrice'] ?? 50000);
                $buyPrice = (int) ($prod['buyPrice'] ?? 950000);

                $product = Product::query()->updateOrCreate(
                    ['slug' => $slug],
                    [
                        'category_id' => $catId,
                        'name' => (string) $prod['name'],
                        'description' => (string) ($prod['specs'] ?? ''),
                        'brand' => (string) ($prod['brand'] ?? 'GEARORA'),
                        'type' => ProductType::Both,
                        'status' => ProductStatus::Active,
                        'specifications' => [
                            'serial' => (string) ($prod['serial'] ?? ('GR-EQ//0'.($pIdx + 1))),
                            'elevGrade' => (string) ($prod['elevGrade'] ?? 'EXPEDITION GRADE'),
                            'categoryKey' => $catKey,
                            'condition' => (string) ($prod['condition'] ?? 'Baik · Lulus Inspeksi Basecamp'),
                            'specs' => (string) ($prod['specs'] ?? ''),
                            'hasSize' => (bool) ($prod['hasSize'] ?? true),
                            'sizeLabel' => (string) ($prod['sizeLabel'] ?? 'Pilih Opsi Size'),
                            'defaultSize' => (string) ($prod['defaultSize'] ?? 'All-Size'),
                            'rentedStock' => (int) ($prod['rentedStock'] ?? 0),
                            'gallery' => array_values($prod['gallery'] ?? [$prod['img'] ?? '/images/products/tenda/1-tenda-1.jpg']),
                            'guideTitle' => (string) ($prod['guideTitle'] ?? ('Panduan '.$prod['name'])),
                            'guideTime' => (string) ($prod['guideTime'] ?? '± 5 Menit Persiapan'),
                            'guideSteps' => array_values($prod['guideSteps'] ?? []),
                            'guideWarning' => (string) ($prod['guideWarning'] ?? ''),
                        ],
                        'requires_deposit' => true,
                        'deposit_amount' => round($rentPrice * 0.5),
                        'rental_price_per_day' => $rentPrice,
                        'sale_price' => $buyPrice,
                        'is_featured' => $pIdx < 6,
                        'thumbnail_path' => (string) ($prod['img'] ?? '/images/products/tenda/1-tenda-1.jpg'),
                    ],
                );

                $productIdMap[(int) $prod['id']] = $product;

                ProductImage::query()->updateOrCreate(
                    ['product_id' => $product->id, 'is_primary' => true],
                    [
                        'path' => (string) ($prod['img'] ?? '/images/products/tenda/1-tenda-1.jpg'),
                        'alt' => $product->name,
                        'sort_order' => 0,
                    ],
                );

                foreach ($prod['sizeOptions'] ?? [] as $sIdx => $so) {
                    $label = (string) ($so['label'] ?? 'All-Size');
                    $stock = (int) ($so['stock'] ?? 0);
                    $sku = strtoupper('GR-'.$product->id.'-'.($sIdx + 1).'-'.Str::slug($label));
                    $sku = substr($sku, 0, 90);

                    $variant = ProductVariant::query()->updateOrCreate(
                        ['sku' => $sku],
                        [
                            'product_id' => $product->id,
                            'name' => $label,
                            'attributes' => ['size' => $label],
                            'rental_price_per_day' => $rentPrice,
                            'sale_price' => $buyPrice,
                            'stock_quantity' => $stock,
                            'is_active' => true,
                            'sort_order' => $sIdx,
                        ],
                    );

                    $variantMap[$product->id.'|'.$label] = $variant;
                }
            }

            // Seed Users (Customers + Staff)
            $customerMetaMap = [];
            $userByEmail = [];
            $customerByProtoId = [];

            foreach ($dataset['customers'] ?? [] as $cust) {
                $email = strtolower(trim((string) $cust['email']));
                $user = User::query()->updateOrCreate(
                    ['email' => $email],
                    [
                        'name' => (string) $cust['name'],
                        'phone' => (string) ($cust['hp'] ?? '0812-3456-7890'),
                        'address' => (string) ($cust['address'] ?? 'Purwokerto, Banyumas'),
                        'password' => 'password123',
                        'is_active' => true,
                    ],
                );
                $user->assignRole(RoleName::Customer);
                $userByEmail[$email] = $user;
                $customerByProtoId[(int) $cust['id']] = $user;
                $customerMetaMap[(string) $user->id] = [
                    'ktpStatus' => (string) ($cust['ktpStatus'] ?? 'KTP Terverifikasi'),
                ];
            }

            foreach ($dataset['users'] ?? [] as $u) {
                $email = strtolower(trim((string) $u['email']));
                $user = User::query()->updateOrCreate(
                    ['email' => $email],
                    [
                        'name' => (string) $u['name'],
                        'phone' => $userByEmail[$email]->phone ?? '0812-0000-1111',
                        'address' => $userByEmail[$email]->address ?? 'Basecamp GEARORA Purwokerto',
                        'password' => $email === 'kiandra@gearora.id' ? '123456' : 'password123',
                        'is_active' => (bool) ($u['active'] ?? true),
                    ],
                );
                $roleEnum = $this->protoRoleToEnum((string) ($u['role'] ?? 'pelanggan'));
                $user->roles()->sync([Role::query()->where('name', $roleEnum->value)->value('id')]);
                $userByEmail[$email] = $user;
            }

            Setting::put('webfiks_customer_meta', json_encode($customerMetaMap, JSON_UNESCAPED_UNICODE), 'webfiks');

            // Seed Rental Orders & Payments
            $orderByCode = [];
            $datePairs = [
                1 => ['2026-11-26', '2026-11-28'],
                2 => ['2026-11-27', '2026-11-28'],
                3 => ['2026-11-24', '2026-11-26'],
                4 => ['2026-11-25', '2026-11-27'],
                5 => ['2026-11-18', '2026-11-20'],
            ];

            foreach ($dataset['orders'] ?? [] as $ord) {
                $protoId = (int) $ord['id'];
                $customer = $customerByProtoId[(int) ($ord['customerId'] ?? 1)] ?? User::query()->first();
                $product = $productIdMap[(int) ($ord['productId'] ?? 1)] ?? Product::query()->first();
                if (! $customer || ! $product) {
                    continue;
                }

                $sizeLabel = (string) ($ord['sizeLabel'] ?? 'All-Size');
                $variant = $variantMap[$product->id.'|'.$sizeLabel] ?? $product->variants()->first();
                [$startStr, $endStr] = $datePairs[$protoId] ?? ['2026-11-26', '2026-11-28'];
                $days = max(1, (int) ($ord['days'] ?? 2));
                $total = (int) ($ord['total'] ?? 100000);
                $dp50 = (int) ($ord['dp50'] ?? round($total * 0.5));
                $statusStr = (string) ($ord['status'] ?? 'Diajukan');
                $dbStatus = $this->protoOrderStatusToEnum($statusStr);
                $cleanCode = ltrim((string) $ord['no'], '#');

                $rentalOrder = RentalOrder::query()->updateOrCreate(
                    ['order_code' => $cleanCode],
                    [
                        'customer_id' => $customer->id,
                        'start_date' => $startStr,
                        'end_date' => $endStr,
                        'blocking_end_date' => Carbon::parse($endStr)->toDateString(),
                        'duration_days' => $days,
                        'subtotal' => $total,
                        'deposit_total' => $dp50,
                        'total' => $total,
                        'order_status' => $dbStatus,
                        'notes' => json_encode([
                            'itemsSummary' => (string) ($ord['items'] ?? ''),
                            'payStatus' => (string) ($ord['payStatus'] ?? 'Jaminan 50% Masuk'),
                            'paidAmount' => (int) ($ord['paidAmount'] ?? $dp50),
                            'dailyRate' => (int) ($ord['dailyRate'] ?? $product->rental_price_per_day),
                            'lateDays' => (int) ($ord['lateDays'] ?? 0),
                            'condFee' => (int) ($ord['condFee'] ?? 0),
                            'stockRestored' => in_array($statusStr, ['Dikembalikan', 'Selesai', 'Ditolak', 'Dibatalkan'], true),
                            'protoStatus' => $statusStr,
                        ], JSON_UNESCAPED_UNICODE),
                    ],
                );

                RentalOrderItem::query()->updateOrCreate(
                    ['rental_order_id' => $rentalOrder->id],
                    [
                        'product_id' => $product->id,
                        'product_variant_id' => $variant?->id,
                        'product_name_snapshot' => $product->name,
                        'variant_name_snapshot' => $sizeLabel,
                        'rental_price_snapshot' => (int) ($ord['dailyRate'] ?? $product->rental_price_per_day),
                        'quantity' => max(1, (int) ($ord['qty'] ?? 1)),
                        'duration_days' => $days,
                        'line_total' => $total,
                    ],
                );

                $orderByCode[(string) $ord['no']] = $rentalOrder;
            }

            foreach ($dataset['payments'] ?? [] as $pm) {
                $ordModel = $orderByCode[(string) ($pm['orderNo'] ?? '')] ?? RentalOrder::query()->first();
                if (! $ordModel) {
                    continue;
                }
                Payment::query()->create([
                    'rental_order_id' => $ordModel->id,
                    'method' => $this->protoMethodToEnum((string) ($pm['method'] ?? 'Transfer BCA')),
                    'amount' => (int) ($pm['amount'] ?? 0),
                    'rental_amount' => (int) ($pm['amount'] ?? 0),
                    'deposit_amount' => str_contains((string) ($pm['type'] ?? ''), 'Jaminan') ? (int) ($pm['amount'] ?? 0) : 0,
                    'status' => PaymentStatus::Verified,
                    'reference' => 'PAY-'.strtoupper(Str::random(6)),
                    'customer_note' => json_encode([
                        'typeLabel' => (string) ($pm['type'] ?? 'Jaminan Awal (50%)'),
                        'methodLabel' => (string) ($pm['method'] ?? 'Transfer BCA'),
                        'statusLabel' => (string) ($pm['status'] ?? 'Lunas'),
                    ], JSON_UNESCAPED_UNICODE),
                    'verified_at' => now(),
                    'settled_at' => now(),
                ]);
            }

            // Seed Retail Sales Orders
            foreach ($dataset['sales'] ?? [] as $sIdx => $sale) {
                $buyerName = (string) ($sale['buyer'] ?? 'Heikmatiar Rabbaniy');
                $buyer = User::query()->where('name', 'like', '%'.explode(' ', $buyerName)[0].'%')->first()
                    ?? User::query()->first();
                if (! $buyer) {
                    continue;
                }
                $firstProd = Product::query()->where('brand', (string) ($sale['brand'] ?? 'EIGER'))->first()
                    ?? Product::query()->first();
                $firstVar = $firstProd?->variants()->first();
                $totalSale = (int) ($sale['total'] ?? 1000000);
                $qtySale = max(1, (int) ($sale['qty'] ?? 1));
                $codeSale = ltrim((string) ($sale['no'] ?? ('SL-2026-00'.($sIdx + 1))), '#');

                $soModel = SalesOrder::query()->updateOrCreate(
                    ['order_code' => $codeSale],
                    [
                        'customer_id' => $buyer->id,
                        'subtotal' => $totalSale,
                        'discount_total' => 0,
                        'total' => $totalSale,
                        'payment_status' => PaymentStatus::Verified,
                        'order_status' => SalesOrderStatus::Completed,
                        'notes' => json_encode([
                            'buyerLabel' => $buyerName,
                            'dateLabel' => (string) ($sale['date'] ?? now()->format('d M Y')),
                            'itemSummary' => (string) ($sale['item'] ?? ''),
                            'brand' => (string) ($sale['brand'] ?? 'EIGER'),
                            'methodLabel' => (string) ($sale['method'] ?? 'QRIS Instant'),
                            'statusLabel' => (string) ($sale['status'] ?? 'Lunas'),
                        ], JSON_UNESCAPED_UNICODE),
                        'confirmed_at' => now()->subDays($sIdx + 2),
                        'completed_at' => now()->subDays($sIdx + 1),
                    ],
                );

                SalesOrderItem::query()->updateOrCreate(
                    ['sales_order_id' => $soModel->id],
                    [
                        'product_id' => $firstProd?->id,
                        'product_variant_id' => $firstVar?->id,
                        'product_name_snapshot' => (string) ($sale['item'] ?? ($firstProd?->name ?? 'Gear Outdoor')),
                        'variant_name_snapshot' => $firstVar?->name ?? 'All-Size',
                        'sku_snapshot' => $firstVar?->sku ?? 'GR-SALE',
                        'unit_price_snapshot' => (int) round($totalSale / $qtySale),
                        'quantity' => $qtySale,
                        'line_total' => $totalSale,
                    ],
                );

                SalesPayment::query()->updateOrCreate(
                    ['sales_order_id' => $soModel->id],
                    [
                        'method' => $this->protoMethodToEnum((string) ($sale['method'] ?? 'QRIS'))->value,
                        'amount' => $totalSale,
                        'status' => PaymentStatus::Verified->value,
                        'reference' => 'SLPAY-'.($sIdx + 1),
                        'verified_at' => now(),
                        'settled_at' => now(),
                    ],
                );
            }

            // Seed Stock Logs
            $anyVariant = ProductVariant::query()->first();
            if ($anyVariant && StockMovement::query()->count() === 0) {
                foreach (array_reverse($dataset['stockLogs'] ?? []) as $lg) {
                    StockMovement::query()->create([
                        'product_variant_id' => $anyVariant->id,
                        'type' => str_contains((string) ($lg['tag'] ?? ''), 'KEMBALI')
                            ? StockMovementType::RentalReturn
                            : (str_contains((string) ($lg['tag'] ?? ''), 'DISEWA') ? StockMovementType::RentalOut : StockMovementType::Adjustment),
                        'quantity_before' => $anyVariant->stock_quantity,
                        'quantity_after' => $anyVariant->stock_quantity,
                        'status_after' => (string) ($lg['tag'] ?? 'UPDATE STOK'),
                        'reason' => (string) ($lg['text'] ?? ''),
                    ]);
                }
            }

            Setting::put('webfiks_rekom_rules', json_encode($dataset['rekomRules'] ?? [], JSON_UNESCAPED_UNICODE), 'webfiks');
            Setting::put('webfiks_initialized', '1', 'webfiks');
        });
    }

    /**
     * @return array<string, mixed>
     */
    public function buildLiveState(?User $currentUser = null): array
    {
        $catMeta = json_decode((string) Setting::get('webfiks_category_meta', '{}'), true) ?: [];
        $custMeta = json_decode((string) Setting::get('webfiks_customer_meta', '{}'), true) ?: [];
        $rekomRules = json_decode((string) Setting::get('webfiks_rekom_rules', '[]'), true) ?: [];

        $productsRaw = Product::query()
            ->where('status', ProductStatus::Active->value)
            ->with(['category', 'variants'])
            ->orderBy('id')
            ->get();

        $categoriesRaw = Category::query()
            ->where('is_active', true)
            ->orderBy('sort_order')
            ->orderBy('id')
            ->get();

        $categories = [];
        foreach ($categoriesRaw as $idx => $c) {
            $meta = $catMeta[(string) $c->id] ?? [];
            $catKey = (string) ($meta['catKey'] ?? $c->name);
            $prodCount = $productsRaw->filter(function (Product $p) use ($c, $catKey): bool {
                $spec = $p->specifications ?? [];

                return $p->category_id === $c->id || ($spec['categoryKey'] ?? null) === $catKey;
            })->count();

            $categories[] = [
                'dbId' => $c->id,
                'id' => $catKey,
                'code' => (string) ($meta['code'] ?? ('GR-CAT//0'.($idx + 1))),
                'elev' => (string) ($meta['elev'] ?? 'ALL-TERRAIN'),
                'name' => $c->name,
                'count' => $prodCount,
                'tag' => (string) ($meta['tag'] ?? 'OUTDOOR GEAR'),
                'img' => $c->image_path ?: '/images/products/tenda/1-tenda-1.jpg',
                'desc' => $c->description ?: 'Perlengkapan ekspedisi outdoor terkurasi.',
            ];
        }

        $products = [];
        foreach ($productsRaw as $idx => $p) {
            $spec = is_array($p->specifications) ? $p->specifications : [];
            $catMetaEntry = $p->category_id ? ($catMeta[(string) $p->category_id] ?? []) : [];
            $catKey = (string) ($catMetaEntry['catKey'] ?? $spec['categoryKey'] ?? $p->category?->name ?? 'Tenda');

            $sizeOptions = [];
            foreach ($p->variants as $v) {
                $sizeOptions[] = [
                    'variantId' => $v->id,
                    'label' => $v->name,
                    'stock' => max(0, (int) $v->stock_quantity),
                ];
            }
            if (empty($sizeOptions)) {
                $sizeOptions[] = [
                    'variantId' => null,
                    'label' => 'All-Size',
                    'stock' => 0,
                ];
            }

            $totalAvail = array_sum(array_column($sizeOptions, 'stock'));
            $defaultSize = (string) ($spec['defaultSize'] ?? $sizeOptions[0]['label']);
            $hasDefault = collect($sizeOptions)->contains(fn (array $so) => $so['label'] === $defaultSize);
            if (! $hasDefault) {
                $defaultSize = $sizeOptions[0]['label'];
            }

            $rentPrice = (int) round((float) $p->rental_price_per_day);
            $buyPrice = (int) round((float) ($p->sale_price ?: ($rentPrice * 16)));
            $img = $p->thumbnail_path ?: '/images/products/tenda/1-tenda-1.jpg';
            $gallery = ! empty($spec['gallery']) && is_array($spec['gallery']) ? $spec['gallery'] : [$img];

            $products[] = [
                'id' => $p->id,
                'serial' => (string) ($spec['serial'] ?? ('GR-EQ//'.str_pad((string) $p->id, 2, '0', STR_PAD_LEFT))),
                'brand' => (string) ($p->brand ?: 'GEARORA'),
                'elevGrade' => (string) ($spec['elevGrade'] ?? '3.000M · EXPEDITION GRADE'),
                'name' => $p->name,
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
                'condition' => (string) ($spec['condition'] ?? 'Baik · Lulus Inspeksi Basecamp'),
                'img' => $img,
                'gallery' => $gallery,
                'specs' => (string) ($spec['specs'] ?? $p->description ?? 'Standar ekspedisi Gearora.'),
                'guideTitle' => (string) ($spec['guideTitle'] ?? ('Panduan Penggunaan '.$p->name)),
                'guideTime' => (string) ($spec['guideTime'] ?? '± 5 Menit Persiapan'),
                'guideSteps' => ! empty($spec['guideSteps']) && is_array($spec['guideSteps']) ? $spec['guideSteps'] : [
                    ['step' => '01 · Pemeriksaan Awal', 'desc' => 'Pastikan seluruh komponen lengkap sebelum digunakan di lapangan.'],
                    ['step' => '02 · Pemasangan Standar', 'desc' => 'Ikuti prosedur pemasangan sesuai spesifikasi teknis perlengkapan.'],
                ],
                'guideWarning' => (string) ($spec['guideWarning'] ?? 'Bersihkan dan keringkan perlengkapan sebelum dikembalikan ke basecamp.'),
            ];
        }

        // Users & Customers
        $allUsers = User::query()->with('roles')->orderBy('id')->get();
        $adminUsers = [];
        $adminCustomers = [];

        foreach ($allUsers as $u) {
            $protoRole = $this->userToProtoRole($u);
            $adminUsers[] = [
                'id' => $u->id,
                'name' => $u->name,
                'email' => $u->email,
                'role' => $protoRole,
                'active' => (bool) $u->is_active,
            ];

            if ($protoRole === 'pelanggan') {
                $cMeta = $custMeta[(string) $u->id] ?? [];
                $adminCustomers[] = [
                    'id' => $u->id,
                    'name' => $u->name,
                    'email' => $u->email,
                    'hp' => $u->phone ?: '0812-3456-7890',
                    'address' => $u->address ?: 'Purwokerto, Banyumas',
                    'ktpStatus' => (string) ($cMeta['ktpStatus'] ?? 'KTP Terverifikasi'),
                ];
            }
        }

        // Rental Orders
        $ordersRaw = RentalOrder::query()
            ->with(['customer', 'items.product'])
            ->orderByDesc('id')
            ->get();

        $adminOrders = [];
        foreach ($ordersRaw as $o) {
            $meta = json_decode((string) $o->notes, true) ?: [];
            $firstItem = $o->items->first();
            $statusLabel = (string) ($meta['protoStatus'] ?? $this->enumOrderStatusToProto($o->order_status));
            $totalInt = (int) round((float) $o->total);
            $dpInt = (int) round((float) ($o->deposit_total ?: ($totalInt * 0.5)));
            $startFmt = $o->start_date ? $o->start_date->format('d M') : '26 Nov';
            $endFmt = $o->end_date ? $o->end_date->format('d M Y') : '28 Nov 2026';

            $itemsSummary = (string) ($meta['itemsSummary'] ?? '');
            if ($itemsSummary === '' && $o->items->isNotEmpty()) {
                $itemsSummary = $o->items->map(function (RentalOrderItem $it): string {
                    $sz = $it->variant_name_snapshot ? " (Size {$it->variant_name_snapshot})" : '';

                    return "{$it->quantity}x {$it->product_name_snapshot}{$sz}";
                })->implode(', ');
            }

            $codeDisplay = str_starts_with($o->order_code, '#') ? $o->order_code : '#'.$o->order_code;

            $adminOrders[] = [
                'id' => $o->id,
                'no' => $codeDisplay,
                'customerId' => $o->customer_id,
                'cust' => $o->customer?->name ?? 'Pelanggan Gearora',
                'startDate' => $o->start_date?->toDateString() ?? '2026-11-26',
                'endDate' => $o->end_date?->toDateString() ?? '2026-11-28',
                'dates' => "{$startFmt} – {$endFmt}",
                'days' => max(1, (int) $o->duration_days),
                'items' => $itemsSummary ?: '1x Perlengkapan Outdoor',
                'productId' => $firstItem?->product_id ?? ($products[0]['id'] ?? 1),
                'productImg' => $firstItem?->product?->thumbnail_path ?: '/images/products/tenda/1-tenda-1.jpg',
                'sizeLabel' => $firstItem?->variant_name_snapshot ?: 'All-Size',
                'qty' => max(1, (int) ($firstItem?->quantity ?? 1)),
                'dailyRate' => (int) ($meta['dailyRate'] ?? round((float) ($firstItem?->rental_price_snapshot ?? 50000))),
                'total' => $totalInt,
                'dp50' => $dpInt,
                'paidAmount' => (int) ($meta['paidAmount'] ?? $dpInt),
                'payStatus' => (string) ($meta['payStatus'] ?? 'Jaminan 50% Masuk'),
                'status' => $statusLabel,
                'lateDays' => (int) ($meta['lateDays'] ?? 0),
                'condFee' => (int) ($meta['condFee'] ?? 0),
            ];
        }

        // Payments
        $paymentsRaw = Payment::query()->with(['order.customer'])->orderByDesc('id')->get();
        $adminPayments = [];
        foreach ($paymentsRaw as $pm) {
            $pMeta = json_decode((string) $pm->customer_note, true) ?: [];
            $ordCode = $pm->order ? (str_starts_with($pm->order->order_code, '#') ? $pm->order->order_code : '#'.$pm->order->order_code) : '#GR-2026';
            $adminPayments[] = [
                'id' => $pm->id,
                'orderNo' => $ordCode,
                'cust' => $pm->order?->customer?->name ?? 'Pelanggan Gearora',
                'totalRent' => (int) round((float) ($pm->order?->total ?? $pm->amount)),
                'type' => (string) ($pMeta['typeLabel'] ?? ($pm->deposit_amount > 0 ? 'Jaminan Awal (50%)' : 'Pelunasan Sewa')),
                'amount' => (int) round((float) $pm->amount),
                'method' => (string) ($pMeta['methodLabel'] ?? $this->enumMethodToProto($pm->method)),
                'status' => (string) ($pMeta['statusLabel'] ?? ($pm->status === PaymentStatus::Verified ? 'Lunas' : 'Menunggu')),
            ];
        }

        // Sales Orders
        $salesRaw = SalesOrder::query()->with(['customer', 'items.product'])->orderByDesc('id')->get();
        $ownerSales = [];
        foreach ($salesRaw as $so) {
            $sMeta = json_decode((string) $so->notes, true) ?: [];
            $firstIt = $so->items->first();
            $codeSale = str_starts_with($so->order_code, '#') ? $so->order_code : '#'.$so->order_code;
            $ownerSales[] = [
                'id' => $so->id,
                'no' => $codeSale,
                'date' => (string) ($sMeta['dateLabel'] ?? $so->created_at?->format('d M Y') ?? now()->format('d M Y')),
                'buyer' => (string) ($sMeta['buyerLabel'] ?? $so->customer?->name ?? 'Pelanggan Gearora'),
                'item' => (string) ($sMeta['itemSummary'] ?? ($firstIt ? "{$firstIt->quantity}x {$firstIt->product_name_snapshot} (Size {$firstIt->variant_name_snapshot})" : 'Unit Baru')),
                'brand' => (string) ($sMeta['brand'] ?? $firstIt?->product?->brand ?? 'GEARORA'),
                'qty' => max(1, (int) ($firstIt?->quantity ?? 1)),
                'total' => (int) $so->total,
                'method' => (string) ($sMeta['methodLabel'] ?? 'QRIS Instant'),
                'status' => (string) ($sMeta['statusLabel'] ?? 'Lunas'),
            ];
        }

        // Stock Movements
        $logsRaw = StockMovement::query()->with('variant.product')->orderByDesc('id')->limit(30)->get();
        $stockLogs = [];
        foreach ($logsRaw as $lg) {
            $tag = $lg->status_after ?: match ($lg->type) {
                StockMovementType::RentalReturn, StockMovementType::Addition => '+STOK KEMBALI',
                StockMovementType::RentalOut => '-DISEWA',
                StockMovementType::Sale => '-TERJUAL',
                default => 'UPDATE STOK',
            };
            $color = match ($lg->type) {
                StockMovementType::RentalReturn, StockMovementType::Addition => 'text-emerald-300',
                StockMovementType::Damage, StockMovementType::Lost => 'text-red-300',
                default => 'text-amber-300',
            };
            $stockLogs[] = [
                'id' => $lg->id,
                'tag' => $tag,
                'color' => $color,
                'time' => $lg->created_at ? $lg->created_at->format('d M H:i') : 'Baru saja',
                'text' => $lg->reason ?: (($lg->variant?->product?->name ?? 'Produk')." stok: {$lg->quantity_before} → {$lg->quantity_after}"),
            ];
        }

        $profileUser = $currentUser
            ?? User::query()->where('email', '541251139@student.smktelkom-pwt.sch.id')->first()
            ?? User::query()->first();

        return [
            'categories' => $categories,
            'products' => $products,
            'customers' => $adminCustomers,
            'orders' => $adminOrders,
            'payments' => $adminPayments,
            'sales' => $ownerSales,
            'stockLogs' => $stockLogs,
            'rekomRules' => array_values($rekomRules),
            'users' => $adminUsers,
            'currentProfile' => $profileUser ? [
                'id' => $profileUser->id,
                'name' => $profileUser->name,
                'email' => $profileUser->email,
                'phone' => $profileUser->phone ?: '0812-3456-7890',
                'address' => $profileUser->address ?: 'Jl. DI Panjaitan, Purwokerto Selatan',
                'role' => $this->userToProtoRole($profileUser),
            ] : null,
        ];
    }

    public function protoRoleToEnum(string $protoRole): RoleName
    {
        return match ($protoRole) {
            'admin' => RoleName::Admin,
            'petugas_gudang', 'gudang', 'warehouse_staff' => RoleName::WarehouseStaff,
            'pemilik_usaha', 'owner' => RoleName::Owner,
            default => RoleName::Customer,
        };
    }

    public function userToProtoRole(User $user): string
    {
        if ($user->hasRole(RoleName::Admin)) {
            return 'admin';
        }
        if ($user->hasRole(RoleName::WarehouseStaff)) {
            return 'petugas_gudang';
        }
        if ($user->hasRole(RoleName::Owner)) {
            return 'pemilik_usaha';
        }

        return 'pelanggan';
    }

    public function protoOrderStatusToEnum(string $status): RentalOrderStatus
    {
        return match ($status) {
            'Dikonfirmasi' => RentalOrderStatus::Confirmed,
            'Disiapkan' => RentalOrderStatus::ReadyForPickup,
            'Disewa' => RentalOrderStatus::PickedUp,
            'Dikembalikan' => RentalOrderStatus::Returned,
            'Selesai' => RentalOrderStatus::Completed,
            'Ditolak', 'Dibatalkan' => RentalOrderStatus::Cancelled,
            default => RentalOrderStatus::PendingPayment,
        };
    }

    public function enumOrderStatusToProto(RentalOrderStatus $status): string
    {
        return match ($status) {
            RentalOrderStatus::Confirmed => 'Dikonfirmasi',
            RentalOrderStatus::ReadyForPickup => 'Disiapkan',
            RentalOrderStatus::PickedUp => 'Disewa',
            RentalOrderStatus::Returned => 'Dikembalikan',
            RentalOrderStatus::Completed => 'Selesai',
            RentalOrderStatus::Cancelled => 'Dibatalkan',
            default => 'Diajukan',
        };
    }

    public function protoMethodToEnum(string $method): PaymentMethod
    {
        $lower = strtolower($method);
        if (str_contains($lower, 'qris') || str_contains($lower, 'midtrans')) {
            return PaymentMethod::Midtrans;
        }
        if (str_contains($lower, 'tunai') || str_contains($lower, 'cash')) {
            return PaymentMethod::Cash;
        }

        return PaymentMethod::Transfer;
    }

    public function enumMethodToProto(PaymentMethod $method): string
    {
        return match ($method) {
            PaymentMethod::Midtrans => 'QRIS',
            PaymentMethod::Cash => 'Tunai di Basecamp',
            PaymentMethod::Transfer => 'Transfer BCA',
        };
    }
}
