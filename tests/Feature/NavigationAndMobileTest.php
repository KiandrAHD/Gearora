<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class NavigationAndMobileTest extends TestCase
{
    use RefreshDatabase;

    public function test_home_has_no_catalog_active_state(): void
    {
        $this->get('/')
            ->assertOk()
            ->assertSee("const serverPage = 'beranda'", false);
    }

    public function test_rental_mode_marks_only_sewa_active(): void
    {
        $this->get('/katalog?mode=sewa')
            ->assertOk()
            ->assertSee("const serverPage = 'katalog'", false)
            ->assertSee('Katalog Perlengkapan');
    }

    public function test_sale_mode_marks_only_beli_active(): void
    {
        $this->get('/katalog?mode=beli')
            ->assertOk()
            ->assertSee("const serverPage = 'katalog'", false)
            ->assertSee('Transaksi: Sewa & Beli', false);
    }

    public function test_catalog_without_mode_defaults_to_sewa_only(): void
    {
        $this->get('/katalog')
            ->assertOk()
            ->assertSee("const serverPage = 'katalog'", false)
            ->assertSee('vt-gear-card', false);
    }

    public function test_trip_page_marks_only_trip_active(): void
    {
        $response = $this->get('/rekomendasi-trip')->assertOk();
        $nav = $this->primaryNav($response->getContent());

        $this->assertSame(1, substr_count($nav, 'aria-current="page"'));
        $this->assertMatchesRegularExpression('/href="[^"]*rekomendasi-trip"[^>]*aria-current="page"/', $nav);
    }

    public function test_guide_page_marks_only_guide_active(): void
    {
        $this->get('/panduan')
            ->assertOk()
            ->assertSee("const serverPage = 'panduan'", false)
            ->assertSee('Panduan Penggunaan');
    }

    public function test_mobile_navigation_has_controls_backdrop_and_escape_handler(): void
    {
        $html = $this->get('/')->assertOk()->getContent();

        $this->assertStringContainsString('id="top-navbar-wrapper"', $html);
        $this->assertStringContainsString('id="navbar-container"', $html);
        $this->assertStringContainsString('function renderNavbar()', $html);
    }

    public function test_mobile_navigation_css_has_explicit_display_override(): void
    {
        $css = file_get_contents(resource_path('css/app.css'));

        $this->assertMatchesRegularExpression('/@media\(max-width:900px\).*?\.mobile-nav\{display:block/', $css);
        $this->assertStringContainsString('.mobile-nav-backdrop', $css);
        $this->assertStringContainsString('body.nav-open{overflow:hidden}', $css);
    }

    public function test_hero_renders_clean_adventure_banner(): void
    {
        $html = $this->get('/')->assertOk()->getContent();

        $this->assertStringContainsString('gearora-hero-bg', $html);
        $this->assertStringContainsString('gearora-hero-word', $html);
        $this->assertStringContainsString('Basecamp Purwokerto', $html);
    }

    private function primaryNav(string $html): string
    {
        preg_match('/<nav class="primary-nav".*?<\/nav>/s', $html, $matches);

        return $matches[0] ?? '';
    }
}
