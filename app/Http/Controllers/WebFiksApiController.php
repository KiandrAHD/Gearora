<?php

namespace App\Http\Controllers;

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
use App\Models\RentalAssetAssignment;
use App\Models\RentalOrder;
use App\Models\RentalOrderItem;
use App\Models\Role;
use App\Models\SalesOrder;
use App\Models\SalesOrderItem;
use App\Models\SalesPayment;
use App\Models\Setting;
use App\Models\StockMovement;
use App\Models\User;
use App\Services\WebFiksDatabaseService;
use Carbon\Carbon;
use Database\Seeders\RolePermissionSeeder;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;

class WebFiksApiController extends Controller
{
    public function __construct(private readonly WebFiksDatabaseService $db) {}

    public function state(Request $request): JsonResponse
    {
        $this->db->ensureInitialized();

        return response()->json([
            'ok' => true,
            'csrfToken' => csrf_token(),
            'state' => $this->db->buildLiveState($this->resolveCurrentUser($request)),
        ]);
    }

    public function storeOrder(Request $request): JsonResponse
    {
        $this->db->ensureInitialized();

        $txType = $request->string('tx_type', 'sewa')->toString();
        $productId = $request->integer('product_id');
        $sizeLabel = trim($request->string('size_label', 'All-Size')->toString());
        $qty = max(1, $request->integer('qty', 1));
        $startDate = $request->string('start_date', now()->toDateString())->toString();
        $endDate = $request->string('end_date', now()->addDays(2)->toDateString())->toString();
        $methodLabel = $request->string('payment_method', 'Transfer BCA')->toString();

        $customer = $this->resolveCurrentCustomer($request);

        return DB::transaction(function () use ($request, $txType, $productId, $sizeLabel, $qty, $startDate, $endDate, $methodLabel, $customer): JsonResponse {
            $product = Product::query()->lockForUpdate()->findOrFail($productId);
            $variant = ProductVariant::query()
                ->where('product_id', $product->id)
                ->where('name', $sizeLabel)
                ->lockForUpdate()
                ->first()
                ?? ProductVariant::query()->where('product_id', $product->id)->lockForUpdate()->first();

            if (! $variant) {
                return response()->json(['ok' => false, 'message' => 'Ukuran produk tidak tersedia.'], 422);
            }

            if ($variant->stock_quantity < $qty) {
                return response()->json([
                    'ok' => false,
                    'message' => "Stok ukuran {$variant->name} sisa {$variant->stock_quantity} unit.",
                ], 422);
            }

            $qtyBefore = (int) $variant->stock_quantity;
            $variant->stock_quantity = $qtyBefore - $qty;
            $variant->save();

            if ($txType === 'beli') {
                $unitPrice = (int) round((float) ($product->sale_price ?: ($product->rental_price_per_day * 15)));
                $totalSale = $unitPrice * $qty;
                $nextNum = ((int) SalesOrder::query()->max('id')) + 20;
                $code = 'SL-2026-'.str_pad((string) $nextNum, 4, '0', STR_PAD_LEFT);
                $itemSummary = "{$qty}x {$product->name} (Size {$variant->name})";

                $salesOrder = SalesOrder::query()->create([
                    'order_code' => $code,
                    'customer_id' => $customer->id,
                    'subtotal' => $totalSale,
                    'discount_total' => 0,
                    'total' => $totalSale,
                    'payment_status' => PaymentStatus::Verified,
                    'order_status' => SalesOrderStatus::Completed,
                    'notes' => json_encode([
                        'buyerLabel' => $customer->name,
                        'dateLabel' => now()->format('d M Y'),
                        'itemSummary' => $itemSummary,
                        'brand' => $product->brand ?: 'GEARORA',
                        'methodLabel' => $methodLabel,
                        'statusLabel' => 'Lunas',
                    ], JSON_UNESCAPED_UNICODE),
                    'confirmed_at' => now(),
                    'completed_at' => now(),
                ]);

                SalesOrderItem::query()->create([
                    'sales_order_id' => $salesOrder->id,
                    'product_id' => $product->id,
                    'product_variant_id' => $variant->id,
                    'product_name_snapshot' => $product->name,
                    'variant_name_snapshot' => $variant->name,
                    'sku_snapshot' => $variant->sku,
                    'unit_price_snapshot' => $unitPrice,
                    'quantity' => $qty,
                    'line_total' => $totalSale,
                ]);

                SalesPayment::query()->create([
                    'sales_order_id' => $salesOrder->id,
                    'method' => $this->db->protoMethodToEnum($methodLabel)->value,
                    'amount' => $totalSale,
                    'status' => PaymentStatus::Verified->value,
                    'reference' => 'SLPAY-'.strtoupper(Str::random(6)),
                    'verified_at' => now(),
                    'settled_at' => now(),
                ]);

                StockMovement::query()->create([
                    'product_variant_id' => $variant->id,
                    'type' => StockMovementType::Sale,
                    'quantity_before' => $qtyBefore,
                    'quantity_after' => $variant->stock_quantity,
                    'status_after' => "-{$qty} TERJUAL",
                    'reason' => "{$itemSummary} dibeli oleh {$customer->name} (#{$code}). Stok: {$qtyBefore} → {$variant->stock_quantity}.",
                    'user_id' => $customer->id,
                ]);

                return response()->json([
                    'ok' => true,
                    'txType' => 'beli',
                    'orderNo' => '#'.$code,
                    'message' => "Pembelian #{$code} berhasil.",
                    'state' => $this->db->buildLiveState($this->resolveCurrentUser($request)),
                ]);
            }

            // Penyewaan Jaminan 50%
            $d1 = Carbon::parse($startDate)->startOfDay();
            $d2 = Carbon::parse($endDate)->startOfDay();
            if ($d2->lessThan($d1)) {
                $d2 = $d1->copy()->addDays(1);
            }
            $days = max(1, (int) $d1->diffInDays($d2));
            $dailyRate = (int) round((float) $product->rental_price_per_day);
            $totalRent = $dailyRate * $qty * $days;
            $upfront50 = (int) round($totalRent * 0.5);

            $nextSeq = ((int) RentalOrder::query()->max('id')) + 41;
            $code = 'GR-2026-'.str_pad((string) $nextSeq, 4, '0', STR_PAD_LEFT);
            while (RentalOrder::query()->where('order_code', $code)->exists()) {
                $nextSeq++;
                $code = 'GR-2026-'.str_pad((string) $nextSeq, 4, '0', STR_PAD_LEFT);
            }

            $itemSummary = "{$qty}x {$product->name} (Size {$variant->name})";

            $spec = is_array($product->specifications) ? $product->specifications : [];
            $spec['rentedStock'] = ((int) ($spec['rentedStock'] ?? 0)) + $qty;
            $product->specifications = $spec;
            $product->save();

            $rentalOrder = RentalOrder::query()->create([
                'order_code' => $code,
                'customer_id' => $customer->id,
                'start_date' => $d1->toDateString(),
                'end_date' => $d2->toDateString(),
                'blocking_end_date' => $d2->toDateString(),
                'duration_days' => $days,
                'subtotal' => $totalRent,
                'deposit_total' => $upfront50,
                'total' => $totalRent,
                'order_status' => RentalOrderStatus::PendingPayment,
                'notes' => json_encode([
                    'itemsSummary' => $itemSummary,
                    'payStatus' => 'Jaminan 50% Masuk',
                    'paidAmount' => $upfront50,
                    'dailyRate' => $dailyRate * $qty,
                    'lateDays' => 0,
                    'condFee' => 0,
                    'stockRestored' => false,
                    'protoStatus' => 'Diajukan',
                ], JSON_UNESCAPED_UNICODE),
            ]);

            RentalOrderItem::query()->create([
                'rental_order_id' => $rentalOrder->id,
                'product_id' => $product->id,
                'product_variant_id' => $variant->id,
                'product_name_snapshot' => $product->name,
                'variant_name_snapshot' => $variant->name,
                'rental_price_snapshot' => $dailyRate,
                'quantity' => $qty,
                'duration_days' => $days,
                'line_total' => $totalRent,
            ]);

            Payment::query()->create([
                'rental_order_id' => $rentalOrder->id,
                'method' => $this->db->protoMethodToEnum($methodLabel),
                'amount' => $upfront50,
                'rental_amount' => $upfront50,
                'deposit_amount' => $upfront50,
                'status' => PaymentStatus::Verified,
                'reference' => 'PAY-'.strtoupper(Str::random(6)),
                'customer_note' => json_encode([
                    'typeLabel' => 'Jaminan Awal (50%)',
                    'methodLabel' => $methodLabel,
                    'statusLabel' => 'Lunas',
                ], JSON_UNESCAPED_UNICODE),
                'verified_at' => now(),
                'settled_at' => now(),
            ]);

            StockMovement::query()->create([
                'product_variant_id' => $variant->id,
                'type' => StockMovementType::RentalOut,
                'quantity_before' => $qtyBefore,
                'quantity_after' => $variant->stock_quantity,
                'status_after' => "-{$qty} DISEWA",
                'reason' => "{$itemSummary} disewa oleh {$customer->name} (#{$code}). Stok: {$qtyBefore} → {$variant->stock_quantity}.",
                'user_id' => $customer->id,
            ]);

            return response()->json([
                'ok' => true,
                'txType' => 'sewa',
                'orderId' => $rentalOrder->id,
                'orderNo' => '#'.$code,
                'message' => "Pesanan #{$code} berhasil dibuat.",
                'state' => $this->db->buildLiveState($this->resolveCurrentUser($request)),
            ]);
        });
    }

