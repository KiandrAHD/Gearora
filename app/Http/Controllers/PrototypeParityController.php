<?php

namespace App\Http\Controllers;

use App\Services\WebFiksDatabaseService;
use Illuminate\Http\Request;
use Illuminate\View\View;

class PrototypeParityController extends Controller
{
    public function show(
        Request $request,
        WebFiksDatabaseService $webFiksDb,
        string $initialPage = 'beranda',
        ?string $initialRole = null,
    ): View {
        $liveDbState = null;
        $user = null;

        try {
            $webFiksDb->ensureInitialized();
            $user = $webFiksDb->resolveUserFromSession($request, false);
            $liveDbState = $webFiksDb->buildLiveState($user);
        } catch (\Throwable) {
            $liveDbState = null;
            $user = null;
        }

        if ($initialRole === null) {
            if ($user) {
                $initialRole = $webFiksDb->uiRoleFor((string) $user->role);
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

        return view('prototype-app', [
            'initialPage' => $initialPage,
            'initialRole' => $initialRole,
            'initialProductId' => $productId > 0 ? $productId : 3,
            'authUserName' => $user?->nama_lengkap ?? 'Heikmatiar R.',
            'authUserEmail' => $user?->email ?? '541251139@student.smktelkom-pwt.sch.id',
            'dbProductsCount' => count($liveDbState['products'] ?? []),
            'liveDbState' => $liveDbState,
        ]);
    }
}
