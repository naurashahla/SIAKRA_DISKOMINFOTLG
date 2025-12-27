<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        if (!Schema::hasTable('events')) {
            return;
        }

        // Convert existing 'pending' values to 'failed'
        try {
            DB::table('events')->where('notification_status', 'pending')->update(['notification_status' => 'failed']);
        } catch (\Exception $e) {
            // ignore if column doesn't exist or other issue
        }

        // Alter enum to only allow 'sent' and 'failed'
        try {
            DB::statement("ALTER TABLE `events` MODIFY `notification_status` ENUM('sent','failed') NOT NULL DEFAULT 'failed'");
        } catch (\Exception $e) {
            // Re-throw so migration fails loudly if DB statement unsupported
            throw $e;
        }
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        if (!Schema::hasTable('events')) {
            return;
        }

        // Recreate original enum with 'pending' option and default 'pending'
        DB::statement("ALTER TABLE `events` MODIFY `notification_status` ENUM('pending','sent','failed') NOT NULL DEFAULT 'pending'");
    }
};
