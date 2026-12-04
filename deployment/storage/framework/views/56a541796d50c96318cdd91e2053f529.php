<?php $attributes ??= new \Illuminate\View\ComponentAttributeBag;

$__newAttributes = [];
$__propNames = \Illuminate\View\ComponentAttributeBag::extractPropNames((['product', 'index' => 0]));

foreach ($attributes->all() as $__key => $__value) {
    if (in_array($__key, $__propNames)) {
        $$__key = $$__key ?? $__value;
    } else {
        $__newAttributes[$__key] = $__value;
    }
}

$attributes = new \Illuminate\View\ComponentAttributeBag($__newAttributes);

unset($__propNames);
unset($__newAttributes);

foreach (array_filter((['product', 'index' => 0]), 'is_string', ARRAY_FILTER_USE_KEY) as $__key => $__value) {
    $$__key = $$__key ?? $__value;
}

$__defined_vars = get_defined_vars();

foreach ($attributes->all() as $__key => $__value) {
    if (array_key_exists($__key, $__defined_vars)) unset($$__key);
}

unset($__defined_vars, $__key, $__value); ?>
<?php
    $variant = $product->variants->first();
    $rentalPrice = $variant?->effectiveRentalPrice() ?? $product->rental_price_per_day;
    $salePrice = $variant?->effectiveSalePrice() ?? $product->sale_price;
    $imagePath = $product->displayImagePath();
    $imageUrl = $imagePath ? media_url($imagePath) : asset('images/editorial/story-forest.jpg');
    $productUrl = route('catalog.show', $product);
    $uid = 'gfp-' . $product->id;

    $backPath = 'M0 56A22 22 0 0 1 22 34L146 34C170 34 172 0 198 0L318 0A22 22 0 0 1 340 22L340 250A22 22 0 0 1 318 272L22 272A22 22 0 0 1 0 250Z';
    $frontPath = 'M0 22A22 22 0 0 1 22 0L118 0C144 0 146 32 172 32L318 32A22 22 0 0 1 340 54L340 176A22 22 0 0 1 318 198L22 198A22 22 0 0 1 0 176Z';

    $metaLine = $rentalPrice
        ? rupiah($rentalPrice) . ' / hari'
        : ($salePrice ? rupiah($salePrice) . ' / unit' : 'Lihat detail');

    $sheets = [
        [
            'name' => $product->category?->name ?? 'Outdoor',
            'meta' => 'Terinspeksi',
            'image' => null,
        ],
    ];
    if ($product->supportsSale() && $salePrice) {
        $sheets[] = [
            'name' => 'Beli Unit Baru',
            'meta' => rupiah($salePrice),
            'image' => $imageUrl,
        ];
    }
    if ($product->supportsRental() && $rentalPrice) {
        $sheets[] = [
            'name' => 'Sewa Harian',
            'meta' => rupiah($rentalPrice) . '/hr',
            'image' => $imageUrl,
        ];
    }
?>

<div
    class="gf-root"
    data-tone="light"
    data-place="bottom-left"
    data-entered="true"
    x-data="{
        open: false,
        raf: 0,
        px: 0,
        py: 0,
        onMove(e) {
            if (e.pointerType === 'touch') return;
            const r = this.$el.getBoundingClientRect();
            this.px = ((e.clientX - r.left) / r.width) * 2 - 1;
            this.py = ((e.clientY - r.top) / r.height) * 2 - 1;
            if (!this.raf) {
                this.raf = requestAnimationFrame(() => {
                    this.raf = 0;
                    this.$el.style.setProperty('--gf-px', this.px.toFixed(3));
                    this.$el.style.setProperty('--gf-py', this.py.toFixed(3));
                });
            }
        },
        onLeave() {
            this.px = 0;
            this.py = 0;
            this.$el.style.setProperty('--gf-px', '0');
            this.$el.style.setProperty('--gf-py', '0');
        }
    }"
    :data-open="open ? 'true' : null"
    @pointermove="onMove($event)"
    @pointerleave="onLeave()"
    @click.outside="open = false"
    @keydown.escape.window="open = false"
