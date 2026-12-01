<?php

namespace App\Http\Controllers\PublicSite;

use App\Enums\ProductStatus;
use App\Http\Controllers\Controller;
use App\Http\Requests\PublicSite\AvailabilityCheckRequest;
use App\Models\Product;
use App\Models\ProductVariant;
use App\Services\RentalAvailabilityService;
use App\Services\RentalPricingService;
use App\Support\RentalPeriod;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\View\View;
use Throwable;

/**
 * Pemeriksaan ketersediaan bersifat estimasi saat halaman dibuka.
 * Validasi final tetap dilakukan di dalam transaction ketika order dibuat.
 */
class AvailabilityController extends Controller
{
    public function __construct(
        private readonly RentalAvailabilityService $availability,
        private readonly RentalPricingService $pricing,
    ) {}

    public function index(Request $request): View
    {
        $startDate = (string) $request->query('start_date', now()->addDays(2)->toDateString());
        $endDate = (string) $request->query('end_date', now()->addDays(4)->toDateString());
        $dateNotice = null;
        $period = null;

        $query = Product::query()
            ->where('status', ProductStatus::Active->value)
            ->rental()
            ->with([
                'category',
                'variants' => fn ($inner) => $inner->active()->orderBy('sort_order')->orderBy('id'),
                'primaryImage',
            ])
            ->whereHas('variants', fn ($inner) => $inner
                ->where('is_active', true)
                ->whereRaw('COALESCE(product_variants.rental_price_per_day, products.rental_price_per_day) > 0'));

        if ($startDate !== '' && $endDate !== '') {
            try {
                $period = RentalPeriod::from($startDate, $endDate);
                $period->assertValid(config('gearora.rental'));

                $availableVariantIds = $this->availability->availableVariantIds($period);

                if ($availableVariantIds === []) {
                    $query->whereRaw('1 = 0');
                    $dateNotice = 'Tidak ada unit rental yang tersedia pada tanggal tersebut. Coba tanggal lain.';
                } else {
                    $query->whereHas('variants', fn ($inner) => $inner->whereIn('id', $availableVariantIds));
                }
            } catch (Throwable $exception) {
                $period = null;
                $dateNotice = $exception->getMessage();
            }
        }

        $products = $query
            ->orderByDesc('is_featured')
            ->orderByDesc('created_at')
            ->orderByDesc('id')
            ->paginate(12)
            ->withQueryString();

        return view('availability.index', [
            'products' => $products,
            'startDate' => $startDate,
            'endDate' => $endDate,
            'period' => $period,
            'dateNotice' => $dateNotice,
        ]);
    }

    public function check(AvailabilityCheckRequest $request): JsonResponse
    {
        $data = $request->validated();

        $variant = ProductVariant::query()
            ->with('product')
            ->findOrFail($data['variant_id']);

        try {
            $period = RentalPeriod::from($data['start_date'], $data['end_date']);
            $period->assertValid(config('gearora.rental'));

            $result = $this->availability->check($variant, (int) $data['quantity'], $period);
            $quote = $this->pricing->quote(
                [['variant' => $variant, 'quantity' => (int) $data['quantity']]],
                $period,
            );
        } catch (Throwable $exception) {
            return response()->json([
                'ok' => false,
                'message' => $exception->getMessage(),
            ], 422);
        }

        return response()->json([
            'ok' => true,
            'availability' => $result->toArray(),
            'pricing' => $quote->toArray(),
            'formatted' => [
                'subtotal' => rupiah($quote->subtotal),
                'deposit_total' => rupiah($quote->depositTotal),
                'total' => rupiah($quote->total),
                'unit_price' => rupiah($variant->effectiveRentalPrice() ?? 0),
            ],
        ]);
    }
}
