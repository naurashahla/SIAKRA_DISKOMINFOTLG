<?php

namespace Tests\Feature;

use Tests\TestCase;
use Illuminate\Support\Facades\Schema;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Hash;
use App\Models\User;

class PenerimaOptionsTest extends TestCase
{
    protected function setUp(): void
    {
        parent::setUp();

        // Create a minimal users table for authentication and roles
        Schema::dropIfExists('users');
        Schema::create('users', function (Blueprint $table) {
            $table->id();
            $table->string('name');
            $table->string('email')->unique();
            $table->string('password');
            $table->string('role')->nullable();
            $table->timestamps();
        });

        // Ensure storage file removed for a clean test
        $file = storage_path('app/penerima_options.json');
        if (file_exists($file)) unlink($file);
        // Disable middleware to avoid binding issues with admin middleware in tests
        $this->withoutMiddleware();
    }

    public function test_admin_can_add_bidang_option()
    {
        $admin = User::create([
            'name' => 'Admin',
            'email' => 'admin@example.test',
            'password' => Hash::make('password'),
            'role' => 'admin',
        ]);

        $this->actingAs($admin)
            ->post(route('pegawai.options.store'), ['type' => 'bidang', 'value' => 'Bidang Baru'])
            ->assertRedirect(route('pegawai.options.index'));

        $contents = json_decode(file_get_contents(storage_path('app/penerima_options.json')), true);
        $this->assertIsArray($contents);
        $this->assertContains('Bidang Baru', $contents['bidang']);
    }

    public function test_admin_can_update_and_remove_jabatan_option()
    {
        // create default file first
        $admin = User::create([
            'name' => 'Admin',
            'email' => 'admin2@example.test',
            'password' => Hash::make('password'),
            'role' => 'admin',
        ]);

        // create initial via store
        $this->actingAs($admin)->post(route('pegawai.options.store'), ['type' => 'jabatan', 'value' => 'Jabatan Lama']);

        // update index 0
        $this->actingAs($admin)->put(route('pegawai.options.update', ['type' => 'jabatan', 'index' => 0]), ['value' => 'Jabatan Baru'])
            ->assertRedirect(route('pegawai.options.index'));

        $contents = json_decode(file_get_contents(storage_path('app/penerima_options.json')), true);
        $this->assertContains('Jabatan Baru', $contents['jabatan']);

        // remove it
        $this->actingAs($admin)->delete(route('pegawai.options.destroy', ['type' => 'jabatan', 'index' => 0]))
            ->assertRedirect(route('pegawai.options.index'));

        $contents = json_decode(file_get_contents(storage_path('app/penerima_options.json')), true);
        $this->assertNotContains('Jabatan Baru', $contents['jabatan']);
    }
}
