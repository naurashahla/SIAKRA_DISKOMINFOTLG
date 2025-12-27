<?php
require __DIR__ . '/../vendor/autoload.php';
$app = require __DIR__ . '/../bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

use App\Models\User;

$users = User::whereIn('role', ['admin', 'super_admin'])->get(['id','name','email','role'])->toArray();

echo json_encode($users, JSON_PRETTY_PRINT) . PHP_EOL;
