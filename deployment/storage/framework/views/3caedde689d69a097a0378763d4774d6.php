<?php if (isset($component)) { $__componentOriginal23a33f287873b564aaf305a1526eada4 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal23a33f287873b564aaf305a1526eada4 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.layout','data' => ['title' => 'Gear Up. Explore More.']] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('layout'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['title' => 'Gear Up. Explore More.']); ?>
    
    <section class="hero-cinema" id="tentang">
        <div class="hero-cinema-bg" style="background-image: url('<?php echo e(asset('images/editorial/hero-mountain.jpg')); ?>')" aria-hidden="true"></div>
        <div class="hero-cinema-scrim" aria-hidden="true"></div>

        <div class="page-container hero-cinema-inner">
            <div class="hero-cinema-copy">
                <div class="mb-5">
                    <?php if (isset($component)) { $__componentOriginal1b4f0c24fc90c043158b32be23e918ac = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal1b4f0c24fc90c043158b32be23e918ac = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.partials.images-badge','data' => ['label' => 'Gear terinspeksi · Siap untuk setiap medan','href' => route('catalog.index', ['mode' => 'sewa']),'images' => [
                            ['src' => asset('images/editorial/story-trail.jpg'), 'alt' => 'Jalur pendakian'],
                            ['src' => asset('images/editorial/story-lake.jpg'), 'alt' => 'Danau pegunungan'],
                            ['src' => asset('images/editorial/story-forest.jpg'), 'alt' => 'Hutan pinus'],
                            ['src' => asset('images/editorial/story-group.jpg'), 'alt' => 'Petualangan tim'],
                            ['src' => asset('images/editorial/story-chill.jpg'), 'alt' => 'Istirahat di puncak'],
                            ['src' => asset('images/editorial/trip-banner.jpg'), 'alt' => 'Camping alpine'],
                        ]]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('partials.images-badge'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['label' => 'Gear terinspeksi · Siap untuk setiap medan','href' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute(route('catalog.index', ['mode' => 'sewa'])),'images' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute([
                            ['src' => asset('images/editorial/story-trail.jpg'), 'alt' => 'Jalur pendakian'],
                            ['src' => asset('images/editorial/story-lake.jpg'), 'alt' => 'Danau pegunungan'],
                            ['src' => asset('images/editorial/story-forest.jpg'), 'alt' => 'Hutan pinus'],
                            ['src' => asset('images/editorial/story-group.jpg'), 'alt' => 'Petualangan tim'],
                            ['src' => asset('images/editorial/story-chill.jpg'), 'alt' => 'Istirahat di puncak'],
                            ['src' => asset('images/editorial/trip-banner.jpg'), 'alt' => 'Camping alpine'],
                        ])]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal1b4f0c24fc90c043158b32be23e918ac)): ?>
