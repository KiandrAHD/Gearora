@php
    $homeUrl = route('home');
    $catalogUrl = route('catalog.index');
    $availabilityUrl = route('availability.index');
    $tripUrl = route('trip-planner.index');
    $guidesUrl = route('guides.index');
    $accountUrl = auth()->check() ? route('customer.orders.index') : route('login');
    $isCatalogIndex = request()->routeIs('catalog.index');
    $activeMode = request()->query('mode', 'sewa');
    $isRentalActive = $isCatalogIndex && $activeMode === 'sewa';
    $isSaleActive = $isCatalogIndex && $activeMode === 'beli';
    $isHome = request()->routeIs('home');
    $isAvailabilityActive = request()->routeIs('availability.index');
    $isTripActive = request()->routeIs('trip-planner.*');
    $isGuidesActive = request()->routeIs('guides.*');
    $isOrdersActive = request()->routeIs('customer.orders.*') || request()->routeIs('customer.dashboard') || request()->routeIs('booking.*');
    $cartCount = app(\App\Services\SalesCartService::class)->count();
    $cartUrl = $cartCount > 0 ? route('retail.cart.index') : route('catalog.index', ['mode' => 'beli']);

    $user = auth()->user();
    $userInitials = 'GR';
    if ($user && $user->name) {
        $parts = preg_split('/\s+/', trim($user->name));
        $userInitials = strtoupper(mb_substr($parts[0] ?? 'G', 0, 1) . mb_substr($parts[1] ?? ($parts[0] ?? 'R'), 0, 1));
    }
@endphp
<div
    class="floating-nav-root"
    x-data="mobileNav"
    x-effect="document.body.classList.toggle('nav-open', open)"
    @keydown.escape.window="close()"
    @resize.window="if (window.innerWidth > 900) open = false"
