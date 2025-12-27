# Event Reminder System - Setup Instructions

## Scheduler Setup

To enable automatic email reminders 1 hour before events start, you need to set up Laravel's task scheduler.

### For Production (Windows Server/VPS):

1. **Add to Windows Task Scheduler:**

    - Open Task Scheduler
    - Create New Task
    - Set to run every hour
    - Command: `php C:\path\to\your\project\artisan schedule:run`

2. **Alternative - Add to cron (if using WSL/Linux):**
    ```bash
    * * * * * cd /path-to-your-project && php artisan schedule:run >> /dev/null 2>&1
    ```

### For Development:

Run this command to start the scheduler locally:

```bash
php artisan schedule:work
```

## How It Works:

1. **Event Creation**: When an event is created, `reminder_sent` is set to `false`
2. **Hourly Check**: The scheduler runs `events:send-reminders` every hour
3. **Time Calculation**: Command checks for events starting in 55-65 minutes
4. **Email Sending**: Sends reminder emails to all recipients
5. **Tracking**: Sets `reminder_sent` to `true` to prevent duplicates

## Manual Testing:

To test the reminder system manually:

```bash
php artisan events:send-reminders
```

## Email Template Features:

-   ⏰ Urgent countdown display (1 HOUR remaining)
-   📋 Complete event details
-   🎯 Preparation checklist
-   📱 Responsive design for mobile
-   🎨 SIAKRA branding with orange/red colors for urgency
