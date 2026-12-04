<?php

/**
 * Bootstrap data untuk E2E (Playwright) pada database SQLite sekali-pakai.
 * File ini di dalam storage/qa (gitignored) sehingga tidak masuk repositori.
 *
 * Dijalankan: php storage/qa/e2e-bootstrap.php
 */

require __DIR__.'/../../vendor/autoload.php';

$app = require __DIR__.'/../../bootstrap/app.php';

$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

use App\Enums\RoleName;
use App\Models\User;
use Database\Seeders\DemoCatalogSeeder;
use Database\Seeders\DemoGuidesSeeder;
use Database\Seeders\DemoTripRulesSeeder;
use Database\Seeders\RolePermissionSeeder;
use Database\Seeders\SettingsSeeder;
use Illuminate\Support\Facades\Artisan;

echo "DB: ".config('database.default')." / ".config('database.connections.'.config('database.default').'.database').PHP_EOL;

Artisan::call('migrate:fresh', ['--force' => true]);
echo Artisan::output();

(new RolePermissionSeeder)->run();
(new SettingsSeeder)->run();
(new DemoCatalogSeeder)->run();
(new DemoGuidesSeeder)->run();
(new DemoTripRulesSeeder)->run();

$accounts = [
    ['owner@gearora.test', 'Owner Gearora', RoleName::Owner],
    ['admin@gearora.test', 'Admin Gearora', RoleName::Admin],
    ['gudang@gearora.test', 'Petugas Gudang', RoleName::WarehouseStaff],
    ['pelanggan@gearora.test', 'Pelanggan Gearora', RoleName::Customer],
];

foreach ($accounts as [$email, $name, $role]) {
    /** @var User $user */
    $user = User::query()->updateOrCreate(
        ['email' => $email],
        ['name' => $name, 'password' => 'Password123!', 'email_verified_at' => now()],
    );
    $user->assignRole($role->value);
    echo "user: {$email} ({$role->value})".PHP_EOL;
}

echo "SEED OK".PHP_EOL;
