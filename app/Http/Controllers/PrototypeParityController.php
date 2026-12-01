<?php

namespace App\Http\Controllers;

use App\Enums\ProductStatus;
use App\Enums\RoleName;
use App\Models\Product;
use Illuminate\Http\Request;
use Illuminate\View\View;

class PrototypeParityController extends Controller
{
    public function show(Request $request, string $initialPage = 'beranda', ?string $initialRole = null): View
    {
        $user = $request->user();

        if ($initialRole === null) {
            if ($user) {
                if ($user->hasRole(RoleName::Owner)) {
                    $initialRole = 'owner';
                } elseif ($user->hasRole(RoleName::WarehouseStaff)) {
                    $initialRole = 'gudang';
                } elseif ($user->isStaff()) {
                    $initialRole = 'admin';
                } else {
                    $initialRole = 'customer';
                }
            } else {
                $initialRole = (string) $request->session()->get('gearora_proto_role', 'guest');
            }
        }

        if (in_array($initialPage, ['admin', 'gudang', 'owner'], true)) {
            $initialRole = $initialPage;
        } elseif (in_array($initialPage, ['form-pemesanan', 'pesanan-saya', 'detail-pesanan', 'profil'], true) && $initialRole === 'guest') {
            $initialRole = 'customer';
        }

        $productId = (int) $request->query('product_id', 3);

        // Provide active database products as supplementary metadata while keeping the 6 signature curated products
        $dbProductsCount = 0;
        try {
            $dbProductsCount = Product::query()->where('status', ProductStatus::Active->value)->count();
        } catch (\Throwable) {
            $dbProductsCount = 0;
        }

        return view('prototype-app', [
            'initialPage' => $initialPage,
            'initialRole' => $initialRole,
            'initialProductId' => $productId > 0 ? $productId : 3,
            'authUserName' => $user?->name ?? 'Heikmatiar R.',
            'authUserEmail' => $user?->email ?? '541251139@student.smktelkom-pwt.sch.id',
            'dbProductsCount' => $dbProductsCount,
        ]);
    }
}