    public function cancelOrder(Request $request, RentalOrder $order): JsonResponse
    {
        $this->db->ensureInitialized();

        return DB::transaction(function () use ($request, $order): JsonResponse {
            $meta = json_decode((string) $order->notes, true) ?: [];
            $this->restoreOrderStockIfNeeded($order, $meta, 'BATAL SEWA', 'dibatalkan oleh pelanggan');

            $meta['protoStatus'] = 'Dibatalkan';
            $order->order_status = RentalOrderStatus::Cancelled;
            $order->cancelled_at = now();
            $order->cancellation_reason = 'Dibatalkan oleh pelanggan';
            $order->notes = json_encode($meta, JSON_UNESCAPED_UNICODE);
            $order->save();

            return response()->json([
                'ok' => true,
                'message' => 'Pesanan berhasil dibatalkan.',
                'state' => $this->db->buildLiveState($this->resolveCurrentUser($request)),
            ]);
        });
    }

    public function updateOrderStatus(Request $request, RentalOrder $order): JsonResponse
    {
        $this->db->ensureInitialized();

        $target = trim($request->string('status', '')->toString());
        $flow = ['Diajukan', 'Dikonfirmasi', 'Disiapkan', 'Disewa', 'Dikembalikan', 'Selesai'];

        return DB::transaction(function () use ($request, $order, $target, $flow): JsonResponse {
            $meta = json_decode((string) $order->notes, true) ?: [];
            $currentProto = (string) ($meta['protoStatus'] ?? $this->db->enumOrderStatusToProto($order->order_status));

            if ($target === '') {
                $idx = array_search($currentProto, $flow, true);
                $target = ($idx !== false && $idx < count($flow) - 1) ? $flow[$idx + 1] : $currentProto;
            }

            if (in_array($target, ['Dikembalikan', 'Selesai', 'Ditolak', 'Dibatalkan'], true)) {
                $this->restoreOrderStockIfNeeded($order, $meta, '+STOK KEMBALI', "status diubah ke {$target}");
            } else {
                $anyVariant = $order->items()->first()?->product_variant_id
                    ? ProductVariant::query()->find($order->items()->first()?->product_variant_id)
                    : ProductVariant::query()->first();
                if ($anyVariant) {
                    StockMovement::query()->create([
                        'product_variant_id' => $anyVariant->id,
                        'type' => StockMovementType::Adjustment,
                        'quantity_before' => $anyVariant->stock_quantity,
                        'quantity_after' => $anyVariant->stock_quantity,
                        'status_after' => 'STATUS → '.strtoupper($target),
                        'reason' => "Pesanan #{$order->order_code} ({$order->customer?->name}) diubah menjadi {$target}.",
                    ]);
                }
            }

            $meta['protoStatus'] = $target;
            if ($target === 'Selesai') {
                $meta['payStatus'] = 'Lunas 100%';
                $meta['paidAmount'] = (int) round((float) $order->total);
            }
            $order->order_status = $this->db->protoOrderStatusToEnum($target);
            if (in_array($target, ['Ditolak', 'Dibatalkan'], true)) {
                $order->cancelled_at = now();
                $order->cancellation_reason = $target;
            }
            $order->notes = json_encode($meta, JSON_UNESCAPED_UNICODE);
            $order->save();

            return response()->json([
                'ok' => true,
                'message' => "Status pesanan diubah ke {$target}.",
                'state' => $this->db->buildLiveState($this->resolveCurrentUser($request)),
            ]);
        });
    }