>
    <div class="gf-stage">
        <div class="gf-tilt">
            <div class="gf-shadow" aria-hidden="true"></div>

            
            <div class="gf-back" style="clip-path: path('<?php echo e($backPath); ?>');" aria-hidden="true">
                <img class="gf-art" src="<?php echo e($imageUrl); ?>" alt="" width="364" height="296" loading="lazy" draggable="false">
                <div class="gf-back-sheen"></div>
            </div>
            <svg class="gf-rim gf-back-rim" viewBox="0 0 340 272" aria-hidden="true">
                <path d="<?php echo e($backPath); ?>" />
            </svg>

            
            <div class="gf-files" role="list" aria-label="Opsi <?php echo e($product->name); ?>" :inert="!open">
                <?php $__currentLoopData = $sheets; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $v => $sheet): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                    <?php
                        $totalVisible = count($sheets);
                        $slot = $totalVisible <= 1 ? 0 : ($v / ($totalVisible - 1)) * 2 - 1;
                        $depth = $totalVisible - 1 - $v;
                        $jx = (($v % 2 === 0 ? 1 : -1) * (2.5 + $v)) . 'px';
                        $jr = (($v - 1) * 1.6) . 'deg';
                    ?>
                    <div role="listitem" class="gf-sheet-slot">
                        <a
                            href="<?php echo e($productUrl); ?>"
                            class="gf-sheet <?php echo e($sheet['image'] ? 'gf-sheet--art' : 'gf-sheet--paper'); ?>"
                            style="--gf-slot: <?php echo e($slot); ?>; --gf-depth: <?php echo e($depth); ?>; --gf-jx: <?php echo e($jx); ?>; --gf-jr: <?php echo e($jr); ?>; z-index: <?php echo e($v + 1); ?>;"
                        >
                            <?php if($sheet['image']): ?>
                                <img class="gf-sheet-art" src="<?php echo e($sheet['image']); ?>" alt="<?php echo e($product->name); ?>" width="272" height="184" loading="lazy" draggable="false">
                            <?php else: ?>
                                <span class="gf-lines" aria-hidden="true">
                                    <i style="width: 86%"></i>
                                    <i style="width: 92%"></i>
                                    <i style="width: 64%"></i>
                                    <i style="width: 88%"></i>
                                    <i style="width: 42%"></i>
                                </span>
                            <?php endif; ?>
                            <span class="gf-sheet-head">
                                <span class="gf-sheet-name"><?php echo e($sheet['name']); ?></span>
                                <span class="gf-sheet-meta"><?php echo e($sheet['meta']); ?></span>
                            </span>
                        </a>
                    </div>
                <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
            </div>

            
            <div class="gf-front" style="clip-path: path('<?php echo e($frontPath); ?>')">
                <div class="gf-tint" aria-hidden="true"></div>
                <div class="gf-spec" aria-hidden="true"></div>
                <svg class="gf-rim gf-front-rim" viewBox="0 0 340 198" aria-hidden="true">
                    <defs>
                        <linearGradient id="<?php echo e($uid); ?>-rim" x1="0" y1="0" x2="0" y2="1">
                            <stop offset="0" stop-color="#fff" stop-opacity="0.95" />
                            <stop offset="0.35" stop-color="#fff" stop-opacity="0.35" />
                            <stop offset="1" stop-color="#fff" stop-opacity="0.12" />
                        </linearGradient>
                    </defs>
                    <path d="<?php echo e($frontPath); ?>" stroke="url(#<?php echo e($uid); ?>-rim)" />
                </svg>

                <button
                    type="button"
                    class="gf-hit"
                    :aria-expanded="open.toString()"
                    aria-label="Buka kartu <?php echo e($product->name); ?>, <?php echo e($metaLine); ?>"
                    @click="open = !open"
                ></button>

                <div class="gf-label">
                    <span class="gf-title"><?php echo e($product->name); ?></span>
                    <span class="gf-meta"><?php echo e($metaLine); ?></span>
                </div>
            </div>

            
            <a
                href="<?php echo e($productUrl); ?>"
                class="gf-key gf-key--add"
                title="Lihat detail <?php echo e($product->name); ?>"
                aria-label="Lihat detail <?php echo e($product->name); ?>"
            >
                <svg class="gf-glyph gf-glyph--arrow" viewBox="0 0 24 24" aria-hidden="true">
                    <path d="M5 12h14M13 6l6 6-6 6" />
                </svg>
            </a>
        </div>
    </div>
</div>
<?php /**PATH D:\Kiandra Gagah\Projek Gabut\Gearora\resources\views/components/partials/glass-folder-product.blade.php ENDPATH**/ ?>