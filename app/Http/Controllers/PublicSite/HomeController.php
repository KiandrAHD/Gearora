<?php

namespace App\Http\Controllers\PublicSite;

use App\Http\Controllers\Controller;
use App\Models\Category;
use App\Models\Product;
use Illuminate\View\View;

class HomeController extends Controller
{
    public function __invoke(): View
    {
        $categories = Category::query()
            ->active()
            ->withCount(['products' => fn ($query) => $query->active()])
            ->with(['products' => fn ($query) => $query->active()->with(['primaryImage', 'variants'])->orderBy('id')])
            ->orderBy('sort_order')
            ->orderBy('name')
            ->get();

        $featured = Product::query()
            ->active()
            ->with(['category', 'variants', 'primaryImage'])
            ->where('is_featured', true)
            ->orderBy('name')
            ->take(6)
            ->get();

        if ($featured->count() < 6) {
            $filled = Product::query()
                ->active()
                ->with(['category', 'variants', 'primaryImage'])
                ->whereNotIn('id', $featured->pluck('id'))
                ->latest()
                ->take(6 - $featured->count())
                ->get();

            $featured = $featured->concat($filled);
        }

        return view('home', [
            'categories' => $categories,
            'featuredProducts' => $featured,
        ]);
    }
}