    public function completeReturn(Request $request, RentalOrder $order): JsonResponse
    {
        $this->db->ensureInitialized();

        $stage = $request->string('stage', 'admin')->toString();
        $lateDays = max(0, $request->integer('late_days', 0));
        $condType = $request->string('cond_type', 'Baik')->toString();
        $condFee = max(0, $request->integer('cond_fee', 0));
        $noteText = $request->string('note', '')->toString();

        return DB::transaction(function () use ($request, $order, $stage, $lateDays, $condType, $condFee, $noteText): JsonResponse {
            $meta = json_decode((string) $order->notes, true) ?: [];
            $dailyRate = (int) ($meta['dailyRate'] ?? round((float) ($order->items()->first()?->rental_price_snapshot ?? 50000)));
            $lateFee = $lateDays * $dailyRate;
            $totalPenalty = $lateFee + $condFee;

            $tag = $stage === 'gudang' ? 'INSPEKSI GUDANG' : '+STOK KEMBALI';
            $reasonSuffix = $stage === 'gudang'
                ? "Inspeksi Gudang ({$condType}). {$noteText}"
                : "Pengembalian selesai kondisi {$condType}.";
            $this->restoreOrderStockIfNeeded($order, $meta, $tag, $reasonSuffix);

            if ($stage === 'gudang') {
                $meta['protoStatus'] = 'Dikembalikan';
                $meta['gudangNote'] = $noteText;
                $meta['gudangCond'] = $condType;
                $order->order_status = RentalOrderStatus::Returned;
            } else {
                $meta['protoStatus'] = 'Selesai';
                $meta['payStatus'] = 'Lunas 100%';
                $meta['paidAmount'] = (int) round((float) $order->total);
                $meta['lateDays'] = $lateDays;
                $meta['condFee'] = $condFee;
                $order->order_status = RentalOrderStatus::Completed;

                if ($totalPenalty > 0) {
                    Payment::query()->create([
                        'rental_order_id' => $order->id,
                        'method' => $this->db->protoMethodToEnum('Tunai di Basecamp'),
                        'amount' => $totalPenalty,
                        'rental_amount' => $totalPenalty,
                        'deposit_amount' => 0,
                        'status' => PaymentStatus::Verified,
                        'reference' => 'DENDA-'.strtoupper(Str::random(5)),
                        'customer_note' => json_encode([
                            'typeLabel' => "Denda ({$lateDays} Hr + {$condType})",
                            'methodLabel' => 'Tunai di Basecamp',
                            'statusLabel' => 'Lunas',
                        ], JSON_UNESCAPED_UNICODE),
                        'verified_at' => now(),
                        'settled_at' => now(),
                    ]);
                }
            }

            $order->notes = json_encode($meta, JSON_UNESCAPED_UNICODE);
            $order->save();

            return response()->json([
                'ok' => true,
                'message' => 'Pengembalian berhasil dicatat.',
                'state' => $this->db->buildLiveState($this->resolveCurrentUser($request)),
            ]);
        });
    }

