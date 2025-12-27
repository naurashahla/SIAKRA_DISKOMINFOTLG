# 🔔 CRON JOB SETUP: Notifikasi Email 1 Jam Sebelum Event

## 📋 Ringkasan Sistem:

-   ✅ **Target**: Email reminder tepat 1 jam sebelum event dimulai
-   ✅ **Akurasi**: Window 55-65 menit untuk fleksibilitas cron job
-   ✅ **Frekuensi**: Check setiap 5 menit untuk akurasi optimal

## 🚀 Setup Cron Job untuk Windows (Task Scheduler):

### **Step 1: Buka Task Scheduler**

```
Win + R → taskschd.msc → Enter
```

### **Step 2: Create Basic Task**

-   **Name**: `Laravel Event Reminders - 1 Hour Before`
-   **Description**: `Send email notifications 1 hour before events start`

### **Step 3: Trigger Configuration (PENTING)**

-   **Trigger**: `Daily`
-   **Start date**: Hari ini
-   **Start time**: `00:00:00` (tengah malam)
-   **Recur every**: `1 days`

### **Step 4: Action Setup**

-   **Action**: `Start a program`
-   **Program/script**: `php`
-   **Arguments**: `artisan schedule:run`
-   **Start in**: `C:\PKN\project-magang`

### **Step 5: Advanced Settings (KUNCI SUKSES)**

1. **Before clicking Finish** → "Open the Properties dialog"
2. **Tab "Triggers"** → Double-click the trigger
3. **✅ Repeat task every**: `5 minutes`
4. **✅ For a duration of**: `Indefinitely`
5. **Tab "General"** → ✅ "Run with highest privileges"

## 🐧 Setup untuk Linux/Unix (Cron Job):

### **Tambah ke Crontab:**

```bash
# Edit crontab
crontab -e

# Untuk akurasi tinggi (recommended):
*/5 * * * * cd /path/to/your/laravel-project && php artisan schedule:run >> /dev/null 2>&1

# Alternatif setiap menit (paling akurat):
* * * * * cd /path/to/your/laravel-project && php artisan schedule:run >> /dev/null 2>&1
```

## ⚙️ Konfigurasi Laravel Scheduler:

### **File: routes/console.php**

```php
// Optimal: Check setiap jam dengan window 55-65 menit di command
Schedule::command('events:send-reminders')->hourly();

// Alternatif untuk akurasi lebih tinggi:
// Schedule::command('events:send-reminders')->everyThirtyMinutes();
```

### **Logic di SendEventReminders Command:**

-   ✅ Mencari event dalam **55-65 menit** dari sekarang
-   ✅ Window **10 menit** untuk toleransi cron job
-   ✅ Field `reminder_sent` mencegah duplikasi
-   ✅ Validasi email dan error handling

## 🧪 Testing & Verifikasi:

### **1. Test Manual Command:**

```bash
php artisan events:send-reminders
```

### **2. Test Scheduler:**

```bash
php artisan schedule:list
php artisan schedule:run
```

### **3. Development Mode (Terminal tetap buka):**

```bash
php artisan schedule:work
```

### **4. Monitor Logs:**

```bash
# Windows
type storage\logs\laravel.log | findstr reminder

# Linux
tail -f storage/logs/laravel.log | grep reminder
```

## 📊 Timeline Notifikasi:

```
Event dimulai: 14:00
├── 13:05 → Command check (55 menit sebelum) ✅ KIRIM EMAIL
├── 13:10 → Command check (50 menit sebelum) ❌ Skip (sudah sent)
├── 13:15 → Command check (45 menit sebelum) ❌ Skip (sudah sent)
└── 13:00 → Event reminder perfect timing! 🎯
```

## ✅ Checklist Konfigurasi Sukses:

-   [ ] **Task Scheduler Windows** → Repeat every 5 minutes ✅
-   [ ] **Laravel Scheduler** → `Schedule::command('events:send-reminders')->hourly()` ✅
-   [ ] **Email Config** → SMTP settings di `.env` ✅
-   [ ] **Database** → Field `reminder_sent` boolean ✅
-   [ ] **Command Logic** → Window 55-65 menit ✅

## 🔧 Troubleshooting:

### **Jika Email Tidak Terkirim:**

1. **Check cron/task scheduler aktif**: `php artisan schedule:list`
2. **Verify email config**: Test manual `php artisan events:send-reminders`
3. **Check database**: Field `reminder_sent` = false untuk event mendatang
4. **Monitor logs**: Cari error di `storage/logs/laravel.log`

### **Jika Terlambat/Terlalu Cepat:**

1. **Sesuaikan window** di `SendEventReminders.php` (55-65 menit)
2. **Ubah frekuensi** Task Scheduler (recommended: 5 menit)
3. **Test dengan event dummy** yang dimulai 1 jam dari sekarang

## 🎯 Best Practices:

1. **Frekuensi Optimal**: Task Scheduler setiap 5 menit
2. **Window Reminder**: 55-65 menit sebelum event
3. **Monitoring**: Check logs secara berkala
4. **Testing**: Selalu test dengan event real sebelum production

**🎉 Dengan setup ini, notifikasi email akan terkirim dengan akurasi tinggi tepat 1 jam sebelum event berlangsung!**
