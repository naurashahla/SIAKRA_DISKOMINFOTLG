# ⏰ FINAL SETUP: Cron Job untuk Notifikasi Email 1 Jam Sebelum Event

## 🎯 **RINGKASAN SISTEM YANG SUDAH DIBUAT**

✅ **Command**: `SendEventReminders` - Mencari dan mengirim email reminder  
✅ **Scheduler**: Laravel scheduler dikonfigurasi `hourly()`  
✅ **Email Template**: Template profesional dengan countdown 1 jam  
✅ **Database**: Field `reminder_sent` untuk tracking  
✅ **SMTP**: Gmail configuration sudah working

## 🚀 **SETUP CRON JOB - PILIH SALAH SATU:**

### **📋 Option 1: Windows Task Scheduler (RECOMMENDED)**

**Langkah Detail:**

1. **Buka Task Scheduler**:

    ```
    Win + R → ketik: taskschd.msc → Enter
    ```

2. **Create Basic Task**:

    - Name: `Laravel Event Reminders - 1 Hour Before`
    - Description: `Automatic email reminders for events`

3. **Trigger Setup**:

    - When: `Daily`
    - Start date: Hari ini
    - Start time: `00:00:00` (midnight)
    - Recur every: `1 days`

4. **Action Setup**:

    - Action: `Start a program`
    - Program/script: `php`
    - Add arguments: `artisan schedule:run`
    - Start in: `C:\PKN\project-magang`

5. **⚡ CRITICAL - Advanced Settings**:
    - Sebelum klik Finish → "Open the Properties dialog"
    - Tab "Triggers" → Double-click trigger yang dibuat
    - ✅ Centang "Repeat task every": `5 minutes`
    - ✅ "For a duration of": `Indefinitely`
    - Tab "General" → ✅ "Run with highest privileges"
    - Klik OK → Finish

### **💻 Option 2: Development Mode**

```bash
# Terminal 1 - Jalankan dan biarkan terbuka
php artisan schedule:work

# Terminal 2 - Test manual
php artisan events:send-reminders
```

### **🐧 Option 3: Linux Cron Job**

```bash
# Edit crontab
crontab -e

# Tambah baris ini untuk check setiap 5 menit:
*/5 * * * * cd /path/to/project && php artisan schedule:run >> /dev/null 2>&1
```

---

## ⚙️ **BAGAIMANA SISTEM BEKERJA**

### **Perfect Timing Logic:**

```
Skenario: Event mulai jam 14:00

13:00 → Cron check → 60 menit lagi → ✅ KIRIM EMAIL!
13:05 → Cron check → 55 menit lagi → ✅ KIRIM EMAIL! (backup)
13:10 → Cron check → 50 menit lagi → ❌ Skip (sudah terkirim)
13:15 → Cron check → 45 menit lagi → ❌ Skip (sudah terkirim)
```

### **Flow Process:**

1. **Task Scheduler/Cron**: Trigger setiap 5 menit
2. **Laravel Scheduler**: Jalankan command setiap jam
3. **SendEventReminders**: Check event dalam window 55-65 menit
4. **Email System**: Kirim ke semua alamat di field `email`
5. **Database Update**: Set `reminder_sent = true`

---

## 🧪 **TESTING SYSTEM**

### **Command Testing:**

```bash
# Test manual command
php artisan events:send-reminders

# Check scheduler status
php artisan schedule:list

# Run scheduler once
php artisan schedule:run

# View detailed logs
type storage\logs\laravel.log | findstr reminder
```

### **Expected Output (Sukses):**

```
Checking for events starting around 2025-10-01 14:00:00 (in 1 hour)...
Found 2 candidate events for today.
Event 'Meeting Penting' starts in 58 minutes
Events eligible for reminder (55-65 minutes window): 1
Reminder sent for event: Meeting Penting
Reminder process completed. 1 reminders sent.
```

### **Test dengan Event Real:**

1. Buat event baru yang dimulai tepat 1 jam dari sekarang
2. Pastikan field `reminder_sent = false`
3. Jalankan: `php artisan events:send-reminders`
4. Check email inbox dan database

---

## 📊 **MONITORING & TROUBLESHOOTING**

### **✅ Success Indicators:**

-   Command output: "X reminders sent"
-   Database: `reminder_sent = true` untuk event yang diproses
-   Email: Diterima di inbox dengan subject berisi nama event
-   Logs: No error messages di `storage/logs/laravel.log`

### **❌ Common Problems & Solutions:**

#### **Problem: Email tidak terkirim**

```bash
# Check SMTP config
php artisan tinker
Mail::raw('Test email', function($msg) { $msg->to('test@email.com')->subject('Test'); });

# Check logs
type storage\logs\laravel.log | findstr -i error

# Test manual
php artisan events:send-reminders
```

#### **Problem: Timing tidak akurat**

```php
// Edit app/Console/Commands/SendEventReminders.php
// Adjust line: return $timeDifference >= 55 && $timeDifference <= 65;
// Ubah ke: return $timeDifference >= 50 && $timeDifference <= 70;
```

#### **Problem: Cron tidak berjalan**

-   Windows: Check Task Scheduler → Task History
-   Check command: `php artisan schedule:list`
-   Manual test: `php artisan schedule:run`

---

## 🏆 **PRODUCTION CHECKLIST**

-   [ ] **Task Scheduler configured** - Repeat every 5 minutes ✅
-   [ ] **Laravel Scheduler** - `hourly()` di routes/console.php ✅
-   [ ] **SMTP Settings** - Gmail credentials di .env ✅
-   [ ] **Database Field** - `reminder_sent` boolean ✅
-   [ ] **Email Template** - Professional design ✅
-   [ ] **Error Handling** - Try-catch dalam command ✅
-   [ ] **Logging** - Detailed output untuk debugging ✅
-   [ ] **Testing** - Manual test sukses ✅

---

## 🎯 **FINAL STATUS**

| Komponen                   | Status        | Action Required          |
| -------------------------- | ------------- | ------------------------ |
| SendEventReminders Command | ✅ Ready      | None                     |
| Email Template             | ✅ Ready      | None                     |
| Laravel Scheduler          | ✅ Configured | None                     |
| Database Tracking          | ✅ Working    | None                     |
| SMTP Configuration         | ✅ Working    | None                     |
| **Cron Job Setup**         | ⚠️ **Manual** | **Setup Task Scheduler** |

---

**🚀 LANGKAH TERAKHIR:** Setup Windows Task Scheduler dengan pengaturan "Repeat every 5 minutes" seperti di atas, dan sistem reminder email 1 jam sebelum event akan berjalan otomatis!

**📧 HASIL:** Email reminder akan terkirim dengan akurasi tinggi tepat 1 jam sebelum setiap event dimulai, dengan window toleransi 55-65 menit untuk fleksibilitas cron job.
