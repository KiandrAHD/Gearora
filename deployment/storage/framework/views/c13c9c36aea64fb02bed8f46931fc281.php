<?php
    $homeUrl = route('home');
    $catalogUrl = route('catalog.index');
    $tripUrl = route('trip-planner.index');
    $guidesUrl = route('guides.index');
    $accountUrl = auth()->check() ? route('customer.dashboard') : route('login');
    $isCatalogIndex = request()->routeIs('catalog.index');
    $activeMode = request()->query('mode', 'sewa');
    $isRentalActive = $isCatalogIndex && $activeMode === 'sewa';
    $isSaleActive = $isCatalogIndex && $activeMode === 'beli';
    $isHome = request()->routeIs('home');
    $cartCount = app(\App\Services\SalesCartService::class)->count();
    $cartUrl = $cartCount > 0 ? route('retail.cart.index') : route('catalog.index', ['mode' => 'beli']);
?>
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
            expanded: true,
            scrolled: false,
            lastY: 0,
            collapseY: 0,
            init() {
                this.lastY = window.scrollY || 0;
                this.scrolled = this.lastY > 60;
            },
            onScroll() {
                const y = window.scrollY || 0;
                this.scrolled = y > 60;
                if (window.innerWidth <= 900) {
                    this.expanded = true;
                    this.lastY = y;
                    return;
                }
                if (this.expanded && y > this.lastY && y > 150) {
                    this.expanded = false;
                    this.collapseY = y;
                } else if (!this.expanded && (y < 40 || (y < this.lastY && (this.collapseY - y > 80)))) {
                    this.expanded = true;
                }
                this.lastY = y;
            },
            expandFromPill(e) {
                if (!this.expanded) {
                    e.preventDefault();
                    this.expanded = true;
                }
            }
        }"
        @scroll.window.passive="onScroll()"
    >
        <header
            class="floating-nav <?php echo e($isHome ? 'is-hero-overlay' : ''); ?>"
            :class="{
                'is-collapsed': !expanded,
                'is-scrolled': scrolled || <?php echo e($isHome ? 'false' : 'true'); ?>

            }"
            @click="expandFromPill($event)"
        >
            
            <a href="<?php echo e($homeUrl); ?>" class="fn-brand" aria-label="GEARORA, kembali ke beranda" @click="if (!expanded) { $event.preventDefault(); expanded = true; } else { $event.stopPropagation(); }">
                <img src="<?php echo e(asset('images/gearora-logo.png')); ?>" width="30" height="30" alt="" class="fn-logo">
                <span class="fn-brand-name">GEARORA</span>
            </a>

            
            <nav class="primary-nav" aria-label="Navigasi utama" :class="{ 'pointer-events-none': !expanded }">
                <a href="<?php echo e(route('catalog.index', ['mode' => 'sewa'])); ?>" @click.stop <?php if($isRentalActive): ?> aria-current="page" <?php endif; ?>>Sewa</a>
                <a href="<?php echo e(route('catalog.index', ['mode' => 'beli'])); ?>" @click.stop <?php if($isSaleActive): ?> aria-current="page" <?php endif; ?>>Beli</a>
                <a href="<?php echo e($tripUrl); ?>" @click.stop <?php if(request()->routeIs('trip-planner.*')): ?> aria-current="page" <?php endif; ?>>Trip Planner</a>
                <a href="<?php echo e($guidesUrl); ?>" @click.stop <?php if(request()->routeIs('guides.*')): ?> aria-current="page" <?php endif; ?>>Panduan</a>
            </nav>

            
            <div class="fn-actions" :class="{ 'pointer-events-none': !expanded }">
                <a class="fn-icon" href="<?php echo e($cartUrl); ?>" @click.stop aria-label="Keranjang, <?php echo e($cartCount); ?> item">
                    <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M3 4h2l2.2 11.2a2 2 0 0 0 2 1.6h8.2a2 2 0 0 0 1.9-1.4L21 8H6"/><circle cx="10" cy="20" r="1"/><circle cx="18" cy="20" r="1"/></svg>
                    <?php if($cartCount > 0): ?><span class="cart-count"><?php echo e($cartCount); ?></span><?php endif; ?>
                </a>
                <a class="fn-account" href="<?php echo e($accountUrl); ?>" @click.stop>
                    <span class="fn-user-dot" aria-hidden="true">
                        <svg viewBox="0 0 24 24"><circle cx="12" cy="8" r="3.2"/><path d="M5.5 20c.7-3.4 2.9-5.2 6.5-5.2s5.8 1.8 6.5 5.2"/></svg>
                    </span>
                    <span><?php echo e(auth()->check() ? 'Akun' : 'Masuk'); ?></span>
                </a>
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

            
            <div class="fn-collapsed-icon" aria-hidden="true">
                <svg viewBox="0 0 24 24"><path d="M4 7h16M4 12h16M4 17h16"/></svg>
            </div>
        </header>
    </div>

    
    <div class="mobile-nav-backdrop" x-show="open" x-cloak x-transition.opacity @click="close()" aria-hidden="true"></div>
    <nav id="mobile-navigation" class="mobile-nav" x-ref="drawer" x-show="open" x-cloak x-transition @keydown.tab="trap($event)" aria-label="Navigasi seluler">
        <button type="button" class="mobile-nav-close" x-ref="drawerClose" @click="close()" aria-label="Tutup menu navigasi">Tutup menu</button>
        <a href="<?php echo e(route('catalog.index', ['mode' => 'sewa'])); ?>" @click="close()" class="<?php echo e($isRentalActive ? 'is-active' : ''); ?>" <?php if($isRentalActive): ?> aria-current="page" <?php endif; ?>>Sewa</a>
        <a href="<?php echo e(route('catalog.index', ['mode' => 'beli'])); ?>" @click="close()" class="<?php echo e($isSaleActive ? 'is-active' : ''); ?>" <?php if($isSaleActive): ?> aria-current="page" <?php endif; ?>>Beli</a>
        <a href="<?php echo e($tripUrl); ?>" @click="close()" <?php if(request()->routeIs('trip-planner.*')): ?> aria-current="page" <?php endif; ?>>Rekomendasi Trip</a>
        <a href="<?php echo e($guidesUrl); ?>" @click="close()" <?php if(request()->routeIs('guides.*')): ?> aria-current="page" <?php endif; ?>>Panduan</a>
        <a href="<?php echo e($accountUrl); ?>" @click="close()"><?php echo e(auth()->check() ? 'Akun Saya' : 'Masuk'); ?></a>
        <?php if(auth()->check() && auth()->user()->isStaff()): ?><a href="<?php echo e(route('admin.dashboard')); ?>" @click="close()">Admin Console</a><?php endif; ?>
    </nav>
</div>
<?php /**PATH D:\Kiandra Gagah\Projek Gabut\Gearora\resources\views/components/partials/site-header.blade.php ENDPATH**/ ?>