    public function storeProduct(Request $request): JsonResponse
    {
        $this->db->ensureInitialized();

        return DB::transaction(function () use ($request): JsonResponse {
            $name = trim($request->string('name', 'Gear Baru GEARORA')->toString()) ?: 'Gear Baru GEARORA';
            $brand = strtoupper(trim($request->string('brand', 'GEARORA')->toString()) ?: 'GEARORA');
            $categoryKey = trim($request->string('category', 'Tenda')->toString()) ?: 'Tenda';
            $rentPrice = max(1000, $request->integer('rent_price', 50000));
            $buyPrice = max(1000, $request->integer('buy_price', 950000));
            $specs = trim($request->string('specs', 'Waterproof PU 3000mm · Lulus Inspeksi Basecamp.')->toString());
            $sizeOptions = $request->input('size_options', [['label' => 'All-Size', 'stock' => 4]]);
            if (! is_array($sizeOptions) || empty($sizeOptions)) {
                $sizeOptions = [['label' => 'All-Size', 'stock' => 4]];
            }

            $category = $this->findCategoryByKeyOrName($categoryKey);
            $defaultImg = $this->defaultImageForCategory($categoryKey);
            $slug = Str::slug($name).'-'.strtolower(Str::random(4));
            $nextSerialNum = Product::query()->count() + 1;

            $product = Product::query()->create([
                'category_id' => $category?->id,
                'name' => $name,
                'slug' => $slug,
                'description' => $specs,
                'brand' => $brand,
                'type' => ProductType::Both,
                'status' => ProductStatus::Active,
                'specifications' => [
                    'serial' => 'GR-EQ//NEW-'.str_pad((string) $nextSerialNum, 2, '0', STR_PAD_LEFT),
                    'elevGrade' => '3.000M · EXPEDITION GRADE',
                    'categoryKey' => $categoryKey,
                    'condition' => 'Baik · Lulus Inspeksi Basecamp',
                    'specs' => $specs,
                    'hasSize' => true,
                    'sizeLabel' => 'Pilih Opsi Size',
                    'defaultSize' => (string) ($sizeOptions[0]['label'] ?? 'All-Size'),
                    'rentedStock' => 0,
                    'gallery' => [$defaultImg],
                    'guideTitle' => 'Panduan Penggunaan & Perawatan '.$name,
                    'guideTime' => '± 5 Menit Persiapan',
                    'guideSteps' => [
                        ['step' => '01 · Pemeriksaan Awal', 'desc' => 'Pastikan seluruh komponen lengkap sebelum digunakan di lapangan.'],
                        ['step' => '02 · Pemasangan', 'desc' => 'Ikuti prosedur standar pemasangan sesuai spesifikasi produk.'],
                    ],
                    'guideWarning' => 'Bersihkan dan keringkan perlengkapan sebelum dikembalikan ke basecamp.',
                ],
                'requires_deposit' => true,
                'deposit_amount' => round($rentPrice * 0.5),
                'rental_price_per_day' => $rentPrice,
                'sale_price' => $buyPrice,
                'is_featured' => false,
                'thumbnail_path' => $defaultImg,
            ]);

            ProductImage::query()->create([
                'product_id' => $product->id,
                'path' => $defaultImg,
                'alt' => $product->name,
                'sort_order' => 0,
                'is_primary' => true,
            ]);

            $firstVariant = null;
            $totalStock = 0;
            foreach (array_values($sizeOptions) as $idx => $so) {
                $lbl = trim((string) ($so['label'] ?? 'All-Size')) ?: 'All-Size';
                $stk = max(0, (int) ($so['stock'] ?? 0));
                $totalStock += $stk;
                $sku = substr(strtoupper('GR-'.$product->id.'-'.($idx + 1).'-'.Str::slug($lbl).'-'.Str::random(3)), 0, 90);
                $v = ProductVariant::query()->create([
                    'product_id' => $product->id,
                    'name' => $lbl,
                    'sku' => $sku,
                    'attributes' => ['size' => $lbl],
                    'rental_price_per_day' => $rentPrice,
                    'sale_price' => $buyPrice,
                    'stock_quantity' => $stk,
                    'is_active' => true,
                    'sort_order' => $idx,
                ]);
                $firstVariant ??= $v;
            }

            if ($firstVariant) {
                StockMovement::query()->create([
                    'product_variant_id' => $firstVariant->id,
                    'type' => StockMovementType::Initial,
                    'quantity_before' => 0,
                    'quantity_after' => $totalStock,
                    'status_after' => 'PRODUK BARU',
                    'reason' => "Produk baru \"{$name}\" ({$brand}) ditambahkan dengan total stok {$totalStock} unit.",
                ]);
            }

            return response()->json([
                'ok' => true,
                'productId' => $product->id,
                'message' => 'Produk baru ditambahkan.',
                'state' => $this->db->buildLiveState($this->resolveCurrentUser($request)),
            ]);
        });
    }

