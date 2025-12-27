<?php
require __DIR__ . '/../vendor/autoload.php';
$app = require __DIR__ . '/../bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

use App\Models\User;
use Illuminate\Support\Facades\Hash;

// Desired new super admin credentials (from user request)
$email = 'siakrakominfotulungagung@gmail.com';
$password = 'PENSUMMUNAIR2025';
$name = 'Super Admin';

$user = User::where('role', 'super_admin')->first();

if ($user) {
    $user->name = $name;
    $user->email = $email;
    $user->password = Hash::make($password);
    $user->save();
    echo "Updated existing super_admin: id={$user->id}, email={$user->email}\n";
} else {
    $user = User::create([
        'name' => $name,
        'email' => $email,
        'password' => Hash::make($password),
        'role' => 'super_admin',
    ]);
    echo "Created new super_admin: id={$user->id}, email={$user->email}\n";
}
