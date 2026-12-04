<?php $attributes ??= new \Illuminate\View\ComponentAttributeBag;

$__newAttributes = [];
$__propNames = \Illuminate\View\ComponentAttributeBag::extractPropNames(([
    'images' => [],
    'label' => '',
    'maxVisible' => 3,
    'revealCount' => 2,
    'href' => null,
]));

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

foreach (array_filter(([
    'images' => [],
    'label' => '',
    'maxVisible' => 3,
    'revealCount' => 2,
    'href' => null,
]), 'is_string', ARRAY_FILTER_USE_KEY) as $__key => $__value) {
    $$__key = $$__key ?? $__value;
}

$__defined_vars = get_defined_vars();

foreach ($attributes->all() as $__key => $__value) {
    if (array_key_exists($__key, $__defined_vars)) unset($$__key);
}

unset($__defined_vars, $__key, $__value); ?>
<?php
    $allImages = array_values($images);
    $rendered = array_slice($allImages, 0, $maxVisible + $revealCount);
    $overflow = max(0, count($allImages) - $maxVisible - $revealCount);
    $slots = $overflow > 0 ? [...$rendered, null] : $rendered;
    $total = count($slots);

    $px = 34;
    $gap = 8;
    $peekPx = (int) round($px * 0.34);
    $collapsedW = $px + (max(0, min($maxVisible, $total) - 1) * $peekPx);
    $spreadW = ($total * $px) + (max(0, $total - 1) * $gap);

    $restRot = [-14, -7, -2, 5, 11, -9, 3, -5];
    $hoverRot = [-8, -4, -1, 2, 6, -6, 2, -3];
?>

<<?php echo e($href ? 'a' : 'div'); ?>

    <?php if($href): ?> href="<?php echo e($href); ?>" <?php endif; ?>
    class="ib-pill"
    x-data="{ hovered: false }"
    @mouseenter="hovered = true"
    @mouseleave="hovered = false"
    @focusin="hovered = true"
    @focusout="hovered = false"
    :class="{ 'is-hovered': hovered }"
>
    <span
        class="ib-strip"
        style="--ib-collapsed-w: <?php echo e($collapsedW); ?>px; --ib-spread-w: <?php echo e($spreadW); ?>px; height: <?php echo e($px + 6); ?>px;"
    >
        <?php $__currentLoopData = $slots; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $i => $slot): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
            <?php
                $isHidden = $i >= $maxVisible && $slot !== null;
                $isOverflow = $slot === null;

                $collapsedX = $i >= $maxVisible ? (($maxVisible - 1) * $peekPx) : ($i * $peekPx);
                $spreadX = $i * ($px + $gap);

                $mid = ($total - 1) / 2;
                $t = $total > 1 ? (($i - $mid) / $mid) : 0;
                $arcY = round($t * $t * ($px * 0.2), 1);

                $rRot = $restRot[$i] ?? 0;
                $hRot = $hoverRot[$i] ?? 0;
                $zRest = $total - $i;
                $zHover = $i + 1;
                $delay = $isHidden ? (($i - $maxVisible) * 60) : 0;
            ?>
            <span
                class="ib-card <?php echo e($isOverflow ? 'ib-card--overflow' : ''); ?> <?php echo e($isHidden ? 'ib-card--hidden' : ''); ?>"
                style="
                    width: <?php echo e($px); ?>px;
                    height: <?php echo e($px); ?>px;
                    --ib-cx: <?php echo e($collapsedX); ?>px;
                    --ib-sx: <?php echo e($spreadX); ?>px;
                    --ib-sy: <?php echo e($arcY); ?>px;
                    --ib-cr: <?php echo e($rRot); ?>deg;
                    --ib-hr: <?php echo e($hRot); ?>deg;
                    --ib-zr: <?php echo e($zRest); ?>;
                    --ib-zh: <?php echo e($zHover); ?>;
                    --ib-delay: <?php echo e($delay); ?>ms;
                "
            >
                <?php if($isOverflow): ?>
                    <span class="ib-overflow-count">+<?php echo e($overflow); ?></span>
                <?php else: ?>
                    <img src="<?php echo e($slot['src']); ?>" alt="<?php echo e($slot['alt'] ?? ''); ?>" width="<?php echo e($px); ?>" height="<?php echo e($px); ?>" draggable="false">
                <?php endif; ?>
            </span>
        <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
    </span>

    <?php if($label): ?>
        <span class="ib-label"><?php echo e($label); ?></span>
    <?php endif; ?>
</<?php echo e($href ? 'a' : 'div'); ?>>
<?php /**PATH D:\Kiandra Gagah\Projek Gabut\Gearora\resources\views/components/partials/images-badge.blade.php ENDPATH**/ ?>