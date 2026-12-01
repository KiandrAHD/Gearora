@props(['product', 'mode' => null, 'startDate' => null, 'endDate' => null])
@php
    $mode = in_array($mode, ['sewa', 'beli'], true) ? $mode : ($product->supportsRental() ? 'sewa' : 'beli');
    $isRetail = $mode === 'beli';
    $variant = $product->variants->first();
    $price = $isRetail ? $variant?->effectiveSalePrice() : $variant?->effectiveRentalPrice();
    $hasPrice = $price !== null && (float) $price > 0;
    $halfPrice = (! $isRetail && $hasPrice) ? round(((float) $price) * 0.5) : null;
    $unit = $isRetail ? '/ unit' : '/ hari';
    $query = array_filter(['start_date' => $startDate, 'end_date' => $endDate]);
    $url = route('catalog.show', array_merge(['product' => $product], $query));
    $imagePath = $product->displayImagePath();
    $imageUrl = $imagePath ? media_url($imagePath) : asset('images/editorial/story-alpine.jpg');

    $stock = (int) ($variant?->stock_quantity ?? 0);
    $isAvailable = $isRetail ? $stock > 0 : $hasPrice;
    $catName = $product->category?->name ?? 'Outdoor';
    $catLower = mb_strtolower($catName);

    if (str_contains($catLower, 'tenda')) {
        $guideSteps = [
            ['step' => '01 · Tapak & Alas', 'desc' => 'Bersihkan area dari batu tajam, bentangkan footprint, lalu gelar inner tent menghadap arah angin.'],
            ['step' => '02 · Rangkai Frame', 'desc' => 'Sambungkan batang frame secara menyilang dan masukkan ujung pin ke keempat sudut tenda.'],
            ['step' => '03 · Pasang Flysheet', 'desc' => 'Kaitkan klip inner tent ke frame, lalu tudungkan flysheet luar dan kencangkan keempat sudut.'],
            ['step' => '04 · Pasak & Tali', 'desc' => 'Tancapkan pasak miring 45° dan tarik tali pengikat agar kain tenda kencang saat hujan.'],
        ];
        $guideWarning = 'Jangan menyalakan kompor di dalam tenda dan keringkan kain tenda sebelum dilipat kembali.';
    } elseif (str_contains($catLower, 'carrier') || str_contains($catLower, 'tas')) {
        $guideSteps = [
            ['step' => '01 · Bagian Dasar', 'desc' => 'Letakkan sleeping bag dan pakaian ganti di dasar carrier sebagai bantalan.'],
            ['step' => '02 · Bagian Tengah', 'desc' => 'Taruh beban berat seperti tenda dan logistik menempel dekat punggung.'],
            ['step' => '03 · Bagian Atas', 'desc' => 'Simpan jas hujan, senter kepala, dan P3K di kantong kepala carrier.'],
            ['step' => '04 · Sabuk Pinggang', 'desc' => 'Kencangkan sabuk pinggang agar 70% beban bertumpu pada pinggul.'],
        ];
        $guideWarning = 'Pasang raincover saat hujan dan jangan mengangkat carrier penuh hanya dari satu tali bahu.';
    } elseif (str_contains($catLower, 'jaket') || str_contains($catLower, 'pakaian')) {
        $guideSteps = [
            ['step' => '01 · Base Layer', 'desc' => 'Gunakan kaos dalam berbahan cepat kering dan hindari bahan katun tebal.'],
            ['step' => '02 · Mid Layer', 'desc' => 'Tambahkan jaket polar atau fleece saat suhu udara mulai turun.'],
            ['step' => '03 · Outer Shell', 'desc' => 'Kenakan jaket luar tahan air dan buka ventilasi ketiak saat mendaki menanjak.'],
            ['step' => '04 · Tudung & Manset', 'desc' => 'Sesuaikan tali tudung kepala dan perekat pergelangan tangan saat hujan.'],
        ];
        $guideWarning = 'Jangan mencuci jaket tahan air dengan pelembut pakaian atau menyetrika lapisan membran.';
    } elseif (str_contains($catLower, 'sepatu')) {
        $guideSteps = [
            ['step' => '01 · Kaos Kaki', 'desc' => 'Gunakan kaos kaki pendakian di atas mata kaki untuk mencegah lecet.'],
            ['step' => '02 · Jalur Menanjak', 'desc' => 'Longgarkan sedikit ikatan paling atas agar engkel leluasa bergerak.'],
            ['step' => '03 · Jalur Menurun', 'desc' => 'Kencangkan simpul pengunci tumit agar jari kaki tidak menekan ujung depan.'],
            ['step' => '04 · Pembersihan', 'desc' => 'Bersihkan lumpur pada sol dengan air tanpa menjemur di dekat bara api.'],
        ];
        $guideWarning = 'Jangan mengeringkan sepatu langsung di dekat api unggun karena dapat merusak perekat sol.';
    } else {
        $guideSteps = [
            ['step' => '01 · Pemeriksaan Awal', 'desc' => 'Periksa kelengkapan unit dan fungsi pengunci sebelum dibawa berangkat.'],
            ['step' => '02 · Penggunaan Aman', 'desc' => 'Gunakan perlengkapan di area datar dan terlindung dari angin kencang.'],
            ['step' => '03 · Penyimpanan', 'desc' => 'Simpan kembali di dalam kantong pelindung agar tetap kering di dalam tas.'],
            ['step' => '04 · Sebelum Kembali', 'desc' => 'Bersihkan sisa kotoran atau embun sebelum dikembalikan ke basecamp.'],
        ];
        $guideWarning = 'Pastikan perlengkapan dalam keadaan kering dan lengkap sebelum dikemas kembali.';
    }

    $guidePayload = [
        'name' => $product->name,
        'category' => $catName,
        'image' => $imageUrl,
        'url' => $url,
        'guideUrl' => route('guides.index'),
        'guideTitle' => 'Panduan Penggunaan & Perawatan '.$product->name,
        'guideTime' => 'Panduan Praktis Lapangan',
        'steps' => $guideSteps,
        'warning' => $guideWarning,
    ];

    $variantsData = $product->variants->map(function ($v) use ($isRetail) {
        $vPrice = $isRetail ? $v->effectiveSalePrice() : $v->effectiveRentalPrice();
        $vHasPrice = $vPrice !== null && (float) $vPrice > 0;
        $vHalf = (! $isRetail && $vHasPrice) ? round(((float) $vPrice) * 0.5) : null;
        return [
            'id' => $v->getKey(),
            'name' => $v->name,
            'stock' => max(1, (int) ($v->stock_quantity ?? 1)),
            'priceFormatted' => $vHasPrice ? rupiah($vPrice) : 'Harga belum tersedia',
            'halfFormatted' => $vHalf !== null ? rupiah($vHalf) : null,
            'hasPrice' => $vHasPrice,
        ];
    })->values();
