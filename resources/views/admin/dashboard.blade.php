@php
    $user = auth()->user();
    $role = 'admin';
    if ($user) {
        if ($user->hasRole(\App\Enums\RoleName::Owner)) {
            $role = 'owner';
        } elseif ($user->hasRole(\App\Enums\RoleName::WarehouseStaff)) {
            $role = 'gudang';
        }
    }
@endphp
@include('prototype-app', ['initialPage' => $role, 'initialRole' => $role])