    public function updateProduct(Request $request, Product $product): JsonResponse
    {
        $this->db->ensureInitialized();

        return DB::transaction(function () use ($request, $product): JsonResponse {
            $name = trim($request->string('name', $product->name)->toString()) ?: $product->name;
            $brand = strtoupper(trim($request->string('brand', (string) $product->brand)->toString()) ?: 'GEARORA');
            $categoryKey = trim($request->string('category', 'Tenda')->toString()) ?: 'Tenda';
            $rentPrice = max(1000, $request->integer('rent_price', (int) $product->rental_price_per_day));
            $buyPrice = max(1000, $request->integer('buy_price', (int) $product->sale_price));
            $specs = trim($request->string('specs', (string) $product->description)->toString());
            $sizeOptions = $request->input('size_options', []);

            $category = $this->findCategoryByKeyOrName($categoryKey);
            $specArr = is_array($product->specifications) ? $product->specifications : [];
            $specArr['categoryKey'] = $categoryKey;
            $specArr['specs'] = $specs;
            if (is_array($sizeOptions) && ! empty($sizeOptions)) {
                $specArr['defaultSize'] = (string) ($sizeOptions[0]['label'] ?? 'All-Size');
            }

            $product->update([
                'category_id' => $category?->id ?? $product->category_id,
                'name' => $name,
                'description' => $specs,
                'brand' => $brand,
                'rental_price_per_day' => $rentPrice,
                'deposit_amount' => round($rentPrice * 0.5),
                'sale_price' => $buyPrice,
                'specifications' => $specArr,
            ]);

            if (is_array($sizeOptions) && ! empty($sizeOptions)) {
                $existingVariants = $product->variants()->get();
                $keptIds = [];
                foreach (array_values($sizeOptions) as $idx => $so) {
                    $lbl = trim((string) ($so['label'] ?? 'All-Size')) ?: 'All-Size';
                    $stk = max(0, (int) ($so['stock'] ?? 0));
                    $match = $existingVariants->firstWhere('name', $lbl) ?? ($existingVariants[$idx] ?? null);

                    if ($match && ! in_array($match->id, $keptIds, true)) {
                        $match->update([
                            'name' => $lbl,
                            'attributes' => ['size' => $lbl],
                            'rental_price_per_day' => $rentPrice,
                            'sale_price' => $buyPrice,
                            'stock_quantity' => $stk,
                            'sort_order' => $idx,
                        ]);
                        $keptIds[] = $match->id;
                    } else {
                        $sku = substr(strtoupper('GR-'.$product->id.'-'.($idx + 1).'-'.Str::slug($lbl).'-'.Str::random(3)), 0, 90);
                        $created = ProductVariant::query()->create([
                            'product_id' => $product->id,
                            'name' => $lbl,
                            'sku' => $sku,
                            'attributes' => ['size' => $lbl],
                            'rental_price_per_day' => $rentPrice,
                            'sale_price' => $buyPrice,
                            'stock_quantity' => $stk,
                            'is_active' => true,
                            'sort_order' => $idx,
                        ]);
                        $keptIds[] = $created->id;
                    }
                }

                $toDelete = $product->variants()->whereNotIn('id', $keptIds)->get();
                foreach ($toDelete as $delVar) {
                    $assetIds = $delVar->rentalAssets()->pluck('id');
                    if ($assetIds->isNotEmpty()) {
                        RentalAssetAssignment::query()->whereIn('rental_asset_id', $assetIds)->delete();
                    }
                    $delVar->delete();
                }

                $firstVar = $product->variants()->first();
                if ($firstVar) {
                    StockMovement::query()->create([
                        'product_variant_id' => $firstVar->id,
                        'type' => StockMovementType::Adjustment,
                        'quantity_before' => $firstVar->stock_quantity,
                        'quantity_after' => $firstVar->stock_quantity,
                        'status_after' => 'EDIT PRODUK',
                        'reason' => "Data produk & opsi size \"{$name}\" diperbarui oleh Admin.",
                    ]);
                }
            }

            return response()->json([
                'ok' => true,
                'message' => 'Perubahan produk disimpan.',
                'state' => $this->db->buildLiveState($this->resolveCurrentUser($request)),
            ]);
        });
    }

    public function destroyProduct(Request $request, Product $product): JsonResponse
    {
        $this->db->ensureInitialized();

        return DB::transaction(function () use ($request, $product): JsonResponse {
            $variantIds = $product->variants()->pluck('id');
            if ($variantIds->isNotEmpty()) {
                $assetIds = DB::table('rental_assets')->whereIn('product_variant_id', $variantIds)->pluck('id');
                if ($assetIds->isNotEmpty()) {
                    RentalAssetAssignment::query()->whereIn('rental_asset_id', $assetIds)->delete();
                }
            }

            $product->delete();

            return response()->json([
                'ok' => true,
                'message' => 'Produk dihapus.',
                'state' => $this->db->buildLiveState($this->resolveCurrentUser($request)),
            ]);
        });
    }

    public function updateStock(Request $request, Product $product): JsonResponse
    {
        $this->db->ensureInitialized();

        return DB::transaction(function () use ($request, $product): JsonResponse {
            $condition = trim($request->string('condition', 'Baik · Lulus Inspeksi Lengkap')->toString());
            $stocks = $request->input('stocks', []);

            $specArr = is_array($product->specifications) ? $product->specifications : [];
            $specArr['condition'] = $condition;
            $product->specifications = $specArr;
            $product->save();

            $variants = $product->variants()->get()->values();
            $summaryParts = [];
            foreach ($variants as $idx => $variant) {
                $before = (int) $variant->stock_quantity;
                $after = isset($stocks[$idx]) ? max(0, (int) $stocks[$idx]) : $before;
                $variant->stock_quantity = $after;
                $variant->save();
                $summaryParts[] = "{$variant->name} ({$after})";

                if ($idx === 0 || $before !== $after) {
                    StockMovement::query()->create([
                        'product_variant_id' => $variant->id,
                        'type' => StockMovementType::Adjustment,
                        'quantity_before' => $before,
                        'quantity_after' => $after,
                        'status_after' => 'UPDATE STOK // '.strtoupper((string) $product->brand),
                        'reason' => "{$product->name} Size {$variant->name}: {$before} → {$after} unit · Kondisi: {$condition}.",
                    ]);
                }
            }

            return response()->json([
                'ok' => true,
                'message' => 'Stok & kondisi diperbarui.',
                'state' => $this->db->buildLiveState($this->resolveCurrentUser($request)),
            ]);
        });
    }

    public function updateGuide(Request $request, Product $product): JsonResponse
    {
        $this->db->ensureInitialized();

        $specArr = is_array($product->specifications) ? $product->specifications : [];
        $specArr['guideTitle'] = trim($request->string('guide_title', (string) ($specArr['guideTitle'] ?? ''))->toString());
        $specArr['guideWarning'] = trim($request->string('guide_warning', (string) ($specArr['guideWarning'] ?? ''))->toString());
        $steps = $request->input('guide_steps');
        if (is_array($steps) && ! empty($steps)) {
            $specArr['guideSteps'] = array_values($steps);
        }
        $product->specifications = $specArr;
        $product->save();

        return response()->json([
            'ok' => true,
            'message' => 'Panduan berhasil diperbarui.',
            'state' => $this->db->buildLiveState($this->resolveCurrentUser($request)),
        ]);
    }

