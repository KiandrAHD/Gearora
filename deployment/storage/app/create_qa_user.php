<?php

require __DIR__.'/../../vendor/autoload.php';
$app = require __DIR__.'/../../bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();

use App\Enums\RoleName;
use App\Models\User;

$user = User::query()->updateOrCreate(
    ['email' => 'qa-temp-owner@gearora.test'],
    [
        'name' => 'QA Temp Owner',
        'password' => 'QaTempPass123',
        'is_active' => true,
        'email_verified_at' => now(),
    ],
);
$user->assignRole(RoleName::Owner);

echo "temp owner ready id={$user->id}\n";