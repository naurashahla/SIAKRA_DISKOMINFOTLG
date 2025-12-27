<?php

namespace Tests\Feature;

use Tests\TestCase;
use Illuminate\Support\Facades\Schema;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Hash;
use App\Models\User;

class PegawaiCreatesUserTest extends TestCase
{
    protected function setUp(): void
    {
        parent::setUp();

        Schema::dropIfExists('users');
        Schema::create('users', function (Blueprint $table) {
            $table->id();
            $table->string('name');
            $table->string('email')->unique();
            $table->string('password');
            $table->string('role')->nullable();
            $table->timestamps();
        });

        // minimal pegawai table
        Schema::dropIfExists('pegawai');
        Schema::create('pegawai', function (Blueprint $table) {
            $table->id();
            $table->string('nama');
            $table->string('email')->nullable();
            $table->string('bidang')->nullable();
            $table->string('jabatan')->nullable();
            $table->timestamps();
        });

        // Disable middleware in tests
        $this->withoutMiddleware();
    }

    public function test_creating_pegawai_with_email_and_password_creates_user()
    {
        $admin = User::create([
            'name' => 'Admin',
            'email' => 'admin@example.test',
            'password' => Hash::make('password'),
            'role' => 'admin',
        ]);

        $this->actingAs($admin)->post(route('pegawai.store'), [
            'nama' => 'Budi',
            'email' => 'budi@example.test',
            'bidang' => 'Pimpinan',
            'jabatan' => 'STAFF',
            'password' => 'secret123',
            'password_confirmation' => 'secret123',
            'role' => 'user',
        ])->assertRedirect(route('pegawai.index'));

        $this->assertDatabaseHas('users', ['email' => 'budi@example.test']);
    }
}