    public function storeCategory(Request $request): JsonResponse
    {
        $this->db->ensureInitialized();

        $name = trim($request->string('name', 'Kategori Baru')->toString()) ?: 'Kategori Baru';
        $code = trim($request->string('code', 'GR-CAT//NEW')->toString()) ?: 'GR-CAT//NEW';
        $tag = trim($request->string('tag', 'EXPEDITION')->toString()) ?: 'EXPEDITION';
        $desc = trim($request->string('desc', 'Perlengkapan ekspedisi outdoor terkurasi.')->toString());

        $slug = Str::slug($name).'-'.strtolower(Str::random(3));
        $cat = Category::query()->create([
            'name' => $name,
            'slug' => $slug,
            'description' => $desc,
            'icon' => 'mountain',
            'image_path' => '/images/products/tenda/1-tenda-1.jpg',
            'is_active' => true,
            'sort_order' => Category::query()->count() + 1,
        ]);

        $catMeta = json_decode((string) Setting::get('webfiks_category_meta', '{}'), true) ?: [];
        $catMeta[(string) $cat->id] = [
            'catKey' => $name,
            'code' => $code,
            'elev' => 'ALL-TERRAIN',
            'tag' => $tag,
        ];
        Setting::put('webfiks_category_meta', json_encode($catMeta, JSON_UNESCAPED_UNICODE), 'webfiks');

        return response()->json([
            'ok' => true,
            'message' => 'Kategori ditambahkan.',
            'state' => $this->db->buildLiveState($this->resolveCurrentUser($request)),
        ]);
    }

    public function updateCategory(Request $request, Category $category): JsonResponse
    {
        $this->db->ensureInitialized();

        $name = trim($request->string('name', $category->name)->toString()) ?: $category->name;
        $code = trim($request->string('code', 'GR-CAT//01')->toString());
        $tag = trim($request->string('tag', 'OUTDOOR GEAR')->toString());
        $desc = trim($request->string('desc', (string) $category->description)->toString());

        $category->update([
            'name' => $name,
            'description' => $desc,
        ]);

        $catMeta = json_decode((string) Setting::get('webfiks_category_meta', '{}'), true) ?: [];
        $existing = $catMeta[(string) $category->id] ?? [];
        $catMeta[(string) $category->id] = [
            'catKey' => $existing['catKey'] ?? $name,
            'code' => $code,
            'elev' => $existing['elev'] ?? 'ALL-TERRAIN',
            'tag' => $tag,
        ];
        Setting::put('webfiks_category_meta', json_encode($catMeta, JSON_UNESCAPED_UNICODE), 'webfiks');

        return response()->json([
            'ok' => true,
            'message' => 'Kategori diperbarui.',
            'state' => $this->db->buildLiveState($this->resolveCurrentUser($request)),
        ]);
    }

    public function destroyCategory(Request $request, Category $category): JsonResponse
    {
        $this->db->ensureInitialized();

        $catMeta = json_decode((string) Setting::get('webfiks_category_meta', '{}'), true) ?: [];
        unset($catMeta[(string) $category->id]);
        Setting::put('webfiks_category_meta', json_encode($catMeta, JSON_UNESCAPED_UNICODE), 'webfiks');

        $category->delete();

        return response()->json([
            'ok' => true,
            'message' => 'Kategori dihapus.',
            'state' => $this->db->buildLiveState($this->resolveCurrentUser($request)),
        ]);
    }

    public function storePayment(Request $request): JsonResponse
    {
        $this->db->ensureInitialized();

        $order = RentalOrder::query()->findOrFail($request->integer('order_id'));
        $type = trim($request->string('type', 'Jaminan Awal (50%)')->toString());
        $method = trim($request->string('method', 'QRIS')->toString());
        $amount = max(1000, $request->integer('amount', (int) round((float) $order->deposit_total)));

        Payment::query()->create([
            'rental_order_id' => $order->id,
            'method' => $this->db->protoMethodToEnum($method),
            'amount' => $amount,
            'rental_amount' => $amount,
            'deposit_amount' => str_contains($type, 'Jaminan') ? $amount : 0,
            'status' => PaymentStatus::Verified,
            'reference' => 'PAY-'.strtoupper(Str::random(6)),
            'customer_note' => json_encode([
                'typeLabel' => $type,
                'methodLabel' => $method,
                'statusLabel' => 'Lunas',
            ], JSON_UNESCAPED_UNICODE),
            'verified_at' => now(),
            'settled_at' => now(),
        ]);

        $meta = json_decode((string) $order->notes, true) ?: [];
        $meta['payStatus'] = $type.' Lunas';
        $meta['paidAmount'] = ((int) ($meta['paidAmount'] ?? 0)) + $amount;
        if (($meta['protoStatus'] ?? 'Diajukan') === 'Diajukan') {
            $meta['protoStatus'] = 'Dikonfirmasi';
            $order->order_status = RentalOrderStatus::Confirmed;
        }
        $order->notes = json_encode($meta, JSON_UNESCAPED_UNICODE);
        $order->save();

        return response()->json([
            'ok' => true,
            'message' => 'Pembayaran berhasil dicatat.',
            'state' => $this->db->buildLiveState($this->resolveCurrentUser($request)),
        ]);
    }

    public function storeRecommendation(Request $request): JsonResponse
    {
        $this->db->ensureInitialized();

        $rules = json_decode((string) Setting::get('webfiks_rekom_rules', '[]'), true) ?: [];
        array_unshift($rules, [
            'id' => (int) round(microtime(true) * 1000),
            'title' => trim($request->string('title', 'GUNUNG BARU · 2H1M')->toString()),
            'gear' => trim($request->string('gear', '1x Eiger Stormhaven (4P)')->toString()),
        ]);
        Setting::put('webfiks_rekom_rules', json_encode($rules, JSON_UNESCAPED_UNICODE), 'webfiks');

        return response()->json([
            'ok' => true,
            'message' => 'Aturan rekomendasi ditambahkan.',
            'state' => $this->db->buildLiveState($this->resolveCurrentUser($request)),
        ]);
    }

