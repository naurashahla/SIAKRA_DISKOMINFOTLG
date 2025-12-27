<?php

use Illuminate\Database\Migrations\Migration;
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

        // Ensure the notification_status column allows pending, sent, failed
        try {
            DB::statement("ALTER TABLE `events` MODIFY `notification_status` ENUM('pending','sent','failed') NOT NULL DEFAULT 'pending'");
        } catch (\Exception $e) {
            // If ALTER fails (older MySQL or permissions), throw so migration surface the issue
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

        // Revert to the two-state enum (sent, failed) with default 'failed'
        try {
            DB::statement("ALTER TABLE `events` MODIFY `notification_status` ENUM('sent','failed') NOT NULL DEFAULT 'failed'");
        } catch (\Exception $e) {
            // ignore if cannot revert
        }
    }
};
