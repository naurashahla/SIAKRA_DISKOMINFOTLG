<?php

namespace Tests\Feature;

use Tests\TestCase;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\DB;
use Illuminate\Foundation\Testing\RefreshDatabase;
use App\Models\User;
use App\Models\Event;
use App\Models\Pegawai;

class EventsMineFilterTest extends TestCase
{
    /**
     * Create minimal schema required for the test to avoid running full migrations.
     */
    protected function setUp(): void
    {
        parent::setUp();

        // Create users table
        if (!Schema::hasTable('users')) {
            Schema::create('users', function ($table) {
                $table->increments('id');
                $table->string('name');
                $table->string('email')->unique();
                $table->string('password');
                $table->rememberToken();
                $table->timestamps();
            });
        }

        // Create events table
        if (!Schema::hasTable('events')) {
            Schema::create('events', function ($table) {
                $table->increments('id');
                $table->string('title');
                $table->date('startDate')->nullable();
                $table->string('email')->nullable();
                $table->timestamps();
            });
        }

        // Create pegawai table (recipients)
        if (!Schema::hasTable('pegawai')) {
            Schema::create('pegawai', function ($table) {
                $table->increments('id');
                $table->string('nama')->nullable();
                $table->string('email')->nullable();
                $table->string('bidang')->nullable();
                $table->string('jabatan')->nullable();
                $table->timestamps();
            });
        }

        // Pivot table event_recipients
        if (!Schema::hasTable('event_recipients')) {
            Schema::create('event_recipients', function ($table) {
                $table->integer('event_id')->unsigned();
                $table->integer('pegawai_id')->unsigned();
            });
        }
    }

    protected function tearDown(): void
    {
        // Drop tables created for test isolation
        Schema::dropIfExists('event_recipients');
        Schema::dropIfExists('pegawai');
        Schema::dropIfExists('events');
        Schema::dropIfExists('users');

        parent::tearDown();
    }

    /** @test */
    public function mine_filter_returns_only_authenticated_users_events()
    {
        // Create a user
        $user = User::create([
            'name' => 'Test User',
            'email' => 'user@example.test',
            'password' => Hash::make('password'),
        ]);

        // Create pegawai with the same email (recipient)
        $pegawai = Pegawai::create([
            'nama' => 'Recipient One',
            'email' => 'user@example.test',
            'bidang' => 'IT',
            'jabatan' => 'STAFF',
        ]);

        // Create two events: one for the user, one not
        $eventForUser = Event::create([
            'title' => 'User Event',
            'startDate' => now()->toDateString(),
        ]);

        $otherEvent = Event::create([
            'title' => 'Other Event',
            'startDate' => now()->toDateString(),
        ]);

        // Attach recipient pivot only to first event
        DB::table('event_recipients')->insert([
            'event_id' => $eventForUser->id,
            'pegawai_id' => $pegawai->id,
        ]);

        // Act as the user and request the events index with mine=1
        $response = $this->actingAs($user)->get(route('events.index', ['mine' => 1]));

        $response->assertStatus(200);

        // Assert the response view has 'events' and that only User Event is present in the returned collection
        $eventsPaginator = $response->viewData('events');
        $titles = $eventsPaginator->getCollection()->pluck('title')->toArray();

        $this->assertContains('User Event', $titles);
        $this->assertNotContains('Other Event', $titles);
    }
}