    public function destroyRecommendation(Request $request, int $ruleId): JsonResponse
    {
        $this->db->ensureInitialized();

        $rules = json_decode((string) Setting::get('webfiks_rekom_rules', '[]'), true) ?: [];
        $rules = array_values(array_filter($rules, fn (array $r) => (int) ($r['id'] ?? 0) !== $ruleId));
        Setting::put('webfiks_rekom_rules', json_encode($rules, JSON_UNESCAPED_UNICODE), 'webfiks');

        return response()->json([
            'ok' => true,
            'message' => 'Aturan rekomendasi dihapus.',
            'state' => $this->db->buildLiveState($this->resolveCurrentUser($request)),
        ]);
    }

    public function storeUser(Request $request): JsonResponse
    {
        $this->db->ensureInitialized();
        if (Role::query()->count() === 0) {
            app(RolePermissionSeeder::class)->run();
        }

        $name = trim($request->string('name', 'Staf Baru')->toString()) ?: 'Staf Baru';
        $email = strtolower(trim($request->string('email', '')->toString()));
        if ($email === '') {
            $email = Str::slug($name, '.').'.'.strtolower(Str::random(3)).'@gearora.id';
        }
        if (User::query()->where('email', $email)->exists()) {
            return response()->json(['ok' => false, 'message' => 'Email sudah terdaftar.'], 422);
        }

        $protoRole = $request->string('role', 'pelanggan')->toString();
        $roleEnum = $this->db->protoRoleToEnum($protoRole);

        $user = User::query()->create([
            'name' => $name,
            'email' => $email,
            'phone' => '0812-0000-9999',
            'address' => 'Basecamp GEARORA Purwokerto',
            'password' => 'password123',
            'is_active' => true,
        ]);
        $user->roles()->sync([Role::query()->where('name', $roleEnum->value)->value('id')]);

        return response()->json([
            'ok' => true,
            'message' => 'Pengguna baru ditambahkan.',
            'state' => $this->db->buildLiveState($this->resolveCurrentUser($request)),
        ]);
    }

    public function updateUser(Request $request, User $user): JsonResponse
    {
        $this->db->ensureInitialized();

        if ($request->has('role')) {
            $roleEnum = $this->db->protoRoleToEnum($request->string('role')->toString());
            $roleId = Role::query()->where('name', $roleEnum->value)->value('id');
            if ($roleId) {
                $user->roles()->sync([$roleId]);
            }
        }
        if ($request->has('active')) {
            $user->is_active = $request->boolean('active');
            $user->save();
        }

        return response()->json([
            'ok' => true,
            'message' => 'Data pengguna diperbarui.',
            'state' => $this->db->buildLiveState($this->resolveCurrentUser($request)),
        ]);
    }

    public function destroyUser(Request $request, User $user): JsonResponse
    {
        $this->db->ensureInitialized();

        return DB::transaction(function () use ($request, $user): JsonResponse {
            $user->rentalOrders()->delete();
            $user->delete();

            return response()->json([
                'ok' => true,
                'message' => 'Pengguna dihapus.',
                'state' => $this->db->buildLiveState($this->resolveCurrentUser($request)),
            ]);
        });
    }

    public function register(Request $request): JsonResponse
    {
        $this->db->ensureInitialized();
        if (Role::query()->count() === 0) {
            app(RolePermissionSeeder::class)->run();
        }

        $name = trim($request->string('name')->toString());
        $email = strtolower(trim($request->string('email')->toString()));
        $phone = trim($request->string('phone', '0812-3456-7890')->toString());
        $address = trim($request->string('address', 'Purwokerto, Banyumas')->toString());
        $password = $request->string('password', 'password123')->toString();

        if ($name === '' || $email === '') {
            return response()->json(['ok' => false, 'message' => 'Nama lengkap dan email wajib diisi.'], 422);
        }
        if (User::query()->where('email', $email)->exists()) {
            return response()->json(['ok' => false, 'message' => 'Email sudah terdaftar.'], 422);
        }

        $user = User::query()->create([
            'name' => $name,
            'email' => $email,
            'phone' => $phone,
            'address' => $address,
            'password' => $password,
            'is_active' => true,
        ]);
        $user->assignRole(RoleName::Customer);

        $request->session()->put('webfiks_user_id', $user->id);
        $request->session()->put('gearora_proto_role', 'customer');

        return response()->json([
            'ok' => true,
            'role' => 'customer',
            'message' => 'Pendaftaran berhasil.',
            'state' => $this->db->buildLiveState($user),
        ]);
    }

    public function login(Request $request): JsonResponse
    {
        $this->db->ensureInitialized();

        $identifier = strtolower(trim($request->string('email')->toString()));
        $password = $request->string('password')->toString();
        $mode = $request->string('mode', 'password')->toString();

        if ($identifier === 'admin') {
            $user = User::query()->where('email', 'kiandra@gearora.id')->first();
        } else {
            $user = User::query()->where('email', $identifier)->first()
                ?? User::query()->whereRaw('LOWER(name) = ?', [$identifier])->first();
        }

        if (! $user) {
            return response()->json(['ok' => false, 'message' => 'Akun belum terdaftar. Periksa email atau daftar terlebih dahulu.'], 422);
        }

        if (! $user->is_active) {
            return response()->json(['ok' => false, 'message' => 'Akun ini sedang dinonaktifkan.'], 422);
        }

        if ($mode === 'password' && ! Hash::check($password, $user->password)) {
            return response()->json(['ok' => false, 'message' => 'Email atau kata sandi salah.'], 422);
        }

        $protoRole = $this->db->userToProtoRole($user);
        $uiRole = match ($protoRole) {
            'admin' => 'admin',
            'petugas_gudang' => 'gudang',
            'pemilik_usaha' => 'owner',
            default => 'customer',
        };

        $user->forceFill(['last_login_at' => now()])->save();
        $request->session()->put('webfiks_user_id', $user->id);
        $request->session()->put('gearora_proto_role', $uiRole);

        return response()->json([
            'ok' => true,
            'role' => $uiRole,
            'state' => $this->db->buildLiveState($user),
        ]);
    }

