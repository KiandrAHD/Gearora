@props(['title' => '', 'description' => null])
<!doctype html>
<html lang="id">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="csrf-token" content="{{ csrf_token() }}">
    <meta name="description" content="{{ $description ?: 'GEARORA — Gear Up. Explore More. Rental dan perlengkapan outdoor.' }}">
    <link rel="icon" type="image/png" href="{{ asset('favicon.png') }}">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=JetBrains+Mono:wght@400;500;600&family=Plus+Jakarta+Sans:wght@500;600;700;800&family=Poppins:wght@500;600;700;800&display=swap" rel="stylesheet">
    @if($title)<meta property="og:title" content="{{ $title }}">@endif
    <title>{{ $title ? $title.' — ' : '' }}GEARORA</title>
    @vite(['resources/css/app.css', 'resources/js/app.js'])
</head>
<body
    class="flex min-h-screen flex-col topo-bg text-ink selection:bg-forest selection:text-[#F8F6EE] {{ request()->routeIs('home') ? 'is-home' : 'has-floating-nav' }}"
    x-data="{
        guideModalOpen: false,
        guideData: {
            name: '',
            category: '',
            image: '',
            url: '',
            guideUrl: '{{ route('guides.index') }}',
            guideTitle: '',
            guideTime: '',
            steps: [],
            warning: ''
        },
        openGuideModal(detail) {
            this.guideData = Object.assign({
                name: 'Perlengkapan Outdoor',
                category: 'Outdoor',
                image: '{{ asset('images/editorial/story-alpine.jpg') }}',
                url: '{{ route('catalog.index') }}',
                guideUrl: '{{ route('guides.index') }}',
                guideTitle: 'Panduan Pemasangan & Perawatan Alat',
                guideTime: 'Panduan Standar Lapangan',
                steps: [],
                warning: 'Pastikan perlengkapan dalam keadaan bersih dan kering sebelum dikemas kembali.'
            }, detail || {});
            this.guideModalOpen = true;
        }
    }"
    @open-gear-guide.window="openGuideModal($event.detail)"
    @keydown.escape.window="guideModalOpen = false"
>
    <a href="#main-content" class="sr-only focus:not-sr-only focus:fixed focus:left-4 focus:top-4 focus:z-50 focus:bg-white focus:px-4 focus:py-3 focus:text-navy">
        Lewati ke konten utama
    </a>

    <x-partials.site-header />

    <main id="main-content" class="flex-1">{{ $slot }}</main>

    <x-partials.site-footer />

    {{-- Global Pop-up Panduan Singkat Penggunaan Alat --}}
    <div
        x-show="guideModalOpen"
        x-cloak
        x-transition.opacity
        @click.self="guideModalOpen = false"
        class="fixed inset-0 z-50 flex items-center justify-center bg-[#141D15]/60 backdrop-blur-md p-4"
        role="dialog"
        aria-modal="true"
        aria-label="Panduan Singkat Penggunaan Alat"
    >
        <div class="bg-[#F8F6EE] border border-[#D9C9B2] rounded-3xl max-w-2xl w-full p-7 shadow-2xl max-h-[90vh] overflow-y-auto">
            <div class="-m-7 mb-5 px-6 py-5 bg-[#2E3A2F] text-[#F8F6EE] rounded-t-3xl flex items-center justify-between gap-4">
                <div class="flex items-center gap-3.5">
                    <img :src="guideData.image" :alt="guideData.name" class="w-12 h-12 rounded-xl object-cover border border-[#F8F6EE]/30 shrink-0">
                    <div>
                        <span class="text-[11px] text-[#D9C9B2]" x-text="'Panduan Singkat Penggunaan · ' + guideData.category"></span>
                        <h3 class="font-display font-bold text-base sm:text-lg text-[#F8F6EE] leading-snug" x-text="guideData.guideTitle"></h3>
                        <p class="text-xs text-[#F8F6EE]/80" x-text="guideData.name + ' · ' + guideData.guideTime"></p>
                    </div>
                </div>
                <button type="button" @click="guideModalOpen = false" class="w-8 h-8 rounded-full bg-[#F8F6EE]/15 hover:bg-[#F8F6EE]/25 text-[#F8F6EE] text-xs shrink-0" aria-label="Tutup panduan">✕</button>
            </div>

            <div class="grid sm:grid-cols-2 gap-3 mt-4">
                <template x-for="(gs, idx) in guideData.steps" :key="idx">
                    <div class="p-3.5 rounded-xl bg-white border border-[#D9C9B2]">
                        <span class="inline-block text-xs font-semibold text-[#2E3A2F] mb-1" x-text="gs.step"></span>
                        <p class="text-xs text-[#2E3A2F]/80 leading-relaxed" x-text="gs.desc"></p>
                    </div>
                </template>
            </div>

            <div class="mt-3 p-3.5 rounded-xl bg-white border border-[#D9C9B2]">
                <span class="text-xs font-semibold text-[#C96F4F] block mb-0.5">Catatan Perawatan</span>
                <p class="text-xs text-[#2E3A2F]/80 leading-relaxed" x-text="guideData.warning"></p>
            </div>

            <div class="mt-5 pt-4 border-t border-[#D9C9B2] flex flex-wrap items-center justify-between gap-2.5">
                <a :href="guideData.guideUrl" class="px-4 py-2.5 rounded-xl gr-btn-glass-pine text-xs font-semibold">
                    Lihat Panduan Lengkap →
                </a>
                <div class="flex items-center gap-2">
                    <button type="button" @click="guideModalOpen = false" class="px-4 py-2.5 rounded-xl gr-btn-glass-light text-xs font-medium">Tutup</button>
                    <a :href="guideData.url" class="px-4 py-2.5 rounded-xl bg-[#C96F4F] hover:opacity-95 text-white text-xs font-semibold transition">
                        Ke Detail Produk →
                    </a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>