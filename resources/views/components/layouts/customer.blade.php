@props(['title' => 'Akun', 'active' => 'dashboard'])
@php
    $user = auth()->user();
    $accountNav = [
        'dashboard' => ['label' => 'Ringkasan akun', 'url' => route('customer.dashboard'), 'icon' => 'grid'],
        'orders' => ['label' => 'Sewa saya', 'url' => route('customer.orders.index'), 'icon' => 'box'],
        'sales' => ['label' => 'Pembelian saya', 'url' => route('customer.sales.index'), 'icon' => 'bag'],
        'profile' => ['label' => 'Profil & keamanan', 'url' => route('customer.profile.edit'), 'icon' => 'user'],
    ];
@endphp
<x-layouts.public :title="$title">
    <section class="pt-[108px] pb-20 px-4 md:px-10 max-w-6xl mx-auto">
        {{-- Editorial Customer Header + Pill Tabs (Persis Prototype Bagian 8, 9 & 12) --}}
        <div class="flex flex-col lg:flex-row lg:items-end justify-between gap-5 mb-8 pb-5 border-b border-[#D9C9B2]">
            <div>
                <span class="text-xs uppercase tracking-widest text-[#6B7F5B] font-medium">Akun Pelanggan · {{ $user?->name }}</span>
                <h1 class="font-display font-bold text-3xl text-[#2E3A2F] mt-1">{{ $title }}</h1>
                <p class="text-xs sm:text-sm text-[#2E3A2F]/70 mt-1">
                    Halo, <strong>{{ $user?->name }}</strong> ({{ $user?->email }}). Pantau pesanan sewa, jaminan awal 50%, pembelian, dan data akunmu di satu tempat.
                </p>
            </div>

            <div class="flex flex-wrap items-center gap-2">
                <nav class="account-nav inline-flex flex-wrap p-1 rounded-full bg-white border border-[#D9C9B2]" aria-label="Navigasi akun">
                    @foreach ($accountNav as $key => $item)
                        <a
                            href="{{ $item['url'] }}"
                            @if ($active === $key) aria-current="page" @endif
                            class="px-4 py-1.5 rounded-full text-xs font-medium transition {{ $active === $key ? 'bg-[#2E3A2F] text-[#F8F6EE]' : 'text-[#2E3A2F]/70 hover:text-[#2E3A2F]' }}"
                        >
                            {{ $item['label'] }}
                        </a>
                    @endforeach
                </nav>
                <form method="post" action="{{ route('logout') }}" class="account-logout">
                    @csrf
                    <button class="px-3.5 py-1.5 rounded-full bg-white border border-[#D9C9B2] text-xs font-medium text-[#C96F4F] hover:bg-[#C96F4F] hover:text-white transition cursor-pointer" type="submit">
                        Keluar
                    </button>
                </form>
            </div>
        </div>

        <section class="account-content" aria-label="Konten akun">{{ $slot }}</section>
    </section>
</x-layouts.public>
