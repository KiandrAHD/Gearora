<?php

namespace Database\Seeders;

use App\Services\WebFiksDatabaseService;
use Illuminate\Database\Seeder;

class WebFiksSeeder extends Seeder
{
    public function run(): void
    {
        app(WebFiksDatabaseService::class)->seedCuratedDataset(true);
    }
}
