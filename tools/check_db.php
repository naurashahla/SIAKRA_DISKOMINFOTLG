<?php
require __DIR__ . '/../vendor/autoload.php';
$app = require __DIR__ . '/../bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

echo 'APP_ENV=' . app()->environment() . PHP_EOL;
echo 'config DB_HOST=' . config('database.connections.mysql.host') . PHP_EOL;
echo 'getenv DB_HOST=' . getenv('DB_HOST') . PHP_EOL;
echo 'getenv DATABASE_URL=' . getenv('DATABASE_URL') . PHP_EOL;
