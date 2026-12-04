<?php $attributes ??= new \Illuminate\View\ComponentAttributeBag;

$__newAttributes = [];
$__propNames = \Illuminate\View\ComponentAttributeBag::extractPropNames((['title' => '', 'description' => null]));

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

foreach (array_filter((['title' => '', 'description' => null]), 'is_string', ARRAY_FILTER_USE_KEY) as $__key => $__value) {
    $$__key = $$__key ?? $__value;
}

$__defined_vars = get_defined_vars();

foreach ($attributes->all() as $__key => $__value) {
    if (array_key_exists($__key, $__defined_vars)) unset($$__key);
}

unset($__defined_vars, $__key, $__value); ?>
<!doctype html>
<html lang="id">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="description" content="<?php echo e($description ?: 'GEARORA — Gear Up. Explore More. Rental dan perlengkapan outdoor.'); ?>">
    <link rel="icon" type="image/png" href="<?php echo e(asset('favicon.png')); ?>">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Plus+Jakarta+Sans:wght@500;600;700;800&display=swap" rel="stylesheet">
    <?php if($title): ?><meta property="og:title" content="<?php echo e($title); ?>"><?php endif; ?>
    <title><?php echo e($title ? $title.' — ' : ''); ?>GEARORA</title>
    <?php echo app('Illuminate\Foundation\Vite')(['resources/css/app.css', 'resources/js/app.js']); ?>
</head>
<body class="flex min-h-screen flex-col <?php echo e(request()->routeIs('home') ? 'is-home' : 'has-floating-nav'); ?>">
    <a href="#main-content" class="sr-only focus:not-sr-only focus:fixed focus:left-4 focus:top-4 focus:z-50 focus:bg-white focus:px-4 focus:py-3 focus:text-navy">
        Lewati ke konten utama
    </a>

    <?php if (isset($component)) { $__componentOriginalb6c5e29d942864b4cf96fab3c747f944 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginalb6c5e29d942864b4cf96fab3c747f944 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.partials.site-header','data' => []] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('partials.site-header'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes([]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginalb6c5e29d942864b4cf96fab3c747f944)): ?>
<?php $attributes = $__attributesOriginalb6c5e29d942864b4cf96fab3c747f944; ?>
<?php unset($__attributesOriginalb6c5e29d942864b4cf96fab3c747f944); ?>
<?php endif; ?>
<?php if (isset($__componentOriginalb6c5e29d942864b4cf96fab3c747f944)): ?>
<?php $component = $__componentOriginalb6c5e29d942864b4cf96fab3c747f944; ?>
<?php unset($__componentOriginalb6c5e29d942864b4cf96fab3c747f944); ?>
<?php endif; ?>

    <main id="main-content" class="flex-1"><?php echo e($slot); ?></main>

    <?php if (isset($component)) { $__componentOriginalb48cbc3cd3b4faae3a135ae956607588 = $component; } ?>
<?php if (isset($attributes)) { $__attributesOriginalb48cbc3cd3b4faae3a135ae956607588 = $attributes; } ?>
<?php $component = Illuminate\View\AnonymousComponent::resolve(['view' => 'components.partials.site-footer','data' => []] + (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag ? $attributes->all() : [])); ?>
<?php $component->withName('partials.site-footer'); ?>
<?php if ($component->shouldRender()): ?>
<?php $__env->startComponent($component->resolveView(), $component->data()); ?>
<?php if (isset($attributes) && $attributes instanceof Illuminate\View\ComponentAttributeBag): ?>
<?php $attributes = $attributes->except(\Illuminate\View\AnonymousComponent::ignoredParameterNames()); ?>
<?php endif; ?>
<?php $component->withAttributes([]); ?>
<?php echo $__env->renderComponent(); ?>
<?php endif; ?>
<?php if (isset($__attributesOriginalb48cbc3cd3b4faae3a135ae956607588)): ?>
<?php $attributes = $__attributesOriginalb48cbc3cd3b4faae3a135ae956607588; ?>
<?php unset($__attributesOriginalb48cbc3cd3b4faae3a135ae956607588); ?>
<?php endif; ?>
<?php if (isset($__componentOriginalb48cbc3cd3b4faae3a135ae956607588)): ?>
<?php $component = $__componentOriginalb48cbc3cd3b4faae3a135ae956607588; ?>
<?php unset($__componentOriginalb48cbc3cd3b4faae3a135ae956607588); ?>
<?php endif; ?>
</body>
</html><?php /**PATH D:\Kiandra Gagah\Projek Gabut\Gearora\resources\views/components/layouts/public.blade.php ENDPATH**/ ?>