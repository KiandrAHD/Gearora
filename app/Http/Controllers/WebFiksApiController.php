<?php

namespace App\Http\Controllers;

use App\Services\WebFiksDatabaseService;
use Carbon\Carbon;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;

/**
 * Seluruh endpoint CRUD, autentikasi, pemesanan, dan pengembalian
 * terhubung langsung ke 12 tabel ERD GEARORA.
 */
class WebFiksApiController extends Controller
{
    public function __construct(private readonly WebFiksDatabaseService $db) {}

    public function state(Request $request): JsonResponse
    {
        $this->db->ensureInitialized();
        $user = $this->db->resolveUserFromSession($request, true);

        return response()->json([
            'ok' => true,
            'csrfToken' => csrf_token(),
            'state' => $this->db->buildLiveState($user),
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
        $methodLabel = $this->db->clip($request->string('payment_method', 'Transfer BCA')->toString(), 30);

        $customer = $this->resolveCurrentCustomer($request);
        $idPelanggan = $this->db->ensurePelangganRowForUser((int) $customer->id_user);

        return DB::transaction(function () use ($request, $txType, $productId, $sizeLabel, $qty, $startDate, $endDate, $methodLabel, $customer, $idPelanggan): JsonResponse {
            $product = DB::table('produk')->where('id_produk', $productId)->lockForUpdate()->first();
            if (! $product) {
                return response()->json(['ok' => false, 'message' => 'Produk tidak ditemukan.'], 404);
            }

            $spec = json_decode((string) $product->spesifikasi, true) ?: [];
            $sizeOptions = $this->db->parseSizeOptions($product->opsi_ukuran, $spec['sizeOptions'] ?? null);
            if (empty($sizeOptions)) {
                return response()->json(['ok' => false, 'message' => 'Ukuran produk tidak tersedia.'], 422);
            }

            $targetIdx = null;
            foreach ($sizeOptions as $idx => $so) {
                if (strcasecmp($so['label'], $sizeLabel) === 0) {
                    $targetIdx = $idx;
                    break;
                }
            }
            $targetIdx ??= 0;

            $selectedLabel = $sizeOptions[$targetIdx]['label'];
            $qtyBefore = (int) $sizeOptions[$targetIdx]['stock'];

            if ($qtyBefore < $qty) {
                return response()->json([
                    'ok' => false,
                    'message' => "Stok ukuran {$selectedLabel} sisa {$qtyBefore} unit.",
                ], 422);
            }

            $sizeOptions[$targetIdx]['stock'] = $qtyBefore - $qty;
            $newTotalStock = array_sum(array_column($sizeOptions, 'stock'));
            $spec['sizeOptions'] = $sizeOptions;

            if ($txType === 'beli') {
                $unitPrice = (int) round((float) ($product->harga_jual ?: ($product->harga_sewa * 15)));
                $totalSale = $unitPrice * $qty;
                $nextNum = ((int) DB::table('pemesanan')->max('id_pemesanan')) + 20;
                $code = $this->uniqueOrderCode('SL-2026-', $nextNum);
                $itemSummary = "{$qty}x {$product->nama_produk} (Size {$selectedLabel})";

                DB::table('produk')->where('id_produk', $product->id_produk)->update([
                    'opsi_ukuran' => $this->db->formatSizeOptions($sizeOptions),
                    'stok' => $newTotalStock,
                    'spesifikasi' => json_encode($spec, JSON_UNESCAPED_UNICODE),
                ]);

                $idPemesanan = (int) DB::table('pemesanan')->insertGetId([
                    'id_pelanggan' => $idPelanggan,
                    'kode_pemesanan' => $code,
                    'tanggal_pemesanan' => now()->format('Y-m-d H:i:s'),
                    'jenis_pemesanan' => 'Beli',
                    'tanggal_mulai_sewa' => null,
                    'tanggal_akhir_sewa' => null,
                    'uang_jaminan' => 0,
                    'total_harga' => $totalSale,
                    'status_pemesanan' => 'Selesai',
                ]);

                DB::table('detail_pemesanan')->insert([
                    'id_pemesanan' => $idPemesanan,
                    'id_produk' => $product->id_produk,
                    'ukuran_dipilih' => $this->db->clip($selectedLabel, 30),
                    'jumlah' => $qty,
                    'harga_satuan' => $unitPrice,
                    'subtotal' => $totalSale,
                ]);

                DB::table('pembayaran')->insert([
                    'id_pemesanan' => $idPemesanan,
                    'id_user' => (int) $customer->id_user,
                    'tanggal_pembayaran' => now()->format('Y-m-d H:i:s'),
                    'jenis_pembayaran' => 'Pembelian Lunas',
                    'metode_pembayaran' => $methodLabel,
                    'jumlah_bayar' => $totalSale,
                    'status_pembayaran' => 'Lunas',
                ]);

                DB::table('stok_barang')->insert([
                    'id_produk' => $product->id_produk,
                    'id_user' => (int) $customer->id_user,
                    'ukuran_terkait' => $this->db->clip($selectedLabel, 30),
                    'jenis_perubahan' => 'TERJUAL',
                    'jumlah_perubahan' => -$qty,
                    'tanggal_perubahan' => now()->format('Y-m-d H:i:s'),
                    'keterangan' => $this->db->clip("{$itemSummary} dibeli oleh {$customer->nama_lengkap} (#{$code}). Stok: {$qtyBefore} → {$sizeOptions[$targetIdx]['stock']}.", 255),
                ]);

                return response()->json([
                    'ok' => true,
                    'txType' => 'beli',
                    'orderNo' => '#'.$code,
                    'message' => "Pembelian #{$code} berhasil.",
                    'state' => $this->db->buildLiveState($this->db->resolveUserFromSession($request, true)),
                ]);
            }

            // Penyewaan Jaminan 50%
            $d1 = Carbon::parse($startDate)->startOfDay();
            $d2 = Carbon::parse($endDate)->startOfDay();
            if ($d2->lessThan($d1)) {
                $d2 = $d1->copy()->addDays(1);
            }
            $days = max(1, (int) $d1->diffInDays($d2));
            $dailyRate = (int) round((float) $product->harga_sewa);
            $totalRent = $dailyRate * $qty * $days;
            $upfront50 = (int) round($totalRent * 0.5);

            $nextSeq = ((int) DB::table('pemesanan')->max('id_pemesanan')) + 41;
            $code = $this->uniqueOrderCode('GR-2026-', $nextSeq);
            $itemSummary = "{$qty}x {$product->nama_produk} (Size {$selectedLabel})";

            $spec['rentedStock'] = ((int) ($spec['rentedStock'] ?? 0)) + $qty;

            DB::table('produk')->where('id_produk', $product->id_produk)->update([
                'opsi_ukuran' => $this->db->formatSizeOptions($sizeOptions),
                'stok' => $newTotalStock,
                'spesifikasi' => json_encode($spec, JSON_UNESCAPED_UNICODE),
            ]);

            $idPemesanan = (int) DB::table('pemesanan')->insertGetId([
                'id_pelanggan' => $idPelanggan,
                'kode_pemesanan' => $code,
                'tanggal_pemesanan' => now()->format('Y-m-d H:i:s'),
                'jenis_pemesanan' => 'Sewa',
                'tanggal_mulai_sewa' => $d1->toDateString(),
                'tanggal_akhir_sewa' => $d2->toDateString(),
                'uang_jaminan' => $upfront50,
                'total_harga' => $totalRent,
                'status_pemesanan' => 'Diajukan',
            ]);

            DB::table('detail_pemesanan')->insert([
                'id_pemesanan' => $idPemesanan,
                'id_produk' => $product->id_produk,
                'ukuran_dipilih' => $this->db->clip($selectedLabel, 30),
                'jumlah' => $qty,
                'harga_satuan' => $dailyRate,
                'subtotal' => $totalRent,
            ]);

            DB::table('pembayaran')->insert([
                'id_pemesanan' => $idPemesanan,
                'id_user' => (int) $customer->id_user,
                'tanggal_pembayaran' => now()->format('Y-m-d H:i:s'),
                'jenis_pembayaran' => 'Jaminan Awal (50%)',
                'metode_pembayaran' => $methodLabel,
                'jumlah_bayar' => $upfront50,
                'status_pembayaran' => 'Lunas',
            ]);

            DB::table('stok_barang')->insert([
                'id_produk' => $product->id_produk,
                'id_user' => (int) $customer->id_user,
                'ukuran_terkait' => $this->db->clip($selectedLabel, 30),
                'jenis_perubahan' => 'DISEWA',
                'jumlah_perubahan' => -$qty,
                'tanggal_perubahan' => now()->format('Y-m-d H:i:s'),
                'keterangan' => $this->db->clip("{$itemSummary} disewa oleh {$customer->nama_lengkap} (#{$code}). Stok: {$qtyBefore} → {$sizeOptions[$targetIdx]['stock']}.", 255),
            ]);

            return response()->json([
                'ok' => true,
                'txType' => 'sewa',
                'orderId' => $idPemesanan,
                'orderNo' => '#'.$code,
                'message' => "Pesanan #{$code} berhasil dibuat.",
                'state' => $this->db->buildLiveState($this->db->resolveUserFromSession($request, true)),
            ]);
        });
    }

    public function cancelOrder(Request $request, int $orderId): JsonResponse
    {
        $this->db->ensureInitialized();

        return DB::transaction(function () use ($request, $orderId): JsonResponse {
            $order = DB::table('pemesanan')->where('id_pemesanan', $orderId)->lockForUpdate()->first();
            if (! $order) {
                return response()->json(['ok' => false, 'message' => 'Pesanan tidak ditemukan.'], 404);
            }

            $actor = $this->db->resolveUserFromSession($request, true);
            $this->restoreOrderStockIfNeeded(
                $order,
                $actor ? (int) $actor->id_user : null,
                'KEMBALI',
                'dibatalkan oleh pelanggan',
                0,
                'Baik',
                0,
                0,
            );

            DB::table('pemesanan')->where('id_pemesanan', $orderId)->update([
                'status_pemesanan' => 'Dibatalkan',
            ]);

            return response()->json([
                'ok' => true,
                'message' => 'Pesanan berhasil dibatalkan.',
                'state' => $this->db->buildLiveState($actor),
            ]);
        });
    }

    public function updateOrderStatus(Request $request, int $orderId): JsonResponse
    {
        $this->db->ensureInitialized();

        $target = trim($request->string('status', '')->toString());
        $flow = ['Diajukan', 'Dikonfirmasi', 'Disiapkan', 'Disewa', 'Dikembalikan', 'Selesai'];

        return DB::transaction(function () use ($request, $orderId, $target, $flow): JsonResponse {
            $order = DB::table('pemesanan')
                ->join('pelanggan', 'pemesanan.id_pelanggan', '=', 'pelanggan.id_pelanggan')
                ->join('users', 'pelanggan.id_user', '=', 'users.id_user')
                ->select(['pemesanan.*', 'users.nama_lengkap as customer_name'])
                ->where('pemesanan.id_pemesanan', $orderId)
                ->lockForUpdate()
                ->first();

            if (! $order) {
                return response()->json(['ok' => false, 'message' => 'Pesanan tidak ditemukan.'], 404);
            }

            $actor = $this->db->resolveUserFromSession($request, true);
            $actorId = $actor ? (int) $actor->id_user : null;

            if ($target === '') {
                $idx = array_search($order->status_pemesanan, $flow, true);
                $target = ($idx !== false && $idx < count($flow) - 1) ? $flow[$idx + 1] : $order->status_pemesanan;
            }

            if (in_array($target, ['Dikembalikan', 'Selesai', 'Ditolak', 'Dibatalkan'], true)) {
                $this->restoreOrderStockIfNeeded(
                    $order,
                    $actorId,
                    'KEMBALI',
                    "status diubah ke {$target}",
                    0,
                    'Baik',
                    0,
                    0,
                );
            } else {
                $firstDet = DB::table('detail_pemesanan')->where('id_pemesanan', $orderId)->first();
                if ($firstDet) {
                    DB::table('stok_barang')->insert([
                        'id_produk' => $firstDet->id_produk,
                        'id_user' => $actorId,
                        'ukuran_terkait' => $firstDet->ukuran_dipilih,
                        'jenis_perubahan' => 'STATUS',
                        'jumlah_perubahan' => 0,
                        'tanggal_perubahan' => now()->format('Y-m-d H:i:s'),
                        'keterangan' => $this->db->clip("Pesanan #{$order->kode_pemesanan} ({$order->customer_name}) diubah menjadi {$target}.", 255),
                    ]);
                }
            }

            if ($target === 'Selesai') {
                $paid = (int) round((float) DB::table('pembayaran')->where('id_pemesanan', $orderId)->sum('jumlah_bayar'));
                $remaining = max(0, (int) round((float) $order->total_harga) - $paid);
                if ($remaining > 0) {
                    DB::table('pembayaran')->insert([
                        'id_pemesanan' => $orderId,
                        'id_user' => $actorId,
                        'tanggal_pembayaran' => now()->format('Y-m-d H:i:s'),
                        'jenis_pembayaran' => 'Pelunasan Sisa (50%)',
                        'metode_pembayaran' => 'Tunai di Basecamp',
                        'jumlah_bayar' => $remaining,
                        'status_pembayaran' => 'Lunas',
                    ]);
                }
            }

            DB::table('pemesanan')->where('id_pemesanan', $orderId)->update([
                'status_pemesanan' => $this->db->clip($target, 20),
            ]);

            return response()->json([
                'ok' => true,
                'message' => "Status pesanan diubah ke {$target}.",
                'state' => $this->db->buildLiveState($actor),
            ]);
        });
    }

    public function completeReturn(Request $request, int $orderId): JsonResponse
    {
        $this->db->ensureInitialized();

        $stage = $request->string('stage', 'admin')->toString();
        $lateDays = max(0, $request->integer('late_days', 0));
        $condType = $request->string('cond_type', 'Baik')->toString();
        $condFee = max(0, $request->integer('cond_fee', 0));
        $noteText = $request->string('note', '')->toString();

        return DB::transaction(function () use ($request, $orderId, $stage, $lateDays, $condType, $condFee, $noteText): JsonResponse {
            $order = DB::table('pemesanan')->where('id_pemesanan', $orderId)->lockForUpdate()->first();
            if (! $order) {
                return response()->json(['ok' => false, 'message' => 'Pesanan tidak ditemukan.'], 404);
            }

            $actor = $this->db->resolveUserFromSession($request, true);
            $actorId = $actor ? (int) $actor->id_user : null;

            $firstDet = DB::table('detail_pemesanan')->where('id_pemesanan', $orderId)->first();
            $dailyRate = (int) round((float) ($firstDet?->harga_satuan ?? 50000));
            $lateFee = $lateDays * $dailyRate;
            $totalPenalty = $lateFee + $condFee;

            $tag = $stage === 'gudang' ? 'SERVIS' : 'KEMBALI';
            $reasonSuffix = $stage === 'gudang'
                ? "Inspeksi Gudang ({$condType}). {$noteText}"
                : "Pengembalian selesai kondisi {$condType}.";

            $this->restoreOrderStockIfNeeded(
                $order,
                $actorId,
                $tag === 'SERVIS' && str_contains(strtolower($condType), 'baik') ? 'KEMBALI' : $tag,
                $reasonSuffix,
                $lateDays,
                $condType,
                $condFee,
                $totalPenalty,
            );

            if ($stage === 'gudang') {
                DB::table('pemesanan')->where('id_pemesanan', $orderId)->update([
                    'status_pemesanan' => 'Dikembalikan',
                ]);
            } else {
                // Pastikan pengembalian tercatat/diperbarui dengan denda & hari terlambat terbaru
                if ($firstDet) {
                    DB::table('pengembalian')->where('id_detail', $firstDet->id_detail)->update([
                        'hari_terlambat' => $lateDays,
                        'kondisi_barang' => $this->db->clip($condType, 40),
                        'biaya_kondisi' => $condFee,
                        'denda' => $totalPenalty,
                        'keterangan' => $this->db->clip($reasonSuffix, 255),
                    ]);
                }

                $paid = (int) round((float) DB::table('pembayaran')->where('id_pemesanan', $orderId)->sum('jumlah_bayar'));
                $remaining = max(0, (int) round((float) $order->total_harga) - $paid);
                if ($remaining > 0) {
                    DB::table('pembayaran')->insert([
                        'id_pemesanan' => $orderId,
                        'id_user' => $actorId,
                        'tanggal_pembayaran' => now()->format('Y-m-d H:i:s'),
                        'jenis_pembayaran' => 'Pelunasan Sisa (50%)',
                        'metode_pembayaran' => 'Tunai di Basecamp',
                        'jumlah_bayar' => $remaining,
                        'status_pembayaran' => 'Lunas',
                    ]);
                }

                if ($totalPenalty > 0) {
                    DB::table('pembayaran')->insert([
                        'id_pemesanan' => $orderId,
                        'id_user' => $actorId,
                        'tanggal_pembayaran' => now()->format('Y-m-d H:i:s'),
                        'jenis_pembayaran' => $this->db->clip("Denda ({$lateDays} Hr + {$condType})", 30),
                        'metode_pembayaran' => 'Tunai di Basecamp',
                        'jumlah_bayar' => $totalPenalty,
                        'status_pembayaran' => 'Lunas',
                    ]);
                }

                DB::table('pemesanan')->where('id_pemesanan', $orderId)->update([
                    'status_pemesanan' => 'Selesai',
                ]);
            }

            return response()->json([
                'ok' => true,
                'message' => 'Pengembalian berhasil dicatat.',
                'state' => $this->db->buildLiveState($actor),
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

            $normalizedSizes = [];
            foreach (array_values($sizeOptions) as $so) {
                $normalizedSizes[] = [
                    'label' => trim((string) ($so['label'] ?? 'All-Size')) ?: 'All-Size',
                    'stock' => max(0, (int) ($so['stock'] ?? 0)),
                ];
            }
            $totalStock = array_sum(array_column($normalizedSizes, 'stock'));
            $category = $this->findCategoryByKeyOrName($categoryKey);
            $defaultImg = $this->defaultImageForCategory($categoryKey);
            $nextSerialNum = DB::table('produk')->count() + 1;
            $actor = $this->db->resolveUserFromSession($request, true);

            $specMeta = [
                'categoryKey' => $categoryKey,
                'elevGrade' => '3.000M · EXPEDITION GRADE',
                'specs' => $specs,
                'hasSize' => true,
                'sizeLabel' => 'Pilih Opsi Size',
                'defaultSize' => (string) ($normalizedSizes[0]['label'] ?? 'All-Size'),
                'rentedStock' => 0,
                'gallery' => [$defaultImg],
                'sizeOptions' => $normalizedSizes,
            ];

            $idProduk = (int) DB::table('produk')->insertGetId([
                'id_kategori' => $category?->id_kategori,
                'kode_seri' => 'GR-EQ//NEW-'.str_pad((string) $nextSerialNum, 2, '0', STR_PAD_LEFT),
                'nama_produk' => $this->db->clip($name, 100),
                'merek' => $this->db->clip($brand, 50),
                'deskripsi' => $specs,
                'spesifikasi' => json_encode($specMeta, JSON_UNESCAPED_UNICODE),
                'opsi_ukuran' => $this->db->formatSizeOptions($normalizedSizes),
                'harga_sewa' => $rentPrice,
                'harga_jual' => $buyPrice,
                'stok' => $totalStock,
                'kondisi' => 'Baik · Lulus Inspeksi Basecamp',
                'foto_produk' => $defaultImg,
                'dapat_disewa' => true,
                'dapat_dijual' => true,
            ]);

            $defaultSteps = [
                ['step' => '01 · Pemeriksaan Awal', 'desc' => 'Pastikan seluruh komponen lengkap sebelum digunakan di lapangan.'],
                ['step' => '02 · Pemasangan', 'desc' => 'Ikuti prosedur standar pemasangan sesuai spesifikasi produk.'],
            ];

            DB::table('panduan_penggunaan')->insert([
                'id_user' => $actor ? (int) $actor->id_user : null,
                'id_kategori' => $category?->id_kategori,
                'id_produk' => $idProduk,
                'judul' => $this->db->clip('Panduan Penggunaan & Perawatan '.$name, 150),
                'estimasi_waktu' => '± 5 Menit Persiapan',
                'langkah_pemasangan' => json_encode($defaultSteps, JSON_UNESCAPED_UNICODE),
                'catatan_perawatan' => 'Bersihkan dan keringkan perlengkapan sebelum dikembalikan ke basecamp.',
                'url_media' => $defaultImg,
                'tanggal_dibuat' => now()->format('Y-m-d H:i:s'),
            ]);

            DB::table('stok_barang')->insert([
                'id_produk' => $idProduk,
                'id_user' => $actor ? (int) $actor->id_user : null,
                'ukuran_terkait' => $this->db->clip((string) ($normalizedSizes[0]['label'] ?? 'All-Size'), 30),
                'jenis_perubahan' => 'PRODUK BARU',
                'jumlah_perubahan' => $totalStock,
                'tanggal_perubahan' => now()->format('Y-m-d H:i:s'),
                'keterangan' => $this->db->clip("Produk baru \"{$name}\" ({$brand}) ditambahkan dengan total stok {$totalStock} unit.", 255),
            ]);

            return response()->json([
                'ok' => true,
                'productId' => $idProduk,
                'message' => 'Produk baru ditambahkan.',
                'state' => $this->db->buildLiveState($actor),
            ]);
        });
    }

    public function updateProduct(Request $request, int $productId): JsonResponse
    {
        $this->db->ensureInitialized();

        return DB::transaction(function () use ($request, $productId): JsonResponse {
            $product = DB::table('produk')->where('id_produk', $productId)->lockForUpdate()->first();
            if (! $product) {
                return response()->json(['ok' => false, 'message' => 'Produk tidak ditemukan.'], 404);
            }

            $name = trim($request->string('name', $product->nama_produk)->toString()) ?: $product->nama_produk;
            $brand = strtoupper(trim($request->string('brand', (string) $product->merek)->toString()) ?: 'GEARORA');
            $categoryKey = trim($request->string('category', 'Tenda')->toString()) ?: 'Tenda';
            $rentPrice = max(1000, $request->integer('rent_price', (int) round((float) $product->harga_sewa)));
            $buyPrice = max(1000, $request->integer('buy_price', (int) round((float) $product->harga_jual)));
            $specs = trim($request->string('specs', (string) $product->deskripsi)->toString());
            $sizeOptions = $request->input('size_options', []);

            $category = $this->findCategoryByKeyOrName($categoryKey);
            $specArr = json_decode((string) $product->spesifikasi, true) ?: [];
            $specArr['categoryKey'] = $categoryKey;
            $specArr['specs'] = $specs;

            $normalizedSizes = $this->db->parseSizeOptions($product->opsi_ukuran, $specArr['sizeOptions'] ?? null);
            if (is_array($sizeOptions) && ! empty($sizeOptions)) {
                $normalizedSizes = [];
                foreach (array_values($sizeOptions) as $so) {
                    $normalizedSizes[] = [
                        'label' => trim((string) ($so['label'] ?? 'All-Size')) ?: 'All-Size',
                        'stock' => max(0, (int) ($so['stock'] ?? 0)),
                    ];
                }
                $specArr['defaultSize'] = $normalizedSizes[0]['label'];
                $specArr['sizeOptions'] = $normalizedSizes;
            }

            $totalStock = array_sum(array_column($normalizedSizes, 'stock'));
            $actor = $this->db->resolveUserFromSession($request, true);

            DB::table('produk')->where('id_produk', $productId)->update([
                'id_kategori' => $category?->id_kategori ?? $product->id_kategori,
                'nama_produk' => $this->db->clip($name, 100),
                'merek' => $this->db->clip($brand, 50),
                'deskripsi' => $specs,
                'spesifikasi' => json_encode($specArr, JSON_UNESCAPED_UNICODE),
                'opsi_ukuran' => $this->db->formatSizeOptions($normalizedSizes),
                'harga_sewa' => $rentPrice,
                'harga_jual' => $buyPrice,
                'stok' => $totalStock,
            ]);

            DB::table('stok_barang')->insert([
                'id_produk' => $productId,
                'id_user' => $actor ? (int) $actor->id_user : null,
                'ukuran_terkait' => $this->db->clip((string) ($normalizedSizes[0]['label'] ?? 'All-Size'), 30),
                'jenis_perubahan' => 'EDIT PRODUK',
                'jumlah_perubahan' => $totalStock,
                'tanggal_perubahan' => now()->format('Y-m-d H:i:s'),
                'keterangan' => $this->db->clip("Data produk & opsi size \"{$name}\" diperbarui oleh Admin.", 255),
            ]);

            return response()->json([
                'ok' => true,
                'message' => 'Perubahan produk disimpan.',
                'state' => $this->db->buildLiveState($actor),
            ]);
        });
    }

    public function destroyProduct(Request $request, int $productId): JsonResponse
    {
        $this->db->ensureInitialized();

        return DB::transaction(function () use ($request, $productId): JsonResponse {
            DB::table('produk')->where('id_produk', $productId)->delete();

            return response()->json([
                'ok' => true,
                'message' => 'Produk dihapus.',
                'state' => $this->db->buildLiveState($this->db->resolveUserFromSession($request, true)),
            ]);
        });
    }

    public function updateStock(Request $request, int $productId): JsonResponse
    {
        $this->db->ensureInitialized();

        return DB::transaction(function () use ($request, $productId): JsonResponse {
            $product = DB::table('produk')->where('id_produk', $productId)->lockForUpdate()->first();
            if (! $product) {
                return response()->json(['ok' => false, 'message' => 'Produk tidak ditemukan.'], 404);
            }

            $condition = trim($request->string('condition', 'Baik · Lulus Inspeksi Lengkap')->toString());
            $stocks = $request->input('stocks', []);
            $specArr = json_decode((string) $product->spesifikasi, true) ?: [];
            $sizeOptions = $this->db->parseSizeOptions($product->opsi_ukuran, $specArr['sizeOptions'] ?? null);
            $actor = $this->db->resolveUserFromSession($request, true);

            foreach ($sizeOptions as $idx => $so) {
                $before = (int) $so['stock'];
                $after = isset($stocks[$idx]) ? max(0, (int) $stocks[$idx]) : $before;
                $sizeOptions[$idx]['stock'] = $after;

                if ($idx === 0 || $before !== $after) {
                    DB::table('stok_barang')->insert([
                        'id_produk' => $productId,
                        'id_user' => $actor ? (int) $actor->id_user : null,
                        'ukuran_terkait' => $this->db->clip($so['label'], 30),
                        'jenis_perubahan' => 'PENYESUAIAN',
                        'jumlah_perubahan' => $after - $before,
                        'tanggal_perubahan' => now()->format('Y-m-d H:i:s'),
                        'keterangan' => $this->db->clip("{$product->nama_produk} Size {$so['label']}: {$before} → {$after} unit · Kondisi: {$condition}.", 255),
                    ]);
                }
            }

            $specArr['sizeOptions'] = $sizeOptions;
            $totalStock = array_sum(array_column($sizeOptions, 'stock'));

            DB::table('produk')->where('id_produk', $productId)->update([
                'kondisi' => $this->db->clip($condition, 50),
                'opsi_ukuran' => $this->db->formatSizeOptions($sizeOptions),
                'stok' => $totalStock,
                'spesifikasi' => json_encode($specArr, JSON_UNESCAPED_UNICODE),
            ]);

            return response()->json([
                'ok' => true,
                'message' => 'Stok & kondisi diperbarui.',
                'state' => $this->db->buildLiveState($actor),
            ]);
        });
    }

    public function updateGuide(Request $request, int $productId): JsonResponse
    {
        $this->db->ensureInitialized();

        $product = DB::table('produk')->where('id_produk', $productId)->first();
        if (! $product) {
            return response()->json(['ok' => false, 'message' => 'Produk tidak ditemukan.'], 404);
        }

        $existing = DB::table('panduan_penggunaan')->where('id_produk', $productId)->first();
        $title = trim($request->string('guide_title', $existing?->judul ?? ('Panduan '.$product->nama_produk))->toString());
        $warning = trim($request->string('guide_warning', $existing?->catatan_perawatan ?? '')->toString());
        $steps = $request->input('guide_steps');
        $stepsJson = is_array($steps) && ! empty($steps)
            ? json_encode(array_values($steps), JSON_UNESCAPED_UNICODE)
            : ($existing?->langkah_pemasangan ?? '[]');

        $actor = $this->db->resolveUserFromSession($request, true);

        if ($existing) {
            DB::table('panduan_penggunaan')->where('id_panduan', $existing->id_panduan)->update([
                'judul' => $this->db->clip($title, 150),
                'langkah_pemasangan' => $stepsJson,
                'catatan_perawatan' => $warning,
            ]);
        } else {
            DB::table('panduan_penggunaan')->insert([
                'id_user' => $actor ? (int) $actor->id_user : null,
                'id_kategori' => $product->id_kategori,
                'id_produk' => $productId,
                'judul' => $this->db->clip($title, 150),
                'estimasi_waktu' => '± 5 Menit Persiapan',
                'langkah_pemasangan' => $stepsJson,
                'catatan_perawatan' => $warning,
                'url_media' => $product->foto_produk,
                'tanggal_dibuat' => now()->format('Y-m-d H:i:s'),
            ]);
        }

        return response()->json([
            'ok' => true,
            'message' => 'Panduan berhasil diperbarui.',
            'state' => $this->db->buildLiveState($actor),
        ]);
    }

    public function storeCategory(Request $request): JsonResponse
    {
        $this->db->ensureInitialized();

        $name = trim($request->string('name', 'Kategori Baru')->toString()) ?: 'Kategori Baru';
        $desc = trim($request->string('desc', 'Perlengkapan ekspedisi outdoor terkurasi.')->toString());

        DB::table('kategori_produk')->insert([
            'nama_kategori' => $this->db->clip($name, 50),
            'deskripsi' => $this->db->clip($desc, 100),
        ]);

        return response()->json([
            'ok' => true,
            'message' => 'Kategori ditambahkan.',
            'state' => $this->db->buildLiveState($this->db->resolveUserFromSession($request, true)),
        ]);
    }

    public function updateCategory(Request $request, int $categoryId): JsonResponse
    {
        $this->db->ensureInitialized();

        $category = DB::table('kategori_produk')->where('id_kategori', $categoryId)->first();
        if (! $category) {
            return response()->json(['ok' => false, 'message' => 'Kategori tidak ditemukan.'], 404);
        }

        $name = trim($request->string('name', $category->nama_kategori)->toString()) ?: $category->nama_kategori;
        $desc = trim($request->string('desc', (string) $category->deskripsi)->toString());

        DB::table('kategori_produk')->where('id_kategori', $categoryId)->update([
            'nama_kategori' => $this->db->clip($name, 50),
            'deskripsi' => $this->db->clip($desc, 100),
        ]);

        return response()->json([
            'ok' => true,
            'message' => 'Kategori diperbarui.',
            'state' => $this->db->buildLiveState($this->db->resolveUserFromSession($request, true)),
        ]);
    }

    public function destroyCategory(Request $request, int $categoryId): JsonResponse
    {
        $this->db->ensureInitialized();

        DB::table('kategori_produk')->where('id_kategori', $categoryId)->delete();

        return response()->json([
            'ok' => true,
            'message' => 'Kategori dihapus.',
            'state' => $this->db->buildLiveState($this->db->resolveUserFromSession($request, true)),
        ]);
    }

    public function storePayment(Request $request): JsonResponse
    {
        $this->db->ensureInitialized();

        $orderId = $request->integer('order_id');
        $order = DB::table('pemesanan')->where('id_pemesanan', $orderId)->first();
        if (! $order) {
            return response()->json(['ok' => false, 'message' => 'Pesanan tidak ditemukan.'], 404);
        }

        $type = $this->db->clip($request->string('type', 'Jaminan Awal (50%)')->toString(), 30);
        $method = $this->db->clip($request->string('method', 'QRIS')->toString(), 30);
        $amount = max(1000, $request->integer('amount', (int) round((float) $order->uang_jaminan)));
        $actor = $this->db->resolveUserFromSession($request, true);

        DB::table('pembayaran')->insert([
            'id_pemesanan' => $orderId,
            'id_user' => $actor ? (int) $actor->id_user : null,
            'tanggal_pembayaran' => now()->format('Y-m-d H:i:s'),
            'jenis_pembayaran' => $type,
            'metode_pembayaran' => $method,
            'jumlah_bayar' => $amount,
            'status_pembayaran' => 'Lunas',
        ]);

        if ($order->status_pemesanan === 'Diajukan') {
            DB::table('pemesanan')->where('id_pemesanan', $orderId)->update([
                'status_pemesanan' => 'Dikonfirmasi',
            ]);
        }

        return response()->json([
            'ok' => true,
            'message' => 'Pembayaran berhasil dicatat.',
            'state' => $this->db->buildLiveState($actor),
        ]);
    }

    public function storeRecommendation(Request $request): JsonResponse
    {
        $this->db->ensureInitialized();

        $title = trim($request->string('title', 'GUNUNG BARU · 2H1M')->toString());
        $gear = trim($request->string('gear', '1x Eiger Stormhaven (4P)')->toString());
        $actor = $this->db->resolveUserFromSession($request, true);

        $idAturan = (int) DB::table('aturan_rekomendasi')->insertGetId([
            'id_user' => $actor ? (int) $actor->id_user : null,
            'nama_paket' => $this->db->clip($title, 100),
            'tujuan_kegiatan' => $this->db->clip($gear, 100),
            'jenis_aktivitas' => 'Pendakian Gunung',
            'durasi_min' => 2,
            'durasi_max' => 3,
            'peserta_min' => 1,
            'peserta_max' => 4,
        ]);

        $this->db->seedDetailRekomendasiFromGearText($idAturan, $gear, false);

        return response()->json([
            'ok' => true,
            'message' => 'Aturan rekomendasi ditambahkan.',
            'state' => $this->db->buildLiveState($actor),
        ]);
    }

    public function destroyRecommendation(Request $request, int $ruleId): JsonResponse
    {
        $this->db->ensureInitialized();

        DB::table('aturan_rekomendasi')->where('id_aturan', $ruleId)->delete();

        return response()->json([
            'ok' => true,
            'message' => 'Aturan rekomendasi dihapus.',
            'state' => $this->db->buildLiveState($this->db->resolveUserFromSession($request, true)),
        ]);
    }

    public function storeUser(Request $request): JsonResponse
    {
        $this->db->ensureInitialized();

        $name = trim($request->string('name', 'Staf Baru')->toString()) ?: 'Staf Baru';
        $email = strtolower(trim($request->string('email', '')->toString()));
        if ($email === '') {
            $email = Str::slug($name, '.').'.'.strtolower(Str::random(3)).'@gearora.id';
        }
        if (DB::table('users')->where('email', $email)->exists()) {
            return response()->json(['ok' => false, 'message' => 'Email sudah terdaftar.'], 422);
        }

        $role = $this->db->normalizeRole($request->string('role', 'pelanggan')->toString());
        $idUser = (int) DB::table('users')->insertGetId([
            'username' => $this->db->uniqueUsername($email, $name),
            'password' => Hash::make('password123'),
            'nama_lengkap' => $this->db->clip($name, 100),
            'email' => $this->db->clip($email, 100),
            'no_hp' => '0812-0000-9999',
            'role' => $role,
            'status_aktif' => true,
        ]);

        if ($role === 'pelanggan') {
            $this->db->ensurePelangganRowForUser($idUser);
        }

        return response()->json([
            'ok' => true,
            'message' => 'Pengguna baru ditambahkan.',
            'state' => $this->db->buildLiveState($this->db->resolveUserFromSession($request, true)),
        ]);
    }

    public function updateUser(Request $request, int $userId): JsonResponse
    {
        $this->db->ensureInitialized();

        $user = DB::table('users')->where('id_user', $userId)->first();
        if (! $user) {
            return response()->json(['ok' => false, 'message' => 'Pengguna tidak ditemukan.'], 404);
        }

        $updates = [];
        if ($request->has('role')) {
            $role = $this->db->normalizeRole($request->string('role')->toString());
            $updates['role'] = $role;
            if ($role === 'pelanggan') {
                $this->db->ensurePelangganRowForUser($userId);
            }
        }
        if ($request->has('active')) {
            $updates['status_aktif'] = $request->boolean('active');
        }
        if (! empty($updates)) {
            DB::table('users')->where('id_user', $userId)->update($updates);
        }

        return response()->json([
            'ok' => true,
            'message' => 'Data pengguna diperbarui.',
            'state' => $this->db->buildLiveState($this->db->resolveUserFromSession($request, true)),
        ]);
    }

    public function destroyUser(Request $request, int $userId): JsonResponse
    {
        $this->db->ensureInitialized();

        DB::transaction(function () use ($userId): void {
            DB::table('users')->where('id_user', $userId)->delete();
        });

        return response()->json([
            'ok' => true,
            'message' => 'Pengguna dihapus.',
            'state' => $this->db->buildLiveState($this->db->resolveUserFromSession($request, true)),
        ]);
    }

    public function register(Request $request): JsonResponse
    {
        $this->db->ensureInitialized();

        $name = trim($request->string('name')->toString());
        $requestedUsername = strtolower(trim($request->string('username')->toString()));
        $requestedUsername = preg_replace('/[^a-z0-9._-]/', '', $requestedUsername) ?: '';
        $email = strtolower(trim($request->string('email')->toString()));
        $phone = trim($request->string('phone', '0812-3456-7890')->toString());
        $address = trim($request->string('address', 'Purwokerto, Banyumas')->toString());
        $password = $request->string('password', 'password123')->toString();

        if ($name === '' || $email === '') {
            return response()->json(['ok' => false, 'message' => 'Nama lengkap dan email wajib diisi.'], 422);
        }
        if (DB::table('users')->where('email', $email)->exists()) {
            return response()->json(['ok' => false, 'message' => 'Email sudah terdaftar.'], 422);
        }
        if ($requestedUsername !== '' && DB::table('users')->where('username', $this->db->clip($requestedUsername, 50))->exists()) {
            return response()->json(['ok' => false, 'message' => 'Username sudah digunakan, pilih username lain.'], 422);
        }

        $finalUsername = $requestedUsername !== ''
            ? $this->db->clip($requestedUsername, 50)
            : $this->db->uniqueUsername($email, $name);

        $idUser = DB::transaction(function () use ($name, $finalUsername, $email, $phone, $address, $password): int {
            $uid = (int) DB::table('users')->insertGetId([
                'username' => $finalUsername,
                'password' => Hash::make($password),
                'nama_lengkap' => $this->db->clip($name, 100),
                'email' => $this->db->clip($email, 100),
                'no_hp' => $this->db->clip($phone, 20),
                'role' => 'pelanggan',
                'status_aktif' => true,
            ]);

            DB::table('pelanggan')->insert([
                'id_user' => $uid,
                'alamat' => $address,
                'status_verifikasi' => 'Terdaftar',
            ]);

            return $uid;
        });

        $request->session()->put('webfiks_user_id', $idUser);
        $request->session()->put('gearora_proto_role', 'customer');
        $user = DB::table('users')->where('id_user', $idUser)->first();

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
            $user = DB::table('users')->where('username', 'admin')->first()
                ?? DB::table('users')->where('email', 'kiandra@gearora.id')->first();
        } elseif ($identifier === 'gudang') {
            $user = DB::table('users')->where('email', 'salman.gudang@gearora.id')->first()
                ?? DB::table('users')->where('role', 'petugas_gudang')->first();
        } elseif ($identifier === 'owner') {
            $user = DB::table('users')->where('email', 'queenza.owner@gearora.id')->first()
                ?? DB::table('users')->where('role', 'pemilik_usaha')->first();
        } else {
            $user = DB::table('users')->where('email', $identifier)->first()
                ?? DB::table('users')->whereRaw('LOWER(username) = ?', [$identifier])->first()
                ?? DB::table('users')->whereRaw('LOWER(nama_lengkap) = ?', [$identifier])->first();
        }

        if (! $user) {
            return response()->json(['ok' => false, 'message' => 'Akun belum terdaftar. Periksa email atau daftar terlebih dahulu.'], 422);
        }

        if (! (bool) $user->status_aktif) {
            return response()->json(['ok' => false, 'message' => 'Akun ini sedang dinonaktifkan.'], 422);
        }

        if ($mode === 'password' && ! Hash::check($password, (string) $user->password)) {
            return response()->json(['ok' => false, 'message' => 'Email atau kata sandi salah.'], 422);
        }

        $uiRole = $this->db->uiRoleFor((string) $user->role);
        $request->session()->put('webfiks_user_id', (int) $user->id_user);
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
        $idUser = (int) $user->id_user;

        $name = trim($request->string('name', $user->nama_lengkap)->toString()) ?: $user->nama_lengkap;
        $email = strtolower(trim($request->string('email', $user->email)->toString())) ?: $user->email;
        $phone = trim($request->string('phone', (string) $user->no_hp)->toString());
        $address = trim($request->string('address', 'Purwokerto, Banyumas')->toString());
        $newPass = trim($request->string('new_password')->toString());

        $emailConflict = DB::table('users')->where('email', $email)->where('id_user', '!=', $idUser)->exists();
        if ($emailConflict) {
            return response()->json(['ok' => false, 'message' => 'Email sudah digunakan akun lain.'], 422);
        }

        $updates = [
            'nama_lengkap' => $this->db->clip($name, 100),
            'email' => $this->db->clip($email, 100),
            'no_hp' => $this->db->clip($phone, 20),
        ];
        if ($newPass !== '' && strlen($newPass) >= 6) {
            $updates['password'] = Hash::make($newPass);
        }

        DB::table('users')->where('id_user', $idUser)->update($updates);
        $idPel = $this->db->ensurePelangganRowForUser($idUser);
        DB::table('pelanggan')->where('id_pelanggan', $idPel)->update(['alamat' => $address]);

        $freshUser = DB::table('users')->where('id_user', $idUser)->first();

        return response()->json([
            'ok' => true,
            'message' => 'Profil berhasil diperbarui.',
            'state' => $this->db->buildLiveState($freshUser),
        ]);
    }

    private function restoreOrderStockIfNeeded(
        object $order,
        ?int $actorUserId,
        string $tag,
        string $reasonNote,
        int $lateDays,
        string $condType,
        int $condFee,
        int $totalPenalty,
    ): void {
        $details = DB::table('detail_pemesanan')->where('id_pemesanan', $order->id_pemesanan)->get();
        if ($details->isEmpty()) {
            return;
        }

        $detailIds = $details->pluck('id_detail')->all();
        if (DB::table('pengembalian')->whereIn('id_detail', $detailIds)->exists()) {
            return;
        }

        foreach ($details as $item) {
            $product = DB::table('produk')->where('id_produk', $item->id_produk)->lockForUpdate()->first();
            if (! $product) {
                continue;
            }

            $spec = json_decode((string) $product->spesifikasi, true) ?: [];
            $sizeOptions = $this->db->parseSizeOptions($product->opsi_ukuran, $spec['sizeOptions'] ?? null);
            $targetIdx = 0;
            foreach ($sizeOptions as $idx => $so) {
                if (strcasecmp($so['label'], (string) $item->ukuran_dipilih) === 0) {
                    $targetIdx = $idx;
                    break;
                }
            }

            $qty = max(1, (int) $item->jumlah);
            $before = (int) ($sizeOptions[$targetIdx]['stock'] ?? 0);
            $sizeOptions[$targetIdx]['stock'] = $before + $qty;
            $sizeName = $sizeOptions[$targetIdx]['label'] ?? ($item->ukuran_dipilih ?: 'All-Size');
            $spec['sizeOptions'] = $sizeOptions;
            $spec['rentedStock'] = max(0, ((int) ($spec['rentedStock'] ?? 0)) - $qty);
            $totalStock = array_sum(array_column($sizeOptions, 'stock'));

            DB::table('produk')->where('id_produk', $product->id_produk)->update([
                'opsi_ukuran' => $this->db->formatSizeOptions($sizeOptions),
                'stok' => $totalStock,
                'spesifikasi' => json_encode($spec, JSON_UNESCAPED_UNICODE),
            ]);

            DB::table('stok_barang')->insert([
                'id_produk' => $product->id_produk,
                'id_user' => $actorUserId,
                'ukuran_terkait' => $this->db->clip($sizeName, 30),
                'jenis_perubahan' => $this->db->clip($tag, 20),
                'jumlah_perubahan' => $qty,
                'tanggal_perubahan' => now()->format('Y-m-d H:i:s'),
                'keterangan' => $this->db->clip("+{$qty}x {$product->nama_produk} (Size {$sizeName}) dari #{$order->kode_pemesanan}: {$reasonNote}. Stok: {$before} → {$sizeOptions[$targetIdx]['stock']}.", 255),
            ]);

            DB::table('pengembalian')->insert([
                'id_detail' => $item->id_detail,
                'id_user' => $actorUserId,
                'tanggal_pengembalian' => now()->format('Y-m-d H:i:s'),
                'hari_terlambat' => $lateDays,
                'kondisi_barang' => $this->db->clip($condType, 40),
                'biaya_kondisi' => $condFee,
                'denda' => $totalPenalty,
                'keterangan' => $this->db->clip($reasonNote, 255),
            ]);
        }
    }

    private function resolveCurrentCustomer(Request $request): object
    {
        $user = $this->db->resolveUserFromSession($request, true);
        if ($user) {
            return $user;
        }

        $idUser = (int) DB::table('users')->insertGetId([
            'username' => 'heikmatiar',
            'password' => Hash::make('password123'),
            'nama_lengkap' => 'Heikmatiar Rabbaniy',
            'email' => '541251139@student.smktelkom-pwt.sch.id',
            'no_hp' => '0812-3456-7890',
            'role' => 'pelanggan',
            'status_aktif' => true,
        ]);
        $this->db->ensurePelangganRowForUser($idUser);

        return DB::table('users')->where('id_user', $idUser)->first();
    }

    private function findCategoryByKeyOrName(string $categoryKey): ?object
    {
        $mapByKey = [
            'Tenda' => 'Tenda & Shelter',
            'Carrier' => 'Tas & Carrier',
            'Sleeping Bag' => 'Sleeping Bag & Matras',
            'Jaket' => 'Jaket & Apparel',
            'Sepatu' => 'Sepatu & Trail Run',
            'Masak & Lampu' => 'Kompor & Penerangan',
            'Trekking & Aksesori' => 'Trekking Pole & Aksesori',
        ];
        $mappedName = $mapByKey[$categoryKey] ?? $categoryKey;

        return DB::table('kategori_produk')->where('nama_kategori', $mappedName)->first()
            ?? DB::table('kategori_produk')->where('nama_kategori', 'like', '%'.$categoryKey.'%')->first()
            ?? DB::table('kategori_produk')->first();
    }

    private function uniqueOrderCode(string $prefix, int $startSeq): string
    {
        $seq = $startSeq;
        $code = $prefix.str_pad((string) $seq, 4, '0', STR_PAD_LEFT);
        while (DB::table('pemesanan')->where('kode_pemesanan', $code)->exists()) {
            $seq++;
            $code = $prefix.str_pad((string) $seq, 4, '0', STR_PAD_LEFT);
        }

        return $this->db->clip($code, 20);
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