<?php $attributes = $__attributesOriginal1b4f0c24fc90c043158b32be23e918ac; ?>
<?php unset($__attributesOriginal1b4f0c24fc90c043158b32be23e918ac); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal1b4f0c24fc90c043158b32be23e918ac)): ?>
<?php $component = $__componentOriginal1b4f0c24fc90c043158b32be23e918ac; ?>
<?php unset($__componentOriginal1b4f0c24fc90c043158b32be23e918ac); ?>
<?php endif; ?>
                </div>

                <h1>Lebih dekat dengan alam.<br>Lebih siap bertualang.</h1>

                <p class="hero-cinema-desc">
                    Sewa atau beli perlengkapan outdoor terkurasi. Bersih, terawat, dan siap menemani cerita perjalananmu dari lembah hingga puncak.
                </p>

                <div class="hero-cinema-actions">
                    <a class="btn-hero-white" href="<?php echo e(route('catalog.index', ['mode' => 'sewa'])); ?>">
                        Mulai Sewa Gear <span aria-hidden="true">→</span>
                    </a>
                    <a class="btn-glass" href="<?php echo e(route('trip-planner.index')); ?>">
                        Bantu Pilihkan Gear <span aria-hidden="true">↗</span>
                    </a>
                </div>
            </div>
        </div>

        
        <div class="page-container hero-search-wrap">
            <form class="hero-search-bar" action="<?php echo e(route('catalog.index')); ?>" method="get">
                <label class="search-field">
                    <svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="10.8" cy="10.8" r="6.7"/><path d="m16 16 4.5 4.5"/></svg>
                    <span>
                        <small>Mau cari gear apa?</small>
                        <input name="q" type="search" placeholder="Tenda, carrier, jaket, kompor...">
                    </span>
                </label>

                <label class="search-field date-field">
                    <svg viewBox="0 0 24 24" aria-hidden="true"><rect x="3" y="5" width="18" height="16" rx="2"/><path d="M16 3v4M8 3v4M3 10h18"/></svg>
                    <span>
                        <small>Tanggal mulai petualangan</small>
                        <input type="date" name="start_date" aria-label="Tanggal mulai">
                    </span>
                </label>

                <button class="search-submit" type="submit">Cari Gear</button>
            </form>
        </div>
    </section>

    
    <section class="page-container value-strip" aria-label="Keunggulan GEARORA">
        <div class="value-item">
            <span class="value-icon" aria-hidden="true">
                <svg viewBox="0 0 24 24"><path d="M12 3 4.5 6v5c0 5 3.2 8.3 7.5 10 4.3-1.7 7.5-5 7.5-10V6L12 3Z"/><path d="m8.5 12 2.3 2.3 4.8-5"/></svg>
            </span>
            <div>
                <strong>Gear Terinspeksi</strong>
                <small>Dicek fungsi &amp; kebersihan sebelum serah terima.</small>
            </div>
        </div>
        <div class="value-item">
            <span class="value-icon" aria-hidden="true">
                <svg viewBox="0 0 24 24"><rect x="3" y="5" width="18" height="16" rx="2"/><path d="M16 3v4M8 3v4M3 10h18"/></svg>
            </span>
            <div>
                <strong>Cek Stok Real-Time</strong>
                <small>Ketersediaan unit akurat sesuai tanggal trip.</small>
            </div>
        </div>
        <div class="value-item">
            <span class="value-icon" aria-hidden="true">
                <svg viewBox="0 0 24 24"><path d="M12 21s-6.5-4.8-6.5-10.5a6.5 6.5 0 1 1 13 0C18.5 16.2 12 21 12 21Z"/><circle cx="12" cy="10.5" r="2.2"/></svg>
            </span>
            <div>
                <strong>Self Pickup Praktis</strong>
                <small>Ambil &amp; kembalikan gear langsung di satu titik.</small>
            </div>
        </div>
        <div class="value-item">
            <span class="value-icon" aria-hidden="true">
                <svg viewBox="0 0 24 24"><path d="m12 3 2.7 5.5 6.1.9-4.4 4.3 1 6.1-5.4-2.9-5.4 2.9 1-6.1-4.4-4.3 6.1-.9L12 3Z"/></svg>
            </span>
            <div>
                <strong>Panduan &amp; Trip Planner</strong>
                <small>Rekomendasi paket gear otomatis sesuai medan.</small>
            </div>
        </div>
    </section>

    
    <section class="page-container section-block categories-section">
        <div class="section-heading">
            <div>
                <p class="eyebrow">EXPLORE THE GEAR</p>
                <h2>Mulai dari kebutuhanmu.</h2>
                <p class="folder-hint">Klik folder kategori untuk mengintip isi alat, atau tekan tombol panah untuk melihat seluruh koleksi.</p>
            </div>
            <a class="text-link" href="<?php echo e(route('catalog.index')); ?>">Lihat semua kategori <span aria-hidden="true">→</span></a>
        </div>
        <div class="folder-grid">
            <?php $__empty_1 = true; $__currentLoopData = $categories; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $category): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); $__empty_1 = false; ?>
                <?php if (isset($component)) { $__componentOriginalccb42475822f350d030e2926fed16cee = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginalccb42475822f350d030e2926fed16cee = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.partials.glass-folder','data' => ['category' => $category,'index' => $loop->index]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('partials.glass-folder'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['category' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute($category),'index' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute($loop->index)]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginalccb42475822f350d030e2926fed16cee)): ?>
<?php $attributes = $__attributesOriginalccb42475822f350d030e2926fed16cee; ?>
<?php unset($__attributesOriginalccb42475822f350d030e2926fed16cee); ?>
<?php endif; ?>
<?php if (isset($__componentOriginalccb42475822f350d030e2926fed16cee)): ?>
<?php $component = $__componentOriginalccb42475822f350d030e2926fed16cee; ?>
<?php unset($__componentOriginalccb42475822f350d030e2926fed16cee); ?>
<?php endif; ?>
            <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); if ($__empty_1): ?>
                <p class="empty-note">Kategori gear akan tampil di sini.</p>
            <?php endif; ?>
        </div>
    </section>

    
    <section class="featured-section">
        <div class="page-container section-block">
            <div class="section-heading">
                <div>
                    <p class="eyebrow">MOST LOVED</p>
                    <h2>Gear favorit petualang.</h2>
                    <p class="folder-hint">Klik kartu untuk melihat opsi sewa &amp; beli, atau tekan panah untuk membuka detail produk.</p>
                </div>
                <a class="text-link" href="<?php echo e(route('catalog.index')); ?>">Jelajahi katalog <span aria-hidden="true">→</span></a>
            </div>
            <div class="folder-grid">
                <?php $__empty_1 = true; $__currentLoopData = $featuredProducts; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $product): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); $__empty_1 = false; ?>
                    <?php if (isset($component)) { $__componentOriginal162c698b2e0b5d81d36e9a7c58c64cdc = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginal162c698b2e0b5d81d36e9a7c58c64cdc = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.partials.glass-folder-product','data' => ['product' => $product,'index' => $loop->index]] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('partials.glass-folder-product'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes(['product' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute($product),'index' => \Illuminate\View\Compilers\BladeCompiler::sanitizeComponentAttribute($loop->index)]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal162c698b2e0b5d81d36e9a7c58c64cdc)): ?>
<?php $attributes = $__attributesOriginal162c698b2e0b5d81d36e9a7c58c64cdc; ?>
<?php unset($__attributesOriginal162c698b2e0b5d81d36e9a7c58c64cdc); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal162c698b2e0b5d81d36e9a7c58c64cdc)): ?>
<?php $component = $__componentOriginal162c698b2e0b5d81d36e9a7c58c64cdc; ?>
<?php unset($__componentOriginal162c698b2e0b5d81d36e9a7c58c64cdc); ?>
<?php endif; ?>
                <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); if ($__empty_1): ?>
                    <p class="empty-note">Produk unggulan akan tampil setelah katalog tersedia.</p>
                <?php endif; ?>
            </div>
        </div>
    </section>

    
    <section class="page-container adventure-showcase">
        <div class="showcase-left">
            <p class="eyebrow">RENT WITH CONFIDENCE</p>
            <h2>Petualangan hebat dimulai dari persiapan yang tenang.</h2>
            <p class="showcase-lead">Tidak perlu beli semua perlengkapan mahal hanya untuk satu kali pendakian. Sewa yang kamu butuh, atau miliki gear andalanmu selamanya.</p>

            <div class="step-list">
                <article class="step-item">
                    <span class="step-num">01</span>
                    <div>
                        <h3>Pilih gear sesuai medan</h3>
                        <p>Filter berdasarkan kategori atau gunakan Trip Planner kami.</p>
                    </div>
                </article>
                <article class="step-item">
                    <span class="step-num">02</span>
                    <div>
                        <h3>Tentukan tanggal perjalanan</h3>
                        <p>Sistem mengecek ketersediaan unit secara otomatis tanpa bentrok.</p>
                    </div>
                </article>
                <article class="step-item">
                    <span class="step-num">03</span>
                    <div>
                        <h3>Ambil &amp; jelajahi alam</h3>
                        <p>Gear siap pakai di lokasi pickup, kembalikan setelah trip selesai.</p>
                    </div>
                </article>
            </div>

            <div class="showcase-actions">
                <a class="btn-primary" href="<?php echo e(route('catalog.index', ['mode' => 'sewa'])); ?>">Jelajahi Katalog Sewa <span aria-hidden="true">→</span></a>
                <a class="text-link" href="<?php echo e(route('guides.index')); ?>">Baca panduan outdoor <span aria-hidden="true">↗</span></a>
            </div>
        </div>

        <div class="showcase-bento" aria-label="Galeri petualangan GEARORA">
            <figure class="bento-card bento-tall">
                <img src="<?php echo e(asset('images/editorial/story-trail.jpg')); ?>" alt="Pendaki berjalan di jalur pegunungan menuju puncak" loading="lazy">
                <figcaption>Alpine Trail · Siap mendaki</figcaption>
            </figure>
            <figure class="bento-card">
                <img src="<?php echo e(asset('images/editorial/story-lake.jpg')); ?>" alt="Petualang memandang danau pegunungan" loading="lazy">
                <figcaption>Camp &amp; Views</figcaption>
            </figure>
            <figure class="bento-card">
                <img src="<?php echo e(asset('images/editorial/story-forest.jpg')); ?>" alt="Menjelajah hutan pinus berkabut" loading="lazy">
                <figcaption>Forest Mist</figcaption>
            </figure>
        </div>
    </section>

    
    <section class="page-container trip-cinema-wrap">
        <div class="trip-cinema-banner">
            <div class="trip-cinema-bg" style="background-image: url('<?php echo e(asset('images/editorial/trip-banner.jpg')); ?>')" aria-hidden="true"></div>
            <div class="trip-cinema-scrim" aria-hidden="true"></div>
            <div class="trip-cinema-copy">
                <p class="eyebrow">GEARORA TRIP PLANNER</p>
                <h2>Bingung harus bawa apa untuk trip berikutnya?</h2>
                <p>Ceritakan destinasi, durasi, dan tingkat pengalamanmu. Dapatkan daftar rekomendasi perlengkapan yang pas dan langsung bisa dipesan.</p>
                <a class="btn-trail" href="<?php echo e(route('trip-planner.index')); ?>">Buat Rekomendasi Trip <span aria-hidden="true">→</span></a>
            </div>
        </div>
    </section>
 <?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginal23a33f287873b564aaf305a1526eada4)): ?>
<?php $attributes = $__attributesOriginal23a33f287873b564aaf305a1526eada4; ?>
<?php unset($__attributesOriginal23a33f287873b564aaf305a1526eada4); ?>
<?php endif; ?>
<?php if (isset($__componentOriginal23a33f287873b564aaf305a1526eada4)): ?>
<?php $component = $__componentOriginal23a33f287873b564aaf305a1526eada4; ?>
<?php unset($__componentOriginal23a33f287873b564aaf305a1526eada4); ?>
<?php endif; ?><?php /**PATH D:\Kiandra Gagah\Projek Gabut\Gearora\resources\views/home.blade.php ENDPATH**/ ?>