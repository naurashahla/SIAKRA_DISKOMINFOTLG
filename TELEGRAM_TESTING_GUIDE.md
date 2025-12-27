# Telegram Reminder Testing Guide

## 📋 Overview

Panduan lengkap untuk testing fungsi reminder Telegram di sistem SIAKRA.

## 🛠️ Setup & Configuration

### 1. Environment Variables

Pastikan file `.env` memiliki konfigurasi berikut:

```env
TELEGRAM_BOT_TOKEN=your_bot_token_here
TELEGRAM_CHAT_ID=your_chat_id_here
```

### 2. Telegram Bot Setup

1. Buat bot baru di @BotFather
2. Dapatkan bot token
3. Tambahkan bot ke grup/channel
4. Dapatkan chat ID grup/channel

## 🧪 Testing Methods

### Method 1: Command Line Testing

#### Quick Test

```bash
php artisan telegram:quick-test
```

#### Custom Message Test

```bash
php artisan telegram:quick-test "Pesan custom saya"
```

#### Comprehensive Test

```bash
php artisan telegram:test
```

#### Test with Specific Event

```bash
php artisan telegram:test --event=1 --type=reminder
```

#### Quick Mode

```bash
php artisan telegram:test --quick
```

### Method 2: Web Interface Testing

1. Akses: `http://localhost:8000/telegram/test` (setelah login)
2. Gunakan interface untuk test berbagai jenis pesan
3. Monitor results di real-time

### Method 3: Manual Console Commands

#### Via console.php (Simple)

```bash
php artisan telegram:quick-test "Test message"
```

## 📱 Test Types Available

### 1. **Simple Message Test**

-   Basic text message
-   Custom message input
-   Configuration verification

### 2. **Event Notification Test**

-   Created notification (📅)
-   Updated notification (✏️)
-   Reminder notification (🔔)
-   Cancelled notification (❌)

### 3. **Connection Test**

-   Bot configuration check
-   API connectivity test
-   Bot information retrieval

### 4. **Real Event Test**

-   Test dengan event yang ada di database
-   Pilih event spesifik by ID
-   Berbagai tipe notifikasi

## 🎯 Expected Outputs

### Successful Test

```
✅ Message sent successfully!
💬 Message: Test message content
```

### Failed Test

```
❌ Failed to send message
⚠️ Pastikan konfigurasi Telegram sudah benar di .env:
- TELEGRAM_BOT_TOKEN
- TELEGRAM_CHAT_ID
```

## 🔧 Troubleshooting

### Common Issues

#### 1. "Telegram not configured"

**Solution:**

-   Check `.env` file
-   Verify TELEGRAM_BOT_TOKEN exists
-   Verify TELEGRAM_CHAT_ID exists
-   Restart Laravel server after changes

#### 2. "Connection failed"

**Solution:**

-   Verify bot token is valid
-   Check if bot is added to the group/channel
-   Verify chat ID is correct
-   Check internet connection

#### 3. "Failed to send message"

**Solution:**

-   Bot might be blocked by user/group
-   Chat ID might be wrong
-   Bot might not have permission to send messages
-   API rate limits might be hit

### Debug Steps

1. **Test Configuration:**

```bash
php artisan telegram:test
# Choose option 1: Configuration Check
```

2. **Test Connection:**

```bash
php artisan telegram:test
# Choose option 6: Connection Test
```

3. **Check Logs:**

```bash
tail -f storage/logs/laravel.log
```

## 📊 Monitoring & Logs

### Application Logs

```bash
# View real-time logs
tail -f storage/logs/laravel.log

# View event reminder logs
tail -f storage/logs/event_reminders.log
```

### Successful Log Entry

```
[2024-10-09 10:30:00] local.INFO: [Telegram] sendMessage successful
```

### Failed Log Entry

```
[2024-10-09 10:30:00] local.ERROR: [Telegram] sendMessage failed: Bad Request: chat not found
```

## 🎮 Interactive Testing Examples

### Example 1: Full Interactive Test

```bash
php artisan telegram:test

# Output:
🧪 ===== TELEGRAM TEST COMMAND =====
📋 SIAKRA Event Management System
⏰ 09/10/2024 10:30:00
=====================================

🎮 Interactive Testing Mode
Select test type:
  [1] Configuration Check
  [2] Simple Message
  [3] Event Notification (Dummy)
  [4] Event Notification (Real Event)
  [5] All Notification Types
  [6] Connection Test
```

### Example 2: Event Notification Test

```bash
# Choose option 3, then select notification type:
Notification type:
  [0] created
  [1] updated
  [2] reminder  # DEFAULT
  [3] cancelled
```

## 🔄 Automated Testing

### Schedule Testing (Optional)

Add to `routes/console.php`:

```php
Schedule::command('telegram:test --quick')
    ->hourly()
    ->appendOutputTo(storage_path('logs/telegram_tests.log'));
```

## 📱 Message Format Examples

### Simple Message

```
🧪 QUICK TEST

⏰ 09/10/2024 10:30:00
🏢 SIAKRA
✅ Telegram berfungsi normal!
```

### Event Notification (Reminder)

```
🔔 PENGINGAT ACARA

📋 Judul: Meeting Bulanan Tim IT
📅 Tanggal: 09/10/2024
🕐 Waktu: 14:00
📍 Lokasi: Ruang Rapat A
```

## 🚀 Best Practices

1. **Start with Quick Test** - Always test basic functionality first
2. **Check Configuration** - Verify environment variables before complex tests
3. **Use Interactive Mode** - For comprehensive testing
4. **Monitor Logs** - Keep logs open during testing
5. **Test All Types** - Verify all notification types work
6. **Regular Testing** - Test after any configuration changes

## 📞 Support Commands

```bash
# List all available commands
php artisan list | grep telegram

# Get help for specific command
php artisan help telegram:test
```

---

**Note:** Pastikan server Laravel berjalan dan database terkoneksi untuk testing dengan real events.