>
    <div
        class="floating-nav-wrap"
        x-data="{
            scrolled: {{ $isHome ? 'false' : 'true' }},
            accountDropdownOpen: false,
            init() {
                this.onScroll();
            },
            onScroll() {
                const y = window.scrollY || 0;
                this.scrolled = {{ $isHome ? 'y > 380' : 'true' }};
            }
        }"
        @scroll.window.passive="onScroll()"
    >
        <header
            class="floating-nav {{ $isHome ? 'is-hero-overlay' : 'is-scrolled' }}"
            :class="{
                'is-scrolled': scrolled,
                'apple-glass-hero text-[#F8F6EE]': !scrolled,
                'apple-glass-scrolled text-[#2E3A2F]': scrolled
            }"
        >
            {{-- Left: Brand Wordmark + Glass Quick Icons (Identical to prototype-v2.html) --}}
            <div class="flex items-center gap-4">
                <a href="{{ $homeUrl }}" class="flex items-center gap-2.5 text-left" aria-label="GEARORA, kembali ke beranda">
                    <img
                        src="{{ asset('images/gearora-logo.png') }}"
                        alt="Gearora"
                        class="w-7 h-7 rounded-full object-cover border transition-colors"
                        :class="!scrolled ? 'border-[#F8F6EE]/40' : 'border-[#D9C9B2]'"
                    >
                    <span class="font-display font-bold text-sm tracking-[0.16em] uppercase">Gearora</span>
                </a>
                <div
                    class="hidden lg:flex items-center gap-1.5 pl-3 border-l transition-colors"
                    :class="!scrolled ? 'border-[#F8F6EE]/20' : 'border-[#D9C9B2]'"
                >
                    <a
                        href="{{ route('catalog.index', ['mode' => 'sewa']) }}"
                        title="Katalog Perlengkapan"
                        class="w-7 h-7 rounded-full border flex items-center justify-center transition"
                        :class="!scrolled ? 'border-[#F8F6EE]/25 hover:bg-[#F8F6EE]/15' : 'border-[#D9C9B2] hover:bg-white/80'"
                    >
                        <svg class="w-3.5 h-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M4 19l8-14 8 14H4z"/><path d="M9 19l3-5 3 5"/></svg>
                    </a>
                    <a
                        href="{{ $availabilityUrl }}"
                        title="Cek Tanggal Sewa"
                        class="w-7 h-7 rounded-full border flex items-center justify-center transition"
                        :class="!scrolled ? 'border-[#F8F6EE]/25 hover:bg-[#F8F6EE]/15' : 'border-[#D9C9B2] hover:bg-white/80'"
                    >
                        <svg class="w-3.5 h-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/></svg>
                    </a>
                    <a
                        href="{{ $guidesUrl }}"
                        title="Panduan Penggunaan"
                        class="w-7 h-7 rounded-full border flex items-center justify-center transition"
                        :class="!scrolled ? 'border-[#F8F6EE]/25 hover:bg-[#F8F6EE]/15' : 'border-[#D9C9B2] hover:bg-white/80'"
                    >
                        <svg class="w-3.5 h-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M2 3h6a4 4 0 0 1 4 4v14a3 3 0 0 0-3-3H2z"/><path d="M22 3h-6a4 4 0 0 0-4 4v14a3 3 0 0 1 3-3h7z"/></svg>
                    </a>
                </div>
            </div>

            {{-- Center: Consistent Glassmorphic Pill Links (Identical to prototype-v2.html) --}}
            <nav class="primary-nav" aria-label="Navigasi utama">
                <a href="{{ $homeUrl }}" class="{{ $isHome ? 'is-nav-active' : '' }}">Beranda</a>
                <a href="{{ route('catalog.index', ['mode' => 'sewa']) }}" @if($isRentalActive) aria-current="page" @endif>Katalog</a>
                <a href="{{ route('catalog.index', ['mode' => 'beli']) }}" @if($isSaleActive) aria-current="page" @endif>Beli</a>
                <a href="{{ $availabilityUrl }}" class="{{ $isAvailabilityActive ? 'is-nav-active' : '' }}">Cek Ketersediaan</a>
                <a href="{{ $tripUrl }}" @if($isTripActive) aria-current="page" @endif>Rekomendasi</a>
                <a href="{{ $guidesUrl }}" @if($isGuidesActive) aria-current="page" @endif>Panduan</a>
                @auth
                    <a href="{{ route('customer.orders.index') }}" class="{{ $isOrdersActive ? 'is-nav-active' : '' }}">Pesanan Saya</a>
                @endauth
            </nav>

            {{-- Right: Consistent Glassmorphic Auth / Account Buttons (Identical to prototype-v2.html) --}}
            <div class="fn-actions relative">
                @if($cartCount > 0)
                    <a class="fn-icon" href="{{ $cartUrl }}" aria-label="Keranjang, {{ $cartCount }} item">
                        <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M3 4h2l2.2 11.2a2 2 0 0 0 2 1.6h8.2a2 2 0 0 0 1.9-1.4L21 8H6"/><circle cx="10" cy="20" r="1"/><circle cx="18" cy="20" r="1"/></svg>
                        <span class="cart-count">{{ $cartCount }}</span>
                    </a>
                @endif

                @guest
                    <div class="hidden sm:flex items-center gap-2">
                        <a
                            href="{{ route('login') }}"
                            class="px-4 py-1.5 rounded-full text-xs font-medium transition"
                            :class="!scrolled ? 'gr-btn-glass-frost' : 'gr-btn-glass-light'"
                        >
                            Masuk
                        </a>
                        <a
                            href="{{ route('register') }}"
                            class="px-4 py-1.5 rounded-full text-xs font-semibold transition"
                            :class="!scrolled ? 'bg-[#F8F6EE]/90 text-[#2E3A2F] hover:bg-white shadow-sm' : 'gr-btn-glass-pine'"
                        >
                            Daftar
                        </a>
                    </div>
                @else
                    <div class="relative hidden sm:block" @click.outside="accountDropdownOpen = false">
                        <button
                            type="button"
                            @click="accountDropdownOpen = !accountDropdownOpen"
                            class="rounded-full pl-2 pr-3.5 py-1 flex items-center gap-2 cursor-pointer transition"
                            :class="!scrolled ? 'gr-btn-glass-frost' : 'gr-btn-glass-light'"
                        >
                            <span class="w-6 h-6 rounded-full bg-[#2E3A2F] text-[#F8F6EE] text-[11px] font-bold flex items-center justify-center">
                                {{ $userInitials }}
                            </span>
                            <span class="text-xs font-medium">{{ \Illuminate\Support\Str::limit($user->name, 16) }}</span>
                        </button>

                        <div
                            x-show="accountDropdownOpen"
                            x-cloak
                            x-transition.opacity
                            class="absolute right-0 mt-2 w-48 gr-glass-panel-light text-[#2E3A2F] rounded-2xl p-1.5 z-50"
                        >
                            @if($user->isStaff())
                                <a href="{{ route('admin.dashboard') }}" class="block w-full text-left px-3.5 py-2 rounded-xl text-xs font-semibold text-[#2E3A2F] hover:bg-white/80">
                                    Dashboard Admin
                                </a>
                            @endif
                            <a href="{{ route('customer.profile.edit') }}" class="block w-full text-left px-3.5 py-2 rounded-xl text-xs font-medium text-[#2E3A2F] hover:bg-white/80">
                                Profil Pelanggan
                            </a>
                            <a href="{{ route('customer.orders.index') }}" class="block w-full text-left px-3.5 py-2 rounded-xl text-xs font-medium text-[#2E3A2F] hover:bg-white/80">
                                Pesanan Saya
                            </a>
                            <div class="my-1 border-t border-[#D9C9B2]"></div>
                            <form method="post" action="{{ route('logout') }}">
                                @csrf
                                <button type="submit" class="w-full text-left px-3.5 py-2 rounded-xl text-xs font-medium text-[#C96F4F] hover:bg-white/80 cursor-pointer">
                                    Keluar Akun
                                </button>
                            </form>
                        </div>
                    </div>
                @endguest

                <button
                    type="button"
                    class="fn-mobile-toggle"
                    @click="toggle()"
                    :aria-expanded="open.toString()"
                    aria-controls="mobile-navigation"
                    aria-label="Buka atau tutup menu"
                >
                    <svg viewBox="0 0 24 24" aria-hidden="true">
                        <path x-show="!open" d="M4 7h16M4 12h16M4 17h16"/>
                        <path x-show="open" x-cloak d="m6 6 12 12M18 6 6 18"/>
                    </svg>
                </button>
            </div>
        </header>
    </div>

    {{-- Mobile Navigation Drawer --}}
    <div class="mobile-nav-backdrop" x-show="open" x-cloak x-transition.opacity @click="close()" aria-hidden="true"></div>
    <nav id="mobile-navigation" class="mobile-nav" x-ref="drawer" x-show="open" x-cloak x-transition @keydown.tab="trap($event)" aria-label="Navigasi seluler">
        <button type="button" class="mobile-nav-close" x-ref="drawerClose" @click="close()" aria-label="Tutup menu navigasi">Tutup menu</button>
        <a href="{{ $homeUrl }}" @click="close()">Beranda</a>
        <a href="{{ route('catalog.index', ['mode' => 'sewa']) }}" @click="close()" class="{{ $isRentalActive ? 'is-active' : '' }}" @if($isRentalActive) aria-current="page" @endif>Katalog Sewa</a>
        <a href="{{ route('catalog.index', ['mode' => 'beli']) }}" @click="close()" class="{{ $isSaleActive ? 'is-active' : '' }}" @if($isSaleActive) aria-current="page" @endif>Katalog Beli</a>
        <a href="{{ $availabilityUrl }}" @click="close()">Cek Ketersediaan</a>
        <a href="{{ $tripUrl }}" @click="close()" @if($isTripActive) aria-current="page" @endif>Rekomendasi</a>
        <a href="{{ $guidesUrl }}" @click="close()" @if($isGuidesActive) aria-current="page" @endif>Panduan</a>
        <a href="{{ $accountUrl }}" @click="close()">{{ auth()->check() ? 'Pesanan Saya' : 'Masuk' }}</a>
        @guest
            <a href="{{ route('register') }}" @click="close()">Daftar Akun</a>
        @endguest
        @if(auth()->check() && auth()->user()->isStaff())<a href="{{ route('admin.dashboard') }}" @click="close()">Admin Console</a>@endif
    </nav>
</div>