    public function logout(Request $request): JsonResponse
    {
        $request->session()->forget(['webfiks_user_id', 'gearora_proto_role']);

        return response()->json(['ok' => true]);
    }

    public function updateProfile(Request $request): JsonResponse
    {
        $this->db->ensureInitialized();

        $user = $this->resolveCurrentCustomer($request);
        $name = trim($request->string('name', $user->name)->toString()) ?: $user->name;
        $email = strtolower(trim($request->string('email', $user->email)->toString())) ?: $user->email;
        $phone = trim($request->string('phone', (string) $user->phone)->toString());
        $address = trim($request->string('address', (string) $user->address)->toString());
        $newPass = trim($request->string('new_password')->toString());

        $emailConflict = User::query()->where('email', $email)->where('id', '!=', $user->id)->exists();
        if ($emailConflict) {
            return response()->json(['ok' => false, 'message' => 'Email sudah digunakan akun lain.'], 422);
        }

        $user->name = $name;
        $user->email = $email;
        $user->phone = $phone;
        $user->address = $address;
        if ($newPass !== '' && strlen($newPass) >= 6) {
            $user->password = $newPass;
        }
        $user->save();

        return response()->json([
            'ok' => true,
            'message' => 'Profil berhasil diperbarui.',
            'state' => $this->db->buildLiveState($user),
        ]);
    }

    /**
     * @param  array<string, mixed>  $meta
     */
    private function restoreOrderStockIfNeeded(RentalOrder $order, array &$meta, string $tag, string $reasonNote): void
    {
        if (! empty($meta['stockRestored'])) {
            return;
        }

        $order->loadMissing('items.product');
        foreach ($order->items as $item) {
            $variant = $item->product_variant_id
                ? ProductVariant::query()->lockForUpdate()->find($item->product_variant_id)
                : ($item->product_id ? ProductVariant::query()->where('product_id', $item->product_id)->lockForUpdate()->first() : null);

            if ($variant) {
                $before = (int) $variant->stock_quantity;
                $variant->stock_quantity = $before + (int) $item->quantity;
                $variant->save();

                if ($item->product) {
                    $spec = is_array($item->product->specifications) ? $item->product->specifications : [];
                    $spec['rentedStock'] = max(0, ((int) ($spec['rentedStock'] ?? 0)) - (int) $item->quantity);
                    $item->product->specifications = $spec;
                    $item->product->save();
                }

                StockMovement::query()->create([
                    'product_variant_id' => $variant->id,
                    'type' => StockMovementType::RentalReturn,
                    'quantity_before' => $before,
                    'quantity_after' => $variant->stock_quantity,
                    'status_after' => $tag,
                    'reason' => "+{$item->quantity}x {$item->product_name_snapshot} (Size {$variant->name}) dari #{$order->order_code}: {$reasonNote}. Stok: {$before} → {$variant->stock_quantity}.",
                ]);
            }
        }

        $meta['stockRestored'] = true;
    }

    private function resolveCurrentUser(Request $request): ?User
    {
        if ($request->user()) {
            return $request->user();
        }

        $sessionUserId = $request->session()->get('webfiks_user_id');
        if ($sessionUserId) {
            return User::query()->find($sessionUserId);
        }

        return User::query()->where('email', '541251139@student.smktelkom-pwt.sch.id')->first();
    }

    private function resolveCurrentCustomer(Request $request): User
    {
        $user = $this->resolveCurrentUser($request);
        if ($user) {
            return $user;
        }

        return User::query()->where('email', '541251139@student.smktelkom-pwt.sch.id')->first()
            ?? User::query()->firstOrCreate(
                ['email' => '541251139@student.smktelkom-pwt.sch.id'],
                [
                    'name' => 'Heikmatiar Rabbaniy',
                    'phone' => '0812-3456-7890',
                    'address' => 'Jl. DI Panjaitan, Purwokerto Selatan',
                    'password' => 'password123',
                    'is_active' => true,
                ],
            );
    }

    private function findCategoryByKeyOrName(string $categoryKey): ?Category
    {
        $catMeta = json_decode((string) Setting::get('webfiks_category_meta', '{}'), true) ?: [];
        foreach ($catMeta as $catId => $meta) {
            if (strcasecmp((string) ($meta['catKey'] ?? ''), $categoryKey) === 0) {
                $found = Category::query()->find((int) $catId);
                if ($found) {
                    return $found;
                }
            }
        }

        return Category::query()
            ->where('name', 'like', '%'.$categoryKey.'%')
            ->orWhere('slug', Str::slug($categoryKey))
            ->first() ?? Category::query()->first();
    }

    private function defaultImageForCategory(string $categoryKey): string
    {
        return match ($categoryKey) {
            'Carrier' => '/images/products/backpack-carrier/1-backpack-carrier-1.jpg',
            'Sleeping Bag' => '/images/products/sleeping-bag/1-sleeping-bag-1.jpg',
            'Jaket' => '/images/products/jacket/1-jacket-1.jpg',
            'Sepatu' => '/images/products/hiking-shoes/1-hiking-shoes-1.jpg',
            'Masak & Lampu' => '/images/products/stove-portable/1-stove-portable-1.jpg',
            'Trekking & Aksesori' => '/images/products/tracking-pole/1-tracking-pole-1.jpg',
            default => '/images/products/tenda/1-tenda-1.jpg',
        };
    }
}