@endphp
<article
    class="group cursor-pointer flex flex-col justify-between transition-transform duration-300 hover:-translate-y-0.5"
    x-data="{
        selectedIdx: 0,
        variants: @js($variantsData),
        current() {
            return this.variants[this.selectedIdx] || null;
        }
    }"
>
    <div>
        {{-- 4:3 Product Frame with Glassmorphic Availability Pill --}}
        <a class="relative aspect-[4/3] w-full bg-[#EFECE2] rounded-xl overflow-hidden border border-[#D9C9B2]/60 block" href="{{ $url }}" aria-label="Lihat detail {{ $product->name }}">
            @if($imagePath)
                <img src="{{ media_url($imagePath) }}" alt="{{ $product->name }}" loading="lazy" decoding="async" width="400" height="300" class="w-full h-full object-cover group-hover:scale-[1.03] transition-transform duration-500">
            @else
                <span class="product-photo-fallback">
                    <img src="{{ asset('images/product-placeholder.svg') }}" alt="" width="96" height="96" loading="lazy" decoding="async">
                    <span class="product-photo-fallback-label">Foto belum tersedia</span>
                </span>
            @endif
            <div class="absolute top-3 left-3 right-3 flex items-center justify-between gap-2 pointer-events-none">
                <span class="px-3 py-1 rounded-full text-xs font-medium gr-glass-panel-light text-[#2E3A2F]">
                    @if($isRetail)
                        {{ $isAvailable ? 'Stok '.$stock : 'Stok habis' }}
                    @else
                        {{ $hasPrice ? 'Siap sewa' : 'Belum tersedia' }}
                    @endif
                </span>
                <span class="px-2.5 py-1 rounded-full text-xs font-medium gr-glass-panel-light text-[#6B7F5B]">
                    {{ $catName }}
                </span>
            </div>
        </a>

        {{-- Open Editorial Info on Page Ground --}}
        <div class="pt-4">
            <div class="flex items-baseline justify-between gap-4">
                <h3 class="font-display font-medium text-lg text-[#2E3A2F] group-hover:text-[#6B7F5B] transition-colors">
                    <a href="{{ $url }}">{{ $product->name }}</a>
                </h3>
                <p class="font-display font-medium text-base text-[#2E3A2F] tabular-nums shrink-0">
                    @if($hasPrice)
                        <span x-text="current() ? current().priceFormatted : '{{ rupiah($price) }}'">{{ rupiah($price) }}</span>
                        <small class="text-sm text-[#2E3A2F]/55 font-normal">{{ $unit }}</small>
                    @else
                        <span class="product-price-empty text-sm text-[#2E3A2F]/55">Harga belum tersedia</span>
                    @endif
                </p>
            </div>

            <div class="mt-1 flex items-center justify-between gap-3 text-sm text-[#2E3A2F]/65">
                <span>{{ $product->brand ?: 'Gearora' }} · {{ $catName }}</span>
                @if(! $isRetail && $halfPrice !== null)
                    <span class="text-[#C96F4F] font-medium tabular-nums">
                        Jaminan 50%: <span x-text="current() && current().halfFormatted ? current().halfFormatted : '{{ rupiah($halfPrice) }}'">{{ rupiah($halfPrice) }}</span>
                    </span>
                @endif
            </div>

            {{-- Interactive Glassmorphic Variant / Size Pills --}}
            @if($product->variants->count() > 0)
                <div class="mt-3 flex flex-wrap items-center gap-1.5">
                    @foreach($product->variants as $vIdx => $vItem)
                        <button
                            type="button"
                            @click.prevent.stop="selectedIdx = {{ $vIdx }}"
                            :class="selectedIdx === {{ $vIdx }} ? 'gr-btn-glass-pine' : 'gr-btn-glass-light'"
                            class="px-2.5 py-1 rounded-lg text-xs font-medium transition"
                        >
                            {{ $vItem->name }} · {{ max(1, (int) ($vItem->stock_quantity ?? 1)) }}
                        </button>
                    @endforeach
                </div>
            @endif
        </div>
    </div>

    {{-- Bottom Glassmorphic Action Buttons Row --}}
    <div class="mt-4 pt-3 border-t border-[#D9C9B2] flex items-center justify-between gap-2.5 text-xs">
        <button
            type="button"
            @click.prevent.stop="$dispatch('open-gear-guide', @js($guidePayload))"
            class="px-3.5 py-2 rounded-xl gr-btn-glass-light font-medium"
        >
            Panduan Alat
        </button>
        <a
            href="{{ $url }}"
            aria-label="Lihat detail {{ $product->name }}"
            class="flex-1 py-2 px-4 rounded-xl gr-btn-glass-pine font-medium inline-flex items-center justify-center gap-1.5"
        >
            <span>Lihat Detail</span>
            <span class="transition-transform group-hover:translate-x-0.5">→</span>
        </a>
    </div>
</article>
