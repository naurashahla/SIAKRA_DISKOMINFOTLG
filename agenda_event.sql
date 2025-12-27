-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.30 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.1.0.6537
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

-- Dumping structure for table agenda_event.cache
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table agenda_event.cache: ~0 rows (approximately)

-- Dumping structure for table agenda_event.cache_locks
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table agenda_event.cache_locks: ~0 rows (approximately)

-- Dumping structure for table agenda_event.events
CREATE TABLE IF NOT EXISTS `events` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `startDate` date NOT NULL,
  `startTime` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `endDate` date DEFAULT NULL,
  `endTime` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `location` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `document_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `asal_surat` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notification_status` enum('pending','sent','failed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `reminder_sent` tinyint(1) NOT NULL DEFAULT '0',
  `day_reminder_sent` tinyint(1) NOT NULL DEFAULT '0',
  `hour_reminder_sent` tinyint(1) NOT NULL DEFAULT '0',
  `no_end_date` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=132 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table agenda_event.events: ~113 rows (approximately)
INSERT INTO `events` (`id`, `title`, `description`, `startDate`, `startTime`, `endDate`, `endTime`, `location`, `keterangan`, `document_path`, `asal_surat`, `notification_status`, `created_at`, `updated_at`, `reminder_sent`, `day_reminder_sent`, `hour_reminder_sent`, `no_end_date`) VALUES
	(2, 'test', 'srygfuyestcrveew8rywery', '2025-10-02', '10:33', '2025-10-02', '14:33', 'rutysve teryetyh', NULL, NULL, NULL, 'sent', '2025-09-30 13:34:02', '2025-09-30 21:17:08', 0, 0, 0, 0),
	(3, 'Qui ducimus sit pa', 'Eu sunt quas quas m', '2025-10-05', '15:00', '2025-10-05', '16:00', 'Impedit culpa dolor', NULL, NULL, NULL, 'sent', '2025-09-30 13:34:39', '2025-09-30 21:17:08', 0, 0, 0, 0),
	(4, 'Aut est aut quae cu', 'Incididunt nostrud e', '2001-12-20', '19:15', '2008-08-08', '14:06', 'Excepteur deserunt i', NULL, NULL, NULL, 'pending', '2025-09-30 13:34:49', '2025-09-30 21:17:08', 0, 0, 0, 0),
	(5, 'Est dolorum molesti', 'Sed sed tempore mol', '1985-12-29', '05:44', '1991-09-17', '11:47', 'Sequi et modi eum qu', NULL, NULL, NULL, 'pending', '2025-09-30 13:34:59', '2025-09-30 21:17:08', 0, 0, 0, 0),
	(6, 'Ipsa cillum volupta', 'Voluptatem Quo nisi', '2022-06-05', '04:23', '2036-01-11', '20:56', 'Aut ab voluptate maim', NULL, NULL, NULL, 'pending', '2025-09-30 13:41:47', '2025-09-30 21:17:08', 0, 0, 0, 0),
	(7, 'Doloribus beatae aut', 'Anim commodo eiusmod', '2025-10-01', '20:15', '2025-10-01', '21:00', 'Adipisicing dolorem', NULL, NULL, NULL, 'sent', '2025-09-30 14:11:13', '2025-09-30 22:09:19', 0, 0, 0, 0),
	(8, 'Aliqua Et aliqua M', 'Aliquam Nam occaecat', '2025-10-09', '15:09', '2025-10-15', '21:41', 'Exercitationem eius', NULL, NULL, NULL, 'sent', '2025-09-30 14:54:54', '2025-10-01 17:08:32', 0, 0, 0, 0),
	(9, 'Minima exercitation', 'Sunt quae esse temp', '2025-10-02', '00:10', '2025-10-02', '17:53', 'Necessitatibus magna', NULL, NULL, NULL, 'sent', '2025-09-30 14:55:26', '2025-09-30 21:17:08', 0, 0, 0, 0),
	(10, 'Presentasi Revisi Final Project', 'Perubahan yang awalnya menggunakan REACT menjadi PHP fr Laravel', '2025-10-03', '13:00', '2025-10-03', '14:00', 'CC', NULL, NULL, NULL, 'sent', '2025-09-30 18:18:32', '2025-09-30 21:17:08', 0, 0, 0, 0),
	(11, 'Testing PHPMailer', 'test test test', '2025-10-01', '18:00', '2025-10-01', '19:00', 'comfort zone', NULL, NULL, NULL, 'sent', '2025-09-30 19:24:14', '2025-09-30 21:17:08', 0, 0, 0, 0),
	(12, 'Unde eu ut non quam', 'Sed esse necessitat', '2025-10-01', '17:00', '2025-10-01', '18:00', 'Labore est iste quas', NULL, NULL, NULL, 'pending', '2025-09-30 19:27:57', '2025-09-30 21:17:08', 0, 0, 0, 0),
	(13, 'Ut aut delectus asp', 'Amet tempora iste c', '2025-10-02', '09:00', '2025-10-02', '10:00', 'Soluta aliquam nihil', NULL, NULL, NULL, 'sent', '2025-09-30 19:44:49', '2025-09-30 21:17:08', 0, 0, 0, 0),
	(14, 'Alias voluptate volu', 'Aliquid nihil optio', '2025-10-03', '14:33', '2025-10-03', '15:33', 'Vel voluptate duis e', NULL, NULL, NULL, 'sent', '2025-09-30 20:06:28', '2025-09-30 21:17:08', 0, 0, 0, 0),
	(15, 'Testing Reminder', 'sebelum satu jam event berlangsung', '2025-10-01', '19:27', '2025-10-01', '20:00', 'aptika', NULL, NULL, NULL, 'sent', '2025-09-30 21:24:59', '2025-09-30 21:25:05', 0, 0, 0, 0),
	(16, 'Test Reminder Event', 'This is a test event for the reminder system', '2025-10-01', '12:32', NULL, NULL, 'Test Conference Room', NULL, NULL, NULL, 'pending', '2025-09-30 21:32:45', '2025-09-30 21:33:24', 1, 0, 0, 0),
	(17, 'Reminder Test', 'remaining', '2025-10-01', '19:55', '2025-10-01', '20:30', 'aptika', NULL, NULL, NULL, 'sent', '2025-09-30 21:44:11', '2025-09-30 21:44:16', 0, 0, 0, 0),
	(18, 'REMAINING TEST', 'test again', '2025-10-01', '20:00', '2025-10-01', '20:15', NULL, NULL, NULL, NULL, 'sent', '2025-09-30 21:58:17', '2025-09-30 21:58:21', 0, 0, 0, 0),
	(19, 'Dahlah Capek', 'maka nya tidur', '2025-10-01', '20:57', '2025-10-01', '21:54', 'comfort zone', NULL, NULL, NULL, 'sent', '2025-09-30 22:55:00', '2025-09-30 22:55:05', 0, 0, 0, 0),
	(20, 'tes sub recipients', NULL, '2025-10-02', '10:00', '2025-10-02', '11:00', 'aptika', NULL, NULL, NULL, 'failed', '2025-10-01 12:49:39', '2025-10-01 12:49:45', 0, 0, 0, 0),
	(21, 'Ex maxime laboris of', 'Quisquam dolor volup', '2025-10-02', '13:47', '2025-10-02', '23:10', 'Velit fugiat quis p', NULL, NULL, NULL, 'failed', '2025-10-01 12:54:14', '2025-10-01 12:54:16', 0, 0, 0, 0),
	(23, 'Reprehenderit eaque', 'Esse possimus labo', '2025-10-02', '10:00', '2025-10-02', '12:00', 'Dolores earum aliqui', NULL, NULL, NULL, 'sent', '2025-10-01 12:58:27', '2025-10-01 12:58:37', 0, 0, 0, 0),
	(24, 'Test', 'test test test', '2025-10-02', '10:15', '2025-10-02', '11:00', 'aptika', NULL, NULL, NULL, 'sent', '2025-10-01 13:08:16', '2025-10-01 13:08:22', 0, 0, 0, 0),
	(25, 'Aut aut eum et est v', 'Voluptatem cum nulla', '2025-10-02', '10:18', '2025-10-02', '11:00', 'Nihil ex iste repreh', NULL, NULL, NULL, 'sent', '2025-10-01 13:16:39', '2025-10-01 13:16:49', 0, 0, 0, 0),
	(26, 'Minima excepteur vol', 'Architecto nihil id', '2025-10-02', '10:26', '2025-10-02', '05:07', 'Aliquid odit cum nem', NULL, NULL, NULL, 'pending', '2025-10-01 14:52:02', '2025-10-01 14:52:02', 0, 0, 0, 0),
	(27, 'Minima excepteur vol', 'Architecto nihil id', '2025-10-02', '10:26', '2025-10-02', '05:07', 'Aliquid odit cum nem', NULL, NULL, NULL, 'sent', '2025-10-01 14:53:36', '2025-10-01 14:53:40', 0, 0, 0, 0),
	(28, 'Test', 'Test', '2025-10-02', '13:38', '2025-10-02', '13:40', NULL, NULL, NULL, NULL, 'failed', '2025-10-01 16:38:37', '2025-10-01 16:38:40', 0, 0, 0, 0),
	(29, 'pipip test reminder', NULL, '2025-10-02', '15:50', '2025-10-02', '18:50', NULL, NULL, NULL, NULL, 'sent', '2025-10-01 16:50:33', '2025-10-01 17:06:31', 0, 0, 0, 0),
	(30, 'Voluptatibus officii', 'Placeat nostrud et', '2025-10-03', '06:44', '2025-10-04', '03:11', 'Numquam consequatur', NULL, NULL, NULL, 'failed', '2025-10-01 16:56:31', '2025-10-01 17:11:14', 0, 1, 0, 0),
	(31, 'Test Event - Day Reminder (Tomorrow)', 'Test event created for testing day reminder functionality', '2025-10-03', '10:00', NULL, '11:00', 'Meeting Room A', NULL, NULL, NULL, 'pending', '2025-10-01 16:57:52', '2025-10-01 17:11:18', 0, 1, 0, 0),
	(32, 'Test Event - Hour Reminder (1 hour)', 'Test event created for testing hour reminder functionality', '2025-10-02', '07:57', NULL, '08:57', 'Meeting Room B', NULL, NULL, NULL, 'pending', '2025-10-01 16:57:52', '2025-10-01 16:57:52', 0, 0, 0, 0),
	(33, 'Delectus sit laboru', 'Est anim dolor et la', '2025-10-03', '14:00', '2025-10-03', '15:00', 'Adipisci neque saepe', NULL, NULL, NULL, 'failed', '2025-10-01 16:59:27', '2025-10-01 17:11:20', 0, 1, 0, 0),
	(34, 'Et voluptatum cum a', 'Repudiandae elit ad', '2025-10-03', '14:04', '2025-10-03', '15:40', 'Quidem nobis et volu', NULL, NULL, NULL, 'sent', '2025-10-01 17:03:02', '2025-10-01 17:11:21', 0, 1, 0, 0),
	(35, 'Test Recipient Individual', 'Apakah masih ke kirim di dua nama', '2025-10-02', '16:50', '2025-10-02', '17:00', 'comfort', NULL, NULL, NULL, 'sent', '2025-10-01 19:45:59', '2025-10-01 19:46:05', 0, 0, 0, 0),
	(37, 'Review Pengembangan Website SIAKRA', 'project magang', '2025-10-02', '18:40', '2025-10-02', '19:10', 'aptika', NULL, NULL, 'DISKOMINFO', 'sent', '2025-10-01 21:37:08', '2025-10-01 21:37:13', 0, 0, 0, 0),
	(38, 'test lagi', 'saya', '2025-10-02', '19:25', '2025-10-02', '19:35', 'zona nyaman', NULL, NULL, 'aku', 'sent', '2025-10-01 22:20:45', '2025-10-01 22:21:04', 0, 0, 0, 0),
	(39, 'again', 'again again and again', '2025-10-02', '20:40', '2025-10-02', '21:00', 'gdsfasdfh', NULL, NULL, 'aku', 'sent', '2025-10-01 22:39:12', '2025-10-01 22:39:17', 0, 0, 0, 0),
	(40, 'Error accusamus aute', 'Ipsum voluptatum dol', '2025-10-03', '20:30', '2025-10-03', '21:00', 'Laborum commodi haru', NULL, NULL, 'Amet voluptatem nih', 'sent', '2025-10-01 23:21:48', '2025-10-02 00:06:55', 0, 1, 0, 0),
	(41, 'Maiores ipsam molest', 'Quod dolor expedita', '2025-10-02', '21:30', '2025-10-02', '22:00', 'Adipisci culpa simi', NULL, NULL, 'Nobis soluta aut aut', 'sent', '2025-10-01 23:23:11', '2025-10-01 23:23:15', 0, 0, 0, 0),
	(42, 'Test Event - Day Reminder (Tomorrow)', 'Test event created for testing day reminder functionality', '2025-10-03', '10:00', NULL, '11:00', 'Meeting Room A', NULL, NULL, NULL, 'pending', '2025-10-01 23:57:22', '2025-10-02 00:06:59', 0, 1, 0, 0),
	(43, 'Test Event - Hour Reminder (1 hour)', 'Test event created for testing hour reminder functionality', '2025-10-02', '14:57', NULL, '15:57', 'Meeting Room B', NULL, NULL, NULL, 'pending', '2025-10-01 23:57:22', '2025-10-01 23:57:22', 0, 0, 0, 0),
	(44, 'Test Event - Day Reminder (Tomorrow)', 'Test event created for testing day reminder functionality with custom email', '2025-10-03', '10:00', NULL, '11:00', 'Virtual Meeting Room', NULL, NULL, 'Test Department', 'sent', '2025-10-02 00:04:18', '2025-10-02 00:07:00', 0, 1, 0, 0),
	(45, 'Test Event - Hour Reminder (1 hour)', 'Test event created for testing hour reminder functionality with custom email', '2025-10-02', '15:09', NULL, '16:09', 'Virtual Conference Room', NULL, NULL, 'Test Department', 'sent', '2025-10-02 00:04:18', '2025-10-02 00:07:02', 0, 0, 1, 0),
	(46, 'Test Reminder Lagi', 'lagi dan lagi', '2025-10-03', '21:30', '2025-10-03', '22:00', 'aloha', NULL, NULL, 'TEST', 'sent', '2025-10-02 00:24:41', '2025-10-02 00:24:45', 0, 0, 0, 0),
	(47, 'upcoming 1', NULL, '2025-10-04', '08:00', '2025-10-04', '09:00', 'zone', NULL, NULL, 'aku', 'failed', '2025-10-02 12:33:26', '2025-10-02 12:33:30', 0, 0, 0, 0),
	(48, 'Upcoming 2 [Edit Feature]', 'Acara dimulai tanggal 28 Okt sampai selesai.', '2025-10-28', '12:00', '2025-10-04', '13:00', NULL, 'Diadakan di Aula', NULL, 'aku', 'sent', '2025-10-02 12:34:20', '2025-10-26 18:46:40', 0, 0, 0, 0),
	(49, 'upcoming', NULL, '2025-10-06', '14:00', '2025-10-06', '15:00', NULL, NULL, NULL, 'aku', 'failed', '2025-10-02 12:35:09', '2025-10-02 12:35:11', 0, 0, 0, 0),
	(50, 'KOPI PAGI', NULL, '2025-10-06', '09:40', '2025-10-06', '11:00', 'Janji Jiwa', NULL, NULL, 'aku', 'sent', '2025-10-05 11:37:11', '2025-10-05 12:01:44', 0, 1, 1, 0),
	(51, 'Gajadi Ngopi', NULL, '2025-10-06', '10:05', '2025-10-06', '13:00', 'Kominfo', NULL, NULL, NULL, 'sent', '2025-10-05 11:59:55', '2025-10-05 12:00:06', 0, 0, 0, 0),
	(52, 'Asperiores sequi tem', 'Dolore odio deleniti', '2025-10-07', '08:12', '2025-10-07', '09:00', 'Unde molestiae quae', NULL, NULL, 'Ad et voluptatem con', 'failed', '2025-10-06 11:11:15', '2025-10-06 11:11:21', 0, 0, 0, 0),
	(53, 'Temporibus dolore mi', 'In lorem sint sint', '2025-10-07', '08:15', '2025-10-07', '09:00', 'Maxime amet ut do d', NULL, NULL, 'Est blanditiis moll', 'failed', '2025-10-06 11:14:21', '2025-10-06 11:14:24', 0, 0, 0, 0),
	(54, 'Dolor qui sit pariat', 'Deleniti dignissimos', '2025-10-07', '08:20', '2025-10-07', '09:20', 'Amet sed sunt reic', NULL, NULL, 'Ad veniam distincti', 'failed', '2025-10-06 11:17:08', '2025-10-06 11:17:11', 0, 0, 0, 0),
	(55, 'Ex excepteur eu quo', 'Aliquip iste ea volu', '2025-10-07', '08:30', '2025-10-07', '09:00', 'Ullamco sed natus do', NULL, NULL, 'Architecto nisi tota', 'failed', '2025-10-06 11:27:24', '2025-10-06 11:27:27', 0, 0, 0, 0),
	(56, 'Voluptatem quia con', 'Illo duis nihil dese', '2025-10-07', '08:40', '2025-10-07', '09:00', 'Quam laborum optio', NULL, NULL, 'Earum minus officia', 'sent', '2025-10-06 11:33:46', '2025-10-06 11:34:01', 0, 0, 0, 0),
	(57, 'Sed aute quos atque', 'Laudantium quis occ', '2025-10-07', '09:55', '2025-10-07', '10:20', 'Sit dolore proident', NULL, NULL, 'Consectetur asperna', 'sent', '2025-10-06 11:54:13', '2025-10-06 11:54:17', 0, 0, 0, 0),
	(58, 'Beatae qui dolore no', 'Non ea neque eos dol', '2025-10-07', '09:00', '2025-10-07', '10:00', 'Ad sed doloremque ni', NULL, NULL, 'Vitae omnis ea ab re', 'failed', '2025-10-06 11:56:03', '2025-10-06 11:56:13', 0, 0, 0, 0),
	(59, 'Temporibus nostrud e', 'Reprehenderit quis', '2025-10-09', '21:41', '2025-10-09', '22:47', 'Id ipsam eu rerum qu', NULL, NULL, 'Natus ducimus aliqu', 'sent', '2025-10-06 12:12:33', '2025-10-06 12:12:38', 0, 0, 0, 0),
	(60, 'Omnis eum ratione do', 'Consequat Excepturi', '1999-09-25', '22:01', '2003-03-03', '21:39', 'Earum porro hic ex f', NULL, NULL, 'Tempore omnis dolor', 'sent', '2025-10-06 12:13:17', '2025-10-06 12:13:21', 0, 0, 0, 0),
	(61, 'Test Edit Agenda', 'Accusantium iste acc', '2025-10-27', '10:15', '2025-12-23', '17:20', 'Anim laborum Nisi v', NULL, NULL, 'Aut voluptas eos qu', 'sent', '2025-10-06 12:14:18', '2025-10-26 20:06:27', 0, 0, 0, 1),
	(62, 'Fugit voluptas dolo', 'Esse dolore iste non', '2025-01-29', '05:30', '2025-05-14', '04:25', 'Aut pariatur Nisi d', NULL, NULL, 'Deserunt similique m', 'sent', '2025-10-06 12:16:28', '2025-10-06 12:16:33', 0, 0, 0, 0),
	(63, 'In corporis non mini', 'Laboris necessitatib', '2025-01-18', '04:52', '2025-05-11', '04:57', 'Eligendi aut consect', NULL, NULL, 'Nostrud commodo modi', 'sent', '2025-10-06 12:16:49', '2025-10-06 12:16:54', 0, 0, 0, 0),
	(64, 'Laboris ea repudiand', 'Incidunt at do in i', '2025-04-26', '16:14', '2025-05-29', '18:59', 'Dolor nisi incididun', NULL, NULL, 'Elit dolor cillum a', 'failed', '2025-10-06 13:20:42', '2025-10-06 13:20:44', 0, 0, 0, 0),
	(67, 'Ea commodo aliquip q', 'Adipisicing rerum id', '2025-10-15', '23:05', '2025-10-15', '00:00', 'Qui consequatur null', NULL, NULL, 'Delectus ut dolorem', 'sent', '2025-10-07 12:31:13', '2025-10-09 08:01:42', 0, 0, 0, 0),
	(68, 'Quo pariatur A ipsu', 'Ea delectus dolor q', '2025-10-08', '01:41', '2025-10-08', '23:55', 'Necessitatibus dolor', NULL, NULL, 'Quos odio quidem rep', 'failed', '2025-10-07 12:45:08', '2025-10-07 12:45:10', 0, 0, 0, 0),
	(69, 'Voluptatem sit volu', 'Elit qui voluptas d', '2025-10-08', '02:56', '2025-10-08', '13:54', 'Quibusdam aut labore', NULL, NULL, 'Quo similique proide', 'failed', '2025-10-07 12:45:54', '2025-10-07 12:45:56', 0, 0, 0, 0),
	(70, 'Aperiam quae eu quia', 'Commodi ad qui quia', '2025-05-24', '17:24', '2025-06-14', '03:36', 'Odio consequat Dign', NULL, NULL, 'Optio mollitia beat', 'failed', '2025-10-07 12:46:22', '2025-10-07 12:46:24', 0, 0, 0, 0),
	(71, 'Excepturi id dolores', 'Ut ut eos accusamus', '2025-08-08', '10:45', '2025-08-12', '08:10', 'Blanditiis perspicia', NULL, NULL, 'Voluptatem Veritati', 'failed', '2025-10-07 12:47:23', '2025-10-07 12:47:26', 0, 0, 0, 0),
	(72, 'Debitis ab ea labori', 'Ut occaecat explicab', '2025-10-08', '10:55', '2025-10-08', '12:43', 'Neque similique prov', NULL, NULL, 'Illo ullam voluptati', 'pending', '2025-10-07 12:49:16', '2025-10-07 12:49:16', 0, 0, 0, 0),
	(73, 'Alias et eu mollit s', 'Quam ut est dolor d', '2025-10-08', '19:24', '2025-10-08', '20:39', 'Quam quis qui corrup Ut nisi tempor nemo  Deskripsi Quam ut est dolor d Quam ut est dolor d​ Tanggal Mulai  30/05/2025 Waktu Mulai', NULL, NULL, 'Ut nisi tempor nemo', 'failed', '2025-10-07 12:50:24', '2025-10-07 12:50:26', 0, 0, 0, 0),
	(74, 'Reiciendis optio au', 'Mollit et illum sus', '2025-10-08', '07:19', '2025-10-08', '14:02', 'Corporis irure expli', NULL, NULL, 'Ducimus quia exerci', 'failed', '2025-10-07 12:51:17', '2025-10-07 12:51:19', 0, 0, 0, 0),
	(75, 'Soluta qui dolores m', 'Tempora quidem ea bl', '2025-10-08', '04:03', '2025-10-08', '20:55', 'Eaque optio praesen', NULL, NULL, 'Et dolorum nisi in o', 'failed', '2025-10-07 12:51:48', '2025-10-07 12:51:50', 0, 0, 0, 0),
	(76, 'Voluptatem ut fugiat', 'Sunt minus ut vel ni', '2025-10-08', '09:48', '2025-10-08', '00:24', 'Tempor voluptate eos', NULL, NULL, 'Voluptatem vero volu', 'failed', '2025-10-07 12:52:16', '2025-10-07 12:52:18', 0, 0, 0, 0),
	(77, 'Labore alias digniss', 'Odit nostrum magni v', '2025-10-08', '02:05', '2025-10-08', '22:03', 'Harum aut ab minima', NULL, NULL, 'Tempor alias laborum', 'failed', '2025-10-07 12:53:02', '2025-10-07 12:53:04', 0, 0, 0, 0),
	(78, 'Test AIRA BOT', 'testing bot', '2025-10-09', '10:50', '2025-10-09', '11:00', 'aptika', NULL, NULL, 'aku', 'sent', '2025-10-08 12:47:30', '2025-10-08 12:47:40', 0, 0, 0, 0),
	(79, 'Natus et commodo arc', 'Minus culpa error i', '2025-10-10', '10:00', '2025-10-10', '12:00', 'Cupidatat facere qui', NULL, NULL, 'Cupidatat voluptate', 'pending', '2025-10-08 13:20:18', '2025-10-08 13:20:18', 0, 0, 0, 0),
	(80, 'Natus et commodo arc', 'Minus culpa error i', '2025-10-10', '10:00', '2025-10-10', '12:00', 'Cupidatat facere qui', NULL, NULL, 'Cupidatat voluptate', 'sent', '2025-10-08 13:21:48', '2025-10-08 13:21:52', 0, 0, 0, 0),
	(81, 'Test Reminder Again', 'Nam repudiandae mini', '2025-10-10', '11:40', '2025-10-10', '12:00', 'Ratione quis dolorem', NULL, NULL, 'Aut sunt dolore reru', 'sent', '2025-10-08 13:23:41', '2025-10-08 13:23:44', 0, 0, 0, 0),
	(82, 'Test Hour Reminder', 'Irure qui fugiat et', '2025-10-09', '11:30', '2025-10-09', '12:00', 'Illum cillum perfer', NULL, NULL, 'Consectetur velit', 'sent', '2025-10-08 13:24:53', '2025-10-08 13:24:57', 0, 0, 0, 0),
	(83, 'Irure tempore repel', 'Dolore pariatur Qui', '2025-10-09', '11:47', '2025-10-09', '12:00', 'Tempora commodi fuga', NULL, NULL, 'Expedita excepteur m', 'sent', '2025-10-08 13:42:36', '2025-10-08 13:42:40', 0, 0, 0, 0),
	(84, 'Test 1111', 'Eius deleniti ut ad', '2025-10-09', '12:10', '2025-10-09', '13:00', 'Esse quis alias in', NULL, NULL, 'Ut aut ad qui doloru', 'sent', '2025-10-08 21:05:59', '2025-10-08 21:06:03', 0, 0, 0, 0),
	(85, 'Test 1001', 'Nulla rerum qui cons', '2025-10-09', '12:17', '2025-10-09', '13:00', 'Qui sed ratione dolo', NULL, NULL, 'Corporis sint assume', 'sent', '2025-10-08 21:14:37', '2025-10-08 21:14:41', 0, 0, 0, 0),
	(86, 'Test Buat Acara', 'as a admin', '2025-10-09', '22:15', '2025-10-09', '22:30', 'p', NULL, NULL, 'aku', 'sent', '2025-10-09 08:05:41', '2025-10-09 08:05:52', 0, 0, 0, 0),
	(87, 'Voluptatem aliquip', 'Est incidunt dolor', '2025-10-10', '09:00', '2025-10-10', '10:00', 'Asperiores autem qui', NULL, NULL, 'Reprehenderit praese', 'sent', '2025-10-09 13:46:36', '2025-10-09 13:47:19', 0, 0, 0, 0),
	(88, 'Corrupti sint aperi', 'Deserunt earum dolor', '2025-10-10', '09:49', '2025-10-10', '12:35', 'Dolor ex corporis co', NULL, NULL, 'Consequatur eius rem', 'failed', '2025-10-09 18:43:43', '2025-10-09 18:43:47', 0, 0, 0, 0),
	(89, 'Corrupti sint aperi', 'Deserunt earum dolor', '2025-10-10', '09:49', '2025-10-10', '12:35', 'Dolor ex corporis co', NULL, NULL, 'Consequatur eius rem', 'failed', '2025-10-09 18:43:47', '2025-10-09 18:43:49', 0, 0, 0, 0),
	(90, 'Testing Project SIAKRA', NULL, '2025-10-10', '10:00', '2025-10-10', '11:00', 'aptika', NULL, NULL, 'anak magang', 'failed', '2025-10-09 19:44:30', '2025-10-09 19:44:32', 0, 0, 0, 0),
	(91, 'Weekend Session', 'dari pagi sampai pagi', '2025-10-11', '04:30', '2025-10-11', '19:30', 'home sweet home', 'bawa camilan, softdrink, dan perlengkapan sholat', NULL, 'rumah', 'failed', '2025-10-09 20:40:21', '2025-10-09 20:40:24', 0, 0, 0, 0),
	(92, 'Est iure quam volup', 'Vitae recusandae Ve', '2025-10-13', '12:01', '2025-10-13', '19:11', 'Quaerat ad qui labor', 'Fugiat nihil aut qu', NULL, 'Laudantium dicta cu', 'failed', '2025-10-12 18:18:03', '2025-10-12 18:18:10', 0, 0, 0, 0),
	(93, 'Laborum molestiae cu', 'Inventore neque repu', '2025-10-14', '19:54', '2025-10-17', '10:30', 'Pariatur Et laudant', 'Deserunt nisi sunt t', NULL, 'Sunt qui sed aut pro', 'failed', '2025-10-12 18:18:58', '2025-10-12 18:19:01', 0, 0, 0, 0),
	(94, 'Non Nam eum ad non', 'Error reprehenderit', '2025-10-13', '05:54', '2025-10-13', '07:00', 'Adipisci corporis ea', 'Assumenda provident', NULL, 'Nesciunt incididunt', 'failed', '2025-10-12 20:52:11', '2025-10-12 20:52:14', 0, 0, 0, 0),
	(95, 'Odit consequat Ea q', 'Omnis amet voluptat', '2025-10-13', '00:09', '2025-10-13', '02:00', 'Inventore voluptas i', 'Eiusmod nulla invent', NULL, 'Assumenda qui ipsum', 'failed', '2025-10-12 20:52:41', '2025-10-12 20:52:43', 0, 0, 0, 0),
	(96, 'Dolores numquam cons', 'Consequuntur explica', '2025-10-13', '14:59', '2025-10-13', '19:58', 'Laboris et mollit bl', 'Saepe veritatis est', NULL, 'Dolor possimus cons', 'sent', '2025-10-12 21:04:23', '2025-10-12 21:04:29', 0, 0, 0, 0),
	(97, 'Rapat Koordinasi Pembahasan Pemenuhan Dokumen dan Bukti Dukung Tindak Lanjut Rekomendasi AKIP TW III', 'Dalam rangka menindaklanjuti surat', '2025-10-14', '08:30', '2025-10-14', '16:00', 'Ruang Rapat Bagian Organisasi SETDA', 'Undangan', NULL, 'Sekretariat Daerah', 'sent', '2025-10-12 21:34:57', '2025-10-12 21:35:09', 0, 0, 0, 0),
	(98, 'Ea commodo voluptate', 'Est delectus id la', '2025-10-13', '06:00', '2025-10-13', '22:03', 'Voluptatum ea in exc', 'Rem voluptate numqua', NULL, 'Doloremque qui facil', 'sent', '2025-10-13 01:35:43', '2025-10-13 01:35:48', 0, 0, 0, 0),
	(100, 'Test Document PDF', 'Voluptas aut enim au', '2025-10-13', '18:02', '2025-10-13', '00:45', 'Hic velit ducimus', 'Qui consequatur sint', 'documents/1760347763_1760346358_Surat-Pengantar-PKN-1757471525 (4).pdf', 'Aliquip exercitation', 'sent', '2025-10-13 02:29:23', '2025-10-13 02:29:28', 0, 0, 0, 0),
	(102, 'Perspiciatis quos v', 'Omnis dignissimos as', '2025-10-17', '21:39', '2025-10-17', '06:02', 'Velit ut velit aliq', 'Voluptate sunt sit', NULL, 'Proident et earum a', 'sent', '2025-10-16 18:43:33', '2025-10-16 18:43:39', 0, 0, 0, 0),
	(103, 'Sit blanditiis et do', 'Aliquam delectus la', '2025-02-14', '18:53', '2025-02-28', '05:16', 'Soluta amet possimu', 'In commodo ab impedi', NULL, 'Nostrud voluptas ips', 'failed', '2025-10-19 19:42:51', '2025-10-19 19:42:55', 0, 0, 0, 0),
	(104, 'Id recusandae Reru', 'Ut qui et distinctio', '2025-10-20', '07:47', '2025-10-20', '03:19', 'Consequatur provide', 'Quae maiores digniss', NULL, 'Asperiores iure lore', 'failed', '2025-10-19 19:45:11', '2025-10-19 19:45:14', 0, 0, 0, 0),
	(105, 'Incididunt laborum', 'Soluta non est offic', '2025-10-20', '11:22', '2025-10-20', '12:43', 'Alias aut illum arc', 'Aute et enim et cons', NULL, 'Magna enim esse est', 'failed', '2025-10-19 21:08:08', '2025-10-19 21:08:12', 0, 0, 0, 0),
	(106, 'Dolorem impedit seq', 'Ut libero dolor enim', '2025-10-21', '11:26', '2025-10-21', '13:27', 'Voluptate mollitia d', 'Ad praesentium et ve', NULL, 'Nesciunt suscipit i', 'failed', '2025-10-19 21:10:12', '2025-10-19 21:10:18', 0, 0, 0, 0),
	(107, 'TES 09:21', 'Sed aut omnis esse', '2025-10-27', '09:55', '2025-10-28', '14:05', 'Est asperiores venia', 'Neque debitis invent', NULL, 'Eaque hic ipsam et c', 'sent', '2025-10-26 19:21:25', '2025-10-26 20:09:43', 0, 0, 0, 0),
	(108, 'Test s/d selesai', 'Magna neque dolorem', '2025-10-27', '22:17', '2025-10-28', '07:21', 'Quia tempore quod q', 'Neque quas dolorem t', NULL, 'Eligendi numquam cul', 'sent', '2025-10-26 20:27:47', '2025-10-26 20:27:53', 0, 0, 0, 1),
	(109, 'Test Time S/D SELESAI', 'Dolorem non occaecat', '2025-10-27', '12:23', '2025-10-28', NULL, 'Enim tenetur quia al', 'Dolor commodo optio', NULL, 'Eum ullam neque volu', 'sent', '2025-10-26 20:41:51', '2025-10-26 20:41:57', 0, 0, 0, 1),
	(110, 'Test 13.31', 'Nihil debitis non ma', '2025-10-27', '15:48', '2025-10-27', '18:00', 'Id quas dolorem ulla', 'Dolore aut quo id in', NULL, 'Vero pariatur Velit', 'sent', '2025-10-26 23:31:14', '2025-10-26 23:44:39', 0, 0, 0, 1),
	(112, 'Vero aut odio est ma', 'Repudiandae quia ali', '2025-10-27', '18:38', '2025-10-28', NULL, 'Quia doloribus non s', 'Consequat Et dolor', NULL, 'Distinctio Distinct', 'sent', '2025-10-27 02:44:32', '2025-10-27 03:05:24', 0, 0, 0, 1),
	(113, 'Voluptatem quo id a', 'Non ducimus dicta m', '2025-03-09', '10:58', '2025-08-24', '21:46', 'Ea minim asperiores', 'Dolore quasi accusam', NULL, 'Asperiores non digni', 'sent', '2025-10-27 03:14:32', '2025-10-27 03:14:37', 0, 0, 0, 0),
	(114, 'Autem rem culpa esse', 'Adipisicing quo in e', '2025-10-27', '17:20', '2025-10-27', '18:00', 'Quis necessitatibus', 'Totam suscipit sit s', NULL, 'Voluptas in consequa', 'sent', '2025-10-27 03:15:35', '2025-10-27 03:15:39', 0, 0, 0, 0),
	(115, 'Laborum Veniam vol', 'Fuga Dolores obcaec', '2025-10-27', '18:22', '2025-10-27', NULL, 'Ea qui ipsum at poss', 'Rem temporibus magna', NULL, 'Impedit quibusdam v', 'sent', '2025-10-27 03:21:16', '2025-10-27 04:18:14', 0, 0, 0, 1),
	(116, 'Test Disposisi Kosong', 'Voluptatem officiis', '2025-10-27', '19:00', '2025-10-27', NULL, 'Ex eius dolores dolo', 'Quisquam iste ea ali', NULL, 'Adipisicing necessit', 'pending', '2025-10-27 03:34:34', '2025-10-27 04:16:52', 0, 0, 0, 1),
	(119, 'Test Dipo Kosong', 'blablabla', '2025-10-27', '18:30', '2025-10-27', NULL, 'zona nyaman', NULL, NULL, 'aku', 'pending', '2025-10-27 04:16:26', '2025-10-27 04:16:26', 0, 0, 0, 1),
	(120, 'Test Update Document', 'bebas', '2025-10-28', '08:00', '2025-10-28', NULL, 'aptika', NULL, 'documents/1761585220_Lembar Pengesahan.pdf', 'aku', 'sent', '2025-10-27 10:13:40', '2025-10-27 10:13:40', 0, 0, 0, 1),
	(122, 'Consectetur nostrud', 'Exercitation ab in i', '2025-10-28', '00:33', '2025-10-28', NULL, 'Id alias neque in la', 'Qui dolores aliquip', NULL, 'Fugit provident co', 'pending', '2025-10-27 18:46:21', '2025-10-27 18:46:21', 0, 0, 0, 1),
	(123, 'Test Merge Pegawai to Users', 'Voluptas ea vel volu', '2025-10-29', '11:00', '2025-10-29', NULL, 'Velit ullam consequu', 'Non ullam sed eu fug', NULL, 'Voluptatem Inventor', 'sent', '2025-10-28 20:57:42', '2025-10-28 23:06:15', 0, 0, 0, 1),
	(124, 'Testing Agenda Saya', 'Cupidatat ullam dolo', '2025-10-30', '08:20', '2025-10-30', NULL, 'Consequuntur aut bla', 'Illo similique est e', NULL, 'Repudiandae eaque lo', 'failed', '2025-10-29 17:47:45', '2025-10-29 17:47:53', 0, 0, 0, 1),
	(125, 'TES ABSENSI KEHADIRAN', 'Digunakan untuk melakukan pengecekan', '2025-11-03', '09:00', '2025-11-04', NULL, 'Ruang Rapat APTIKA', 'Membawa Laptop', NULL, 'Dinas Lingkungan Hidup', 'sent', '2025-11-03 02:54:01', '2025-11-03 02:54:01', 0, 0, 0, 1),
	(126, 'TES 11:26', 'Ini untuk mencoba', '2025-11-03', '12:00', '2025-11-04', NULL, 'Ruang Rapat APTIKA', 'Harap membawa laptop', NULL, 'Dinas Lingkungan Hidup', 'sent', '2025-11-03 04:28:57', '2025-11-03 04:28:57', 0, 0, 0, 1),
	(127, 'TES NAURA SENDIRI', NULL, '2025-11-13', '12:00', '2025-11-13', NULL, 'Ruang Rapat APTIKA', 'Bawa Laptop', NULL, 'Dinas Lingkungan Hidup', 'sent', '2025-11-13 02:49:00', '2025-11-13 02:49:00', 0, 0, 0, 1),
	(128, 'TES 17/11 (1)', NULL, '2025-11-17', '10:00', '2025-11-17', NULL, 'Ruang Rapat APTIKA', 'Membawa Laptop', 'documents/1763345367_SURAT PERNYATAAN IMPLEMENTASI KEGIATAN MOBILITAS AKADEMIK.pdf', 'Dinas Lingkungan Hidup', 'sent', '2025-11-17 02:09:28', '2025-11-17 02:09:29', 0, 0, 0, 1),
	(129, 'MENCOBA JUDUL YANG PANJANG NANTI HASILNYA APAKAH NUMPUK', NULL, '2025-11-18', '11:00', '2025-11-19', NULL, 'Ruang Rapat APTIKA', 'Membawa perlengkapan sholat', 'documents/1763345439_FORMAT PENILAIAN PKL MAGANG (MIPA).pdf', 'Dinas Lingkungan Hidup', 'sent', '2025-11-17 02:10:39', '2025-11-17 02:10:39', 0, 0, 0, 1),
	(130, 'TES 17/11 2', NULL, '2025-11-17', '12:00', '2025-11-17', '15:00', 'Ruang Rapat APTIKA', NULL, NULL, 'Dinas Lingkungan Hidup', 'sent', '2025-11-17 03:35:19', '2025-11-17 03:35:19', 0, 0, 0, 0);

-- Dumping structure for table agenda_event.event_attendances
CREATE TABLE IF NOT EXISTS `event_attendances` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `event_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'attended',
  `transferred_to_user_id` bigint unsigned DEFAULT NULL,
  `transferred_at` timestamp NULL DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `event_attendances_event_id_index` (`event_id`),
  KEY `event_attendances_user_id_index` (`user_id`),
  KEY `event_attendances_transferred_to_user_id_index` (`transferred_to_user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table agenda_event.event_attendances: ~9 rows (approximately)
INSERT INTO `event_attendances` (`id`, `event_id`, `user_id`, `status`, `transferred_to_user_id`, `transferred_at`, `notes`, `created_at`, `updated_at`) VALUES
	(1, 124, 69, 'attended', NULL, NULL, 'nhhuuh', '2025-11-03 01:33:41', '2025-11-14 08:29:29'),
	(2, 125, 14, 'transferred', 56, '2025-11-03 03:11:57', NULL, '2025-11-03 02:57:10', '2025-11-03 03:11:57'),
	(3, 125, 56, 'attended', NULL, NULL, 'Hari ini membahasa agenda TESTING WEBSITE SIAKRA', '2025-11-03 03:34:22', '2025-11-03 03:35:31'),
	(4, 126, 14, 'attended', NULL, NULL, 'Hari ini saya belajar bahwa menjadi setia itu tenang dan bisa masuk surga', '2025-11-03 04:29:45', '2025-11-03 04:31:04'),
	(5, 126, 56, 'attended', NULL, NULL, 'Lorem Ipsum is a type of placeholder text commonly used in design, publishing, and web development. It originates from sections 1.10.32 and 1.10.33 of Cicero\'s work "de Finibus Bonorum et Malorum," written in 45 BC, and has been the industry standard for dummy text since the 16th century. The standard text begins with "Lorem ipsum dolor sit amet," and it serves to demonstrate visual elements in a layout without the distraction of meaningful content. In the digital age, it was popularized in the mid-1980s by Aldus for use in desktop publishing programs like PageMaker. You can easily generate Lorem Ipsum text using various online generators.', '2025-11-03 04:43:12', '2025-11-03 04:55:29'),
	(6, 128, 14, 'completed', NULL, NULL, NULL, '2025-11-17 03:05:56', '2025-11-17 03:10:44'),
	(7, 128, 69, 'completed', NULL, NULL, NULL, '2025-11-17 03:13:39', '2025-11-17 03:14:00'),
	(8, 130, 14, 'attended', NULL, NULL, NULL, '2025-11-17 03:36:32', '2025-11-17 03:40:08'),
	(9, 131, 14, 'attended', NULL, NULL, NULL, '2025-11-17 03:40:21', '2025-11-17 03:40:21');

-- Dumping structure for table agenda_event.event_attendance_documents
CREATE TABLE IF NOT EXISTS `event_attendance_documents` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `event_attendance_id` bigint unsigned NOT NULL,
  `event_id` bigint unsigned NOT NULL,
  `uploaded_by` bigint unsigned NOT NULL,
  `path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `original_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mime_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` bigint DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `event_attendance_documents_event_attendance_id_index` (`event_attendance_id`),
  KEY `event_attendance_documents_event_id_index` (`event_id`),
  KEY `event_attendance_documents_uploaded_by_index` (`uploaded_by`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table agenda_event.event_attendance_documents: ~8 rows (approximately)
INSERT INTO `event_attendance_documents` (`id`, `event_attendance_id`, `event_id`, `uploaded_by`, `path`, `original_name`, `mime_type`, `size`, `created_at`, `updated_at`) VALUES
	(1, 3, 125, 56, 'attendance_documents/125/1762140931_6908230377953_EDY_DWI_WAHYUDI_PLKS.docx', 'EDY DWI WAHYUDI PLKS.docx', 'application/vnd.openxmlformats-officedocument.wordprocessingml.document', 242521, '2025-11-03 03:35:33', '2025-11-03 03:35:33'),
	(2, 3, 125, 56, 'attendance_documents/125/1762140933_6908230564369_EDY_DWI_WAHYUDI_PLKS.pdf', 'EDY DWI WAHYUDI PLKS.pdf', 'application/pdf', 362046, '2025-11-03 03:35:33', '2025-11-03 03:35:33'),
	(3, 3, 125, 56, 'attendance_documents/125/1762140933_6908230566e80_WhatsApp_Image_2025-10-30_at_10.17.57.jpeg', 'WhatsApp Image 2025-10-30 at 10.17.57.jpeg', 'image/jpeg', 177894, '2025-11-03 03:35:33', '2025-11-03 03:35:33'),
	(4, 4, 126, 14, 'attendance_documents/126/1762144264_69083008ab66e_jepreto-hd-1761549684674.png', 'jepreto-hd-1761549684674.png', 'image/png', 10415394, '2025-11-03 04:31:04', '2025-11-03 04:31:04'),
	(5, 4, 126, 14, 'attendance_documents/126/1762144264_69083008ba0ff_jepreto-hd-1761549625098.png', 'jepreto-hd-1761549625098.png', 'image/png', 7441375, '2025-11-03 04:31:04', '2025-11-03 04:31:04'),
	(6, 5, 126, 56, 'attendance_documents/126/1762145729_690835c168a16_EDY_DWI_WAHYUDI_PLKS.docx', 'EDY DWI WAHYUDI PLKS.docx', 'application/vnd.openxmlformats-officedocument.wordprocessingml.document', 242521, '2025-11-03 04:55:29', '2025-11-03 04:55:29'),
	(7, 5, 126, 56, 'attendance_documents/126/1762145729_690835c173368_EDY_DWI_WAHYUDI_PLKS.pdf', 'EDY DWI WAHYUDI PLKS.pdf', 'application/pdf', 362046, '2025-11-03 04:55:29', '2025-11-03 04:55:29'),
	(8, 5, 126, 56, 'attendance_documents/126/1762145729_690835c175b6e_WhatsApp_Image_2025-10-30_at_10.17.57.jpeg', 'WhatsApp Image 2025-10-30 at 10.17.57.jpeg', 'image/jpeg', 177894, '2025-11-03 04:55:29', '2025-11-03 04:55:29');

-- Dumping structure for table agenda_event.event_completions
CREATE TABLE IF NOT EXISTS `event_completions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `event_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `notulen` text COLLATE utf8mb4_unicode_ci,
  `files` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `event_completions_event_id_index` (`event_id`),
  KEY `event_completions_user_id_index` (`user_id`),
  CONSTRAINT `event_completions_event_id_foreign` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE CASCADE,
  CONSTRAINT `event_completions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table agenda_event.event_completions: ~0 rows (approximately)

-- Dumping structure for table agenda_event.event_recipients
CREATE TABLE IF NOT EXISTS `event_recipients` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `event_id` bigint unsigned NOT NULL,
  `pegawai_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `event_recipients_event_id_pegawai_id_unique` (`event_id`,`pegawai_id`),
  KEY `event_recipients_pegawai_id_foreign` (`pegawai_id`),
  CONSTRAINT `event_recipients_event_id_foreign` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE CASCADE,
  CONSTRAINT `event_recipients_pegawai_id_foreign` FOREIGN KEY (`pegawai_id`) REFERENCES `pegawai` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=227 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table agenda_event.event_recipients: ~0 rows (approximately)

-- Dumping structure for table agenda_event.event_user_recipients
CREATE TABLE IF NOT EXISTS `event_user_recipients` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `event_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `event_user_recipients_event_id_user_id_unique` (`event_id`,`user_id`),
  KEY `event_user_recipients_event_id_index` (`event_id`),
  KEY `event_user_recipients_user_id_index` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table agenda_event.event_user_recipients: ~10 rows (approximately)
INSERT INTO `event_user_recipients` (`id`, `event_id`, `user_id`, `created_at`, `updated_at`) VALUES
	(1, 123, 56, NULL, NULL),
	(2, 124, 69, NULL, NULL),
	(4, 125, 56, NULL, NULL),
	(5, 126, 14, NULL, NULL),
	(6, 126, 56, NULL, NULL),
	(7, 127, 14, NULL, NULL),
	(9, 128, 14, NULL, NULL),
	(10, 129, 56, NULL, NULL),
	(11, 129, 14, NULL, NULL),
	(12, 128, 69, NULL, NULL),
	(13, 130, 14, NULL, NULL),
	(14, 131, 14, NULL, NULL);

-- Dumping structure for table agenda_event.failed_jobs
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table agenda_event.failed_jobs: ~0 rows (approximately)
INSERT INTO `failed_jobs` (`id`, `uuid`, `connection`, `queue`, `payload`, `exception`, `failed_at`) VALUES
	(5, '0f9b82c6-a78d-4230-8d42-750ff655d43f', 'database', 'default', '{"uuid":"0f9b82c6-a78d-4230-8d42-750ff655d43f","displayName":"App\\\\Jobs\\\\SendEventReminderJob","job":"Illuminate\\\\Queue\\\\CallQueuedHandler@call","maxTries":null,"maxExceptions":null,"failOnTimeout":false,"backoff":null,"timeout":null,"retryUntil":null,"data":{"commandName":"App\\\\Jobs\\\\SendEventReminderJob","command":"O:29:\\"App\\\\Jobs\\\\SendEventReminderJob\\":3:{s:8:\\"\\u0000*\\u0000event\\";O:45:\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\":5:{s:5:\\"class\\";s:16:\\"App\\\\Models\\\\Event\\";s:2:\\"id\\";i:51;s:9:\\"relations\\";a:1:{i:0;s:10:\\"recipients\\";}s:10:\\"connection\\";s:5:\\"mysql\\";s:15:\\"collectionClass\\";N;}s:15:\\"\\u0000*\\u0000reminderType\\";s:4:\\"hour\\";s:5:\\"delay\\";O:13:\\"Carbon\\\\Carbon\\":3:{s:4:\\"date\\";s:26:\\"2025-10-06 09:05:00.000000\\";s:13:\\"timezone_type\\";i:3;s:8:\\"timezone\\";s:3:\\"UTC\\";}}"},"createdAt":1759716006,"delay":25494}', 'Exception: Job is incomplete class: {"__PHP_Incomplete_Class_Name":"App\\\\Jobs\\\\SendEventReminderJob","delay":"2025-10-06T09:05:00.000000Z"} in C:\\PKN\\project-magang\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\CallQueuedHandler.php:115\nStack trace:\n#0 C:\\PKN\\project-magang\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\CallQueuedHandler.php(68): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware(Object(Illuminate\\Queue\\Jobs\\DatabaseJob), Object(__PHP_Incomplete_Class))\n#1 C:\\PKN\\project-magang\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Jobs\\Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call(Object(Illuminate\\Queue\\Jobs\\DatabaseJob), Array)\n#2 C:\\PKN\\project-magang\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Worker.php(451): Illuminate\\Queue\\Jobs\\Job->fire()\n#3 C:\\PKN\\project-magang\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Worker.php(401): Illuminate\\Queue\\Worker->process(\'database\', Object(Illuminate\\Queue\\Jobs\\DatabaseJob), Object(Illuminate\\Queue\\WorkerOptions))\n#4 C:\\PKN\\project-magang\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Worker.php(187): Illuminate\\Queue\\Worker->runJob(Object(Illuminate\\Queue\\Jobs\\DatabaseJob), \'database\', Object(Illuminate\\Queue\\WorkerOptions))\n#5 C:\\PKN\\project-magang\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Console\\WorkCommand.php(148): Illuminate\\Queue\\Worker->daemon(\'database\', \'default\', Object(Illuminate\\Queue\\WorkerOptions))\n#6 C:\\PKN\\project-magang\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Console\\WorkCommand.php(131): Illuminate\\Queue\\Console\\WorkCommand->runWorker(\'database\', \'default\')\n#7 C:\\PKN\\project-magang\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#8 C:\\PKN\\project-magang\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#9 C:\\PKN\\project-magang\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure(Object(Closure))\n#10 C:\\PKN\\project-magang\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod(Object(Illuminate\\Foundation\\Application), Array, Object(Closure))\n#11 C:\\PKN\\project-magang\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Container.php(836): Illuminate\\Container\\BoundMethod::call(Object(Illuminate\\Foundation\\Application), Array, Array, NULL)\n#12 C:\\PKN\\project-magang\\vendor\\laravel\\framework\\src\\Illuminate\\Console\\Command.php(211): Illuminate\\Container\\Container->call(Array)\n#13 C:\\PKN\\project-magang\\vendor\\symfony\\console\\Command\\Command.php(318): Illuminate\\Console\\Command->execute(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Illuminate\\Console\\OutputStyle))\n#14 C:\\PKN\\project-magang\\vendor\\laravel\\framework\\src\\Illuminate\\Console\\Command.php(180): Symfony\\Component\\Console\\Command\\Command->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Illuminate\\Console\\OutputStyle))\n#15 C:\\PKN\\project-magang\\vendor\\symfony\\console\\Application.php(1110): Illuminate\\Console\\Command->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#16 C:\\PKN\\project-magang\\vendor\\symfony\\console\\Application.php(359): Symfony\\Component\\Console\\Application->doRunCommand(Object(Illuminate\\Queue\\Console\\WorkCommand), Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#17 C:\\PKN\\project-magang\\vendor\\symfony\\console\\Application.php(194): Symfony\\Component\\Console\\Application->doRun(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#18 C:\\PKN\\project-magang\\vendor\\laravel\\framework\\src\\Illuminate\\Foundation\\Console\\Kernel.php(197): Symfony\\Component\\Console\\Application->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#19 C:\\PKN\\project-magang\\vendor\\laravel\\framework\\src\\Illuminate\\Foundation\\Application.php(1235): Illuminate\\Foundation\\Console\\Kernel->handle(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#20 C:\\PKN\\project-magang\\artisan(16): Illuminate\\Foundation\\Application->handleCommand(Object(Symfony\\Component\\Console\\Input\\ArgvInput))\n#21 {main}', '2025-10-08 12:45:57');

-- Dumping structure for table agenda_event.jobs
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table agenda_event.jobs: ~0 rows (approximately)

-- Dumping structure for table agenda_event.job_batches
CREATE TABLE IF NOT EXISTS `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table agenda_event.job_batches: ~0 rows (approximately)

-- Dumping structure for table agenda_event.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table agenda_event.migrations: ~21 rows (approximately)
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '0001_01_01_000000_create_users_table', 1),
	(2, '0001_01_01_000001_create_cache_table', 1),
	(3, '0001_01_01_000002_create_jobs_table', 1),
	(4, '2025_09_29_023536_create_events_table', 1),
	(5, '2025_10_01_110334_add_bidang_to_users_table', 2),
	(6, '2025_10_01_111635_update_reminder_sent_default_in_events_table', 3),
	(7, '2025_10_02_014854_create_pegawai_table', 4),
	(8, '2025_10_02_014939_create_event_recipients_table', 4),
	(9, '2025_10_02_020100_remove_nip_from_pegawai_table', 5),
	(11, '2025_10_02_064451_add_reminder_fields_to_events_table', 6),
	(12, '2025_10_02_112646_add_asal_surat_to_events_table', 7),
	(13, '2025_10_09_191609_add_role_to_users_table', 8),
	(14, '2025_10_10_100759_add_keterangan_to_events_table', 9),
	(15, '2025_10_13_155455_add_document_path_to_events_table', 10),
	(16, '2025_10_02_020115_remove_nip_from_pegawai_table', 11),
	(17, '2025_10_02_024228_remove_email_from_events_table', 11),
	(18, '2025_10_27_091356_add_no_end_date_to_events_table', 11),
	(19, '2025_10_28_000000_create_options_table', 12),
	(20, '2025_10_29_123000_add_role_nip_bidang_jabatan_to_users_table', 13),
	(21, '2025_10_29_140000_remove_nip_from_users_table', 14),
	(22, '2025_10_29_000000_create_event_user_recipients_table', 15),
	(23, '2025_11_03_000000_create_event_attendances_table', 16),
	(24, '2025_11_03_000001_add_notes_to_event_attendances', 17),
	(25, '2025_11_03_000002_create_event_attendance_documents_table', 17),
	(26, '2025_10_31_000000_create_event_attendances_table', 18),
	(27, '2025_11_03_000000_create_event_completions_table', 18);

-- Dumping structure for table agenda_event.options
CREATE TABLE IF NOT EXISTS `options` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `options_value_unique` (`value`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table agenda_event.options: ~32 rows (approximately)
INSERT INTO `options` (`id`, `type`, `value`, `created_at`, `updated_at`) VALUES
	(3, 'bidang', 'MAGANG', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(4, 'bidang', 'APLIKASI INFORMATIKA', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(5, 'bidang', 'SEKRETARIAT', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(6, 'bidang', 'KOMUNIKASI DAN INFORMASI', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(7, 'bidang', 'STATISTIK PERSANDIAN', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(8, 'bidang', 'PIMPINAN', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(9, 'jabatan', 'INTERNSHIP', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(10, 'jabatan', 'KEPALA BIDANG APLIKASI INFORMATIKA', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(11, 'jabatan', 'PERENCANA AHLI PERTAMA', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(12, 'jabatan', 'PRANATA KOMPUTER TERAMPIL', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(13, 'jabatan', 'PRANATA KOMPUTER AHLI MUDA', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(14, 'jabatan', 'PENGADMINISTRASI PERKANTORAN', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(15, 'jabatan', 'KEPALA BIDANG KOMUNIKASI DAN INFORMASI', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(16, 'jabatan', 'PRANATA KOMPUTER AHLI PERTAMA', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(17, 'jabatan', 'PERENCANA AHLI MUDA', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(18, 'jabatan', 'PENGELOLA BARANG MILIK NEGARA', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(19, 'jabatan', 'ANALIS KONTEN MEDIA SOSIAL', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(20, 'jabatan', 'KEPALA DINAS KOMUNIKASI DAN INFORMATIKA', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(21, 'jabatan', 'KEPALA SEKSI DATA DAN STATISTIK', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(22, 'jabatan', 'STATISTISI AHLI MUDA', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(23, 'jabatan', 'PENGELOLA KEUANGAN', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(24, 'jabatan', 'ANALIS PERSANDIAN', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(25, 'jabatan', 'PRANATA HUBUNGAN MASYARAKAT AHLI MUDA', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(26, 'jabatan', 'SEKRETARIS', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(27, 'jabatan', 'KEPALA BIDANG STATISTIK PERSANDIAN', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(28, 'jabatan', 'KEPALA SUB BAGIAN UMUM DAN KEPEGAWAIAN', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(29, 'jabatan', 'STATISTISI TERAMPIL', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(30, 'jabatan', 'PENGADMINISTRASI UMUM', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(31, 'jabatan', 'BENDAHARA', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(32, 'jabatan', 'SANDIMAN AHLI MUDA', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(33, 'jabatan', 'PENYUSUN BAHAN INFORMASI DAN PUBLIKASI', '2025-10-28 20:08:56', '2025-10-28 20:08:56'),
	(34, 'jabatan', 'KEPALA SUB BAGIAN KEUANGAN', '2025-10-28 20:08:56', '2025-10-28 20:08:56');

-- Dumping structure for table agenda_event.password_reset_tokens
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table agenda_event.password_reset_tokens: ~0 rows (approximately)
INSERT INTO `password_reset_tokens` (`email`, `token`, `created_at`) VALUES
	('naurashahla11@gmail.com', '$2y$12$1C7oH5PVoK.mUDe9O7EpseR.C54Cgq2F77dx.b7og7CuTcLPN/K7a', '2025-11-13 02:47:54');

-- Dumping structure for table agenda_event.pegawai
CREATE TABLE IF NOT EXISTS `pegawai` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bidang` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jabatan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `pegawai_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table agenda_event.pegawai: ~0 rows (approximately)

-- Dumping structure for table agenda_event.sessions
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table agenda_event.sessions: ~2 rows (approximately)
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
	('W2aECVNx4rlvKUYLKIcUw6u9KJG6ASmAH83bVMaa', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36 Edg/142.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoieFpGQVg1MzVOWkUzUUVYbElzRWxvWDg2Z2RjeUJIU3VIR0pBdVNvbiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbiI7fXM6MTE6ImNhcHRjaGFfc3VtIjtpOjk7fQ==', 1763352564),
	('xKZ7UKy7aBhB9FPWmlE6bjg61dI7ci7EvX5PSdMB', 29, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36 Edg/142.0.0.0', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiQkRmM1llczltdDFROFZVZHg1MGdKWWNWd0dIQ0hzdnNvRlJaV2twbyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbiI7fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjI5O3M6MTc6InVzZXJfcm9sZV90aW1lb3V0IjtpOjEyMDt9', 1763349328);

-- Dumping structure for table agenda_event.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('admin','user','super_admin') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bidang` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `jabatan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=102 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table agenda_event.users: ~45 rows (approximately)
INSERT INTO `users` (`id`, `name`, `email`, `role`, `bidang`, `jabatan`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
	(29, 'SIAKRA', 'siakrakominfotulungagung@gmail.com', 'super_admin', NULL, NULL, NULL, '$2y$12$2kkkcuJ4YLgroE1AQpUtKetI2YQncPoWVq8jrZ0ETef37nuJNKy1O', 'dSDY1iVb363FW81WtDA70Ca4ZeJVZjXP3UHMVYlZlK4RgMYjx617O1BslzpT', '2025-10-26 22:02:47', '2025-10-26 22:02:47'),
	(57, 'ACHMAD KHARIRI, S.A.P', 'khariri1999@gmail.com', 'user', 'SEKRETARIAT', 'PERENCANA AHLI PERTAMA', NULL, '$2y$12$QVgAT6c7aj/6nZ/OaY0SpOuHkG3ZAxheYz4PpKZCSFBX/yJQ7sIPW', NULL, '2025-10-28 19:04:43', '2025-11-17 03:41:22'),
	(58, 'AHMAD FUAD AFDAL, A.Md', 'ahmad.fuad.afdal@gmail.com', 'user', 'SEKRETARIAT', 'PRANATA KOMPUTER TERAMPIL', NULL, '$2y$12$nn7DEtA/bFyIZtWBXs7xf.yuDsgRYeDxvWOgD8pBAsT90TDwZceeq', NULL, '2025-10-28 19:04:44', '2025-11-17 03:41:33'),
	(59, 'AHMAD MUZAKI, ST', 'ahmadmuzaki@gmail.com', 'user', 'APLIKASI INFORMATIKA', 'PRANATA KOMPUTER AHLI MUDA', NULL, '$2y$12$u5SYTpw8pEzNIVMR039fg.B23QXHDStNi8ZVHi8MjICr8fChQDQl.', NULL, '2025-10-28 19:04:44', '2025-11-17 03:41:41'),
	(61, 'ANDHI PRIONO, S.Si', 'andhi.priono@gmail.com', 'user', 'APLIKASI INFORMATIKA', 'PRANATA KOMPUTER AHLI MUDA', NULL, '$2y$12$VMjTZm7KFRxbL/Zz.6uSZuXpSnGFucyV/btBSGN1b7zmELc/fQS4K', NULL, '2025-10-28 19:04:44', '2025-11-17 03:41:50'),
	(62, 'ANDRIYANI', 'andriyani190376@gmail.com', 'user', 'SEKRETARIAT', 'PENGADMINISTRASI PERKANTORAN', NULL, '$2y$12$xVeOBJzM2oLXVN3VwE4XvOoTQbrHvoMXXqv5jJMWfFGqgO0qR2XJS', NULL, '2025-10-28 19:04:45', '2025-11-17 03:41:58'),
	(63, 'ARDY KURNIAWAN, SE, MM', 'ardy7790@gmail.com', 'user', 'KOMUNIKASI DAN INFORMASI', 'KEPALA BIDANG KOMUNIKASI DAN INFORMASI', NULL, '$2y$12$Ge88M45tY76HzF6GeWVE.uXUsJ0eoGbbYQyZBs1Pc52xYZNhk9J.e', NULL, '2025-10-28 19:04:45', '2025-11-17 03:42:08'),
	(64, 'ARIF HARI PURNOMO, ST.,MM', 'arifhp008@gmail.com', 'user', 'APLIKASI INFORMATIKA', 'PRANATA KOMPUTER AHLI MUDA', NULL, '$2y$12$WVYHNC5nkfl1t1jw1LV80uqQSxo.f/Je/9zhswTCqtUAxdR1ihOgq', NULL, '2025-10-28 19:04:45', '2025-11-17 03:42:16'),
	(65, 'ARIO SETYO ANGGORO, A.Md', 'ariosetyoanggoro@gmail.com', 'admin', 'SEKRETARIAT', 'PRANATA KOMPUTER TERAMPIL', NULL, '$2y$12$5/dwiNd5GI71CifqIf.Ud.I0XcMnYRorleee.RNoniJqWpKMJ572G', NULL, '2025-10-28 19:04:46', '2025-11-17 03:42:28'),
	(66, 'BALQIS LEMBAH MAHERSMI, S.Kom.', 'balqislembah@gmail.com', 'user', 'SEKRETARIAT', 'PRANATA KOMPUTER AHLI PERTAMA', NULL, '$2y$12$whmIyTH5jBvhr6eDYlsMiumfMWqo4LjH2rmI/gCeGqO0ilhA/nSGO', NULL, '2025-10-28 19:04:46', '2025-11-17 03:42:51'),
	(67, 'CAHYA LUCKITA NURMAWAN, ST. MM', 'cahya910@gmail.com', 'user', 'SEKRETARIAT', 'PERENCANA AHLI MUDA', NULL, '$2y$12$al0gfgAQCLYTYDHc9hwEReVyVsSWY8gmU1PWAIeEQcsLlgpA5DOf6', NULL, '2025-10-28 19:04:46', '2025-11-17 03:43:01'),
	(70, 'DEVI SUCIANI KM', 'devisuciani0@gmail.com', 'user', 'SEKRETARIAT', 'PENGELOLA BARANG MILIK NEGARA', NULL, '$2y$12$UEbWIPZF8zRI/OEjEE4JKOFBb/TNpIGAUiee4dYlx7mmclNEe6ChO', NULL, '2025-10-28 19:04:47', '2025-11-17 03:43:23'),
	(71, 'DIDIK SOLIKIN, S.E.', 'didiksolikin@gmail.com', 'user', 'KOMUNIKASI DAN INFORMASI', 'ANALIS KONTEN MEDIA SOSIAL', NULL, '$2y$12$P0g5tsZYS.c0gSHZ0fxnDejKH.guuGT40CqwYwbgH05qiLg2JF5ae', NULL, '2025-10-28 19:04:47', '2025-11-17 03:43:35'),
	(72, 'DIMAS AJI PRATAMA, S.Kom', 'd.ajipratama@gmail.com', 'user', 'STATISTIK PERSANDIAN', 'PRANATA KOMPUTER AHLI PERTAMA', NULL, '$2y$12$EZIFDAZjgMSCXZH2WQ5lxOc7I/81.5gIcMP/0imQ5lLVsKAr5O88u', NULL, '2025-10-28 19:04:47', '2025-11-17 03:43:45'),
	(73, 'DIMAS PRENKY DICKY IRAWAN, S.Kom', 'prenkydimas@gmail.com', 'user', 'APLIKASI INFORMATIKA', 'PRANATA KOMPUTER AHLI PERTAMA', NULL, '$2y$12$ce3uEZ4X2YPhmjpUNR4nwehjwSL3Dkp.EHf0fBAiFUgrNqSC.J0yy', NULL, '2025-10-28 19:04:48', '2025-11-17 03:43:55'),
	(75, 'Drs. SUPARNI, MM', 'suparni082@gmail.com', 'user', 'PIMPINAN', 'KEPALA DINAS KOMUNIKASI DAN INFORMATIKA', NULL, '$2y$12$EVAYGBEpNI9siXNKKUb1Ue3pHhz0k6bUQzUxGSTWxa0qrI8VPaSEG', NULL, '2025-10-28 19:04:48', '2025-11-17 03:44:33'),
	(76, 'DYAH LUCKY PUSPITA DEWI, SH', 'lucky01dyah@gmail.com', 'user', 'STATISTIK PERSANDIAN', 'KEPALA SEKSI DATA DAN STATISTIK', NULL, '$2y$12$5cKlK3HBW0o9P8a92pATTeljHOSsCejsfAU3CC9GoAg4jzfHh1TNK', NULL, '2025-10-28 19:04:49', '2025-11-17 03:44:05'),
	(77, 'DYAH MARTIANA HADIYANTI, S.Si', 'dyahmh@yahoo.com', 'user', 'STATISTIK PERSANDIAN', 'STATISTISI AHLI MUDA', NULL, '$2y$12$fhj/LEW1s78PSvd6KWVOfeiwJfaIoxi4IPRZoHg7fCLoqt.hNZHvS', NULL, '2025-10-28 19:04:49', '2025-11-17 03:44:16'),
	(78, 'ERMA ROHMAWATI', 'ermarohmawati37@gmail.com', 'user', 'APLIKASI INFORMATIKA', 'PENGADMINISTRASI PERKANTORAN', NULL, '$2y$12$X4MvSN96R4nNrzetvGJv0.Ec7Ssoohhd7javnxxrXJxrVQw8HAJ6.', NULL, '2025-10-28 19:04:49', '2025-11-17 03:44:43'),
	(79, 'FISTA PRAYUDHA SAKTIARI, A.Md', 'fista.ps84@gmail.com', 'user', 'SEKRETARIAT', 'PENGELOLA KEUANGAN', NULL, '$2y$12$aKE7ANZTS6/xiBO/Q1M32eEtOZKVnAM1a39b8dR3BySnn8Q/VU742', NULL, '2025-10-28 19:04:49', '2025-11-17 03:44:52'),
	(80, 'FREDDY SATRIO UTOMO, S.P.', 'freddysatrioutomo@gmail.com', 'user', 'STATISTIK PERSANDIAN', 'ANALIS PERSANDIAN', NULL, '$2y$12$hccoYMsEwzuSTUs4uYiaN.p2oQwCkIv6VbWXYF.mDzkHtXFhnzw/a', NULL, '2025-10-28 19:04:50', '2025-11-17 03:45:01'),
	(81, 'FREDI PRAJA NUGRAHA, SE', 'syachraja.redino@gmail.com', 'user', 'KOMUNIKASI DAN INFORMASI', 'PRANATA HUBUNGAN MASYARAKAT AHLI MUDA', NULL, '$2y$12$sslknrZzUzmL7KpsPUzdv.F.uXiRJMLrfjgsy8Z4UZQmnxbwDsY9W', NULL, '2025-10-28 19:04:50', '2025-11-17 03:45:12'),
	(82, 'HARI WINARNO, SPt. Msi', 'damen.group@gmail.com', 'user', 'PIMPINAN', 'SEKRETARIS', NULL, '$2y$12$jSkul0L4NS9KabeJvl3VNexZDFKw554e7WdxTtxss6tiGZQ8Ezooe', NULL, '2025-10-28 19:04:50', '2025-11-17 03:45:25'),
	(83, 'HARYONO, S.Sos, M.A.P', 'iharyono663@gmail.com', 'user', 'STATISTIK PERSANDIAN', 'KEPALA BIDANG STATISTIK PERSANDIAN', NULL, '$2y$12$.NWtNo9qHR8A5bRc3PL6GuZHnJVzSEFm.eSlLpUj2o87h3dQGOlwW', NULL, '2025-10-28 19:04:50', '2025-11-17 03:45:40'),
	(84, 'IWAN SEDIONO, SAP.', 'iwansediono@gmail.com', 'user', 'APLIKASI INFORMATIKA', 'KEPALA BIDANG APLIKASI INFORMATIKA', NULL, '$2y$12$tTtcu5p1rX1nSzaEAh6/q.3j00iI/bqpexJx0gmZs0nCv0jKr38Le', NULL, '2025-10-28 19:04:51', '2025-11-17 03:45:54'),
	(85, 'KUKUH EKA KUSUMA, S.Kom.', 'kukuhekakusuma@hotmail.com', 'user', 'KOMUNIKASI DAN INFORMASI', 'PRANATA KOMPUTER AHLI PERTAMA', NULL, '$2y$12$zUUzdMtpN.1jKmN/DmednecNe5ibXBAyEzabCothQUG6VEdCfHyMO', NULL, '2025-10-28 19:04:51', '2025-11-17 03:46:13'),
	(86, 'LEONARDO HERWANDA PUTRA, S.STP', 'leonardoherwanda93@gmail.com', 'user', 'SEKRETARIAT', 'KEPALA SUB BAGIAN UMUM DAN KEPEGAWAIAN', NULL, '$2y$12$i4uc8S.ypZTSpDIe8U7/Su0tTfpLfNhSxkp9QxwU3oWq0tf3h/m/u', NULL, '2025-10-28 19:04:51', '2025-11-17 03:46:25'),
	(87, 'LINTANG ADESY GUSTI, A.Md.', 'lintangadesygusti@gmail.com', 'user', 'STATISTIK PERSANDIAN', 'STATISTISI TERAMPIL', NULL, '$2y$12$esSAo.6clIX2ULKwlmbDH.dsYW6GnfKf67h/GCuO4njdHWGN24oXS', NULL, '2025-10-28 19:04:51', '2025-11-17 03:46:36'),
	(88, 'MARJUKI', 'pakjuki73@gmail.com', 'user', 'SEKRETARIAT', 'PENGADMINISTRASI UMUM', NULL, '$2y$12$w.kFxrthvmYSlogJIxg48.WjpxR/8Kr5vHOM79G8gEDtHAECWnlyS', NULL, '2025-10-28 19:04:52', '2025-11-17 03:46:50'),
	(89, 'MOH. SUKRON MAKMUN, A.Md', 'moh.surkronmakmun@gmail.com', 'user', 'APLIKASI INFORMATIKA', 'PRANATA KOMPUTER TERAMPIL', NULL, '$2y$12$SGmc5NtGtIBhUCgglRYru.qpUPMf2MkorxulMDmEA3w1wYR3wX96O', NULL, '2025-10-28 19:04:52', '2025-11-17 03:47:03'),
	(90, 'MOHAMAD ANANG FANANI, S.Kom.', 'm4nt3p@gmail.com', 'user', 'APLIKASI INFORMATIKA', 'PRANATA KOMPUTER AHLI PERTAMA', NULL, '$2y$12$zVC8IPzn8JowPKmayiFjQu/5FzFIngn1o5Md3GXs9PNmlaZ.tTw3a', NULL, '2025-10-28 19:04:52', '2025-11-17 03:47:56'),
	(91, 'MOHAMMAD SODIK MUKROMIN', 'mohsodik1977@gmail.com', 'user', 'SEKRETARIAT', 'PENGADMINISTRASI UMUM', NULL, '$2y$12$iliQxC9wBml/tIUJQ/S3P.0BGvabcJuRDK0SM0l8Dm0Bp3TM8z2sC', NULL, '2025-10-28 19:04:52', '2025-11-17 03:47:38'),
	(92, 'MUHAMMAD NURUSSHOBAH, S.Kom', 'nurusshobahmuhammad@gmail.com', 'user', 'STATISTIK PERSANDIAN', 'PRANATA KOMPUTER AHLI PERTAMA', NULL, '$2y$12$Rd1I8gaHF5RT6pFyuVHsourqv73Bn6dIqh1MgfxMSDalifT3v26Bq', NULL, '2025-10-28 19:04:53', '2025-11-17 03:47:17'),
	(93, 'PUJI ISTIK', 'istikpuji78@gmail.com', 'user', 'SEKRETARIAT', 'BENDAHARA', NULL, '$2y$12$sp0WYRdQXRVLiferwjig2OVUR.rsGt06Ye791gMYRZYDmrgssC/xq', NULL, '2025-10-28 19:04:53', '2025-11-17 03:48:20'),
	(94, 'PURWADI, SE.,MM.', 'purwadi.se0371@gmail.com', 'user', 'STATISTIK PERSANDIAN', 'SANDIMAN AHLI MUDA', NULL, '$2y$12$jZeZ6y27ABrJH7NTkKuTZuLh9GpUNgLG1yeSkDmhxQSnNuuB/qDcG', NULL, '2025-10-28 19:04:53', '2025-11-17 03:48:34'),
	(95, 'RIZKA WAHYU ADITIYA SAPUTRA, S.Tr.T.', 'radiputra523@gmail.com', 'user', 'APLIKASI INFORMATIKA', 'PRANATA KOMPUTER AHLI PERTAMA', NULL, '$2y$12$QSEzzO5DgLW/Gdi/8hRmHeENiwU8qkJtOf5PVuJwn/1MPVOo5R5Q6', NULL, '2025-10-28 19:04:53', '2025-11-17 03:48:47'),
	(96, 'RONNY YUWONO, S.Sos', 'ronnyyuwono@gmail.com', 'user', 'KOMUNIKASI DAN INFORMASI', 'PENYUSUN BAHAN INFORMASI DAN PUBLIKASI', NULL, '$2y$12$RwwKYX3mk7aNMD1MGrs9Ruvz0mlfwRbpgkTWPbEckEH3erD4W3TQ2', NULL, '2025-10-28 19:04:54', '2025-11-17 03:49:01'),
	(97, 'RR SRI JOENIASTOETI, SE', 'joeni71.usp@gmail.com', 'user', 'SEKRETARIAT', 'KEPALA SUB BAGIAN KEUANGAN', NULL, '$2y$12$Sx2fpv5EHv9LVQe.iiOl8ewkkaW9J3.ck195dx1T.xkfyH/6BRkuW', NULL, '2025-10-28 19:04:54', '2025-11-17 03:49:13'),
	(98, 'SUBAGIYO', 'subagiyoabel@gmail.com', 'user', 'SEKRETARIAT', 'PENGADMINISTRASI UMUM', NULL, '$2y$12$CNEVZ.14Lucu3QVeWzJhTunB11EFi5/o82X4zsJb9YCORdLU12G/y', NULL, '2025-10-28 19:04:54', '2025-11-17 03:49:26'),
	(99, 'TATAG HERTHA PRIAWAN SUHARSO, SE', 'tatag_herthaps@yahoo.com', 'user', 'KOMUNIKASI DAN INFORMASI', 'PRANATA HUBUNGAN MASYARAKAT AHLI MUDA', NULL, '$2y$12$lLiMso/xKHwQMa4mPAt0u.p4nfEG9KZ0O2iSgJXUhAFriWafeBMf.', NULL, '2025-10-28 19:04:55', '2025-11-17 03:49:47'),
	(100, 'TITIS DEVY HERDINTA LOSPA, A.Md.', 'titislospa2@gmail.com', 'user', 'STATISTIK PERSANDIAN', 'PRANATA KOMPUTER TERAMPIL', NULL, '$2y$12$Pxg4ht/MuOpVBwjHIL.FdO3b6XFEb1dGvydoecS3wqBpmjA/jwdkq', NULL, '2025-10-28 19:04:55', '2025-11-17 03:50:06'),
	(101, 'TOTOK CHRISTANTO, SE, M.Si', 'denmastotoksejati@gmail.com', 'user', 'STATISTIK PERSANDIAN', 'SANDIMAN AHLI MUDA', NULL, '$2y$12$F4KouETzHX6nc3LQB8dKGuJePRLnw5Z2xSflvT5vLAyWfIZuRi0bK', NULL, '2025-10-28 19:04:55', '2025-11-17 03:53:32');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
