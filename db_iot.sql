-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Waktu pembuatan: 08 Des 2025 pada 02.35
-- Versi server: 8.4.3
-- Versi PHP: 8.3.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_iot`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `absensi_harian`
--

CREATE TABLE `absensi_harian` (
  `id` bigint UNSIGNED NOT NULL,
  `tanggal` date NOT NULL,
  `waktu_masuk` time DEFAULT NULL,
  `waktu_pulang` time DEFAULT NULL,
  `status_kehadiran` enum('hadir','izin','sakit','alpa','terlambat') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `siswa_id` bigint UNSIGNED NOT NULL,
  `perangkat_masuk_id` bigint UNSIGNED DEFAULT NULL,
  `perangkat_pulang_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `absensi_harian`
--

INSERT INTO `absensi_harian` (`id`, `tanggal`, `waktu_masuk`, `waktu_pulang`, `status_kehadiran`, `keterangan`, `siswa_id`, `perangkat_masuk_id`, `perangkat_pulang_id`, `created_at`, `updated_at`) VALUES
(143, '2025-12-04', '08:40:00', '08:40:00', 'hadir', NULL, 26, 1, 1, '2025-12-07 18:41:08', '2025-12-07 18:41:08'),
(144, '2025-12-04', '08:41:00', '08:41:00', 'izin', NULL, 27, 1, 1, '2025-12-07 18:41:41', '2025-12-07 18:41:41');

-- --------------------------------------------------------

--
-- Struktur dari tabel `kelas`
--

CREATE TABLE `kelas` (
  `id` bigint UNSIGNED NOT NULL,
  `nama_kelas` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tahun_ajaran` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guru` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `kelas`
--

INSERT INTO `kelas` (`id`, `nama_kelas`, `tahun_ajaran`, `guru`, `created_at`, `updated_at`) VALUES
(6, '1A', '2025/2026', 6, '2025-12-06 05:09:21', '2025-12-06 11:50:05'),
(7, '1B', '2025/2026', 7, '2025-12-06 05:09:35', '2025-12-06 11:49:40'),
(8, '2A', '2025/2026', 8, '2025-12-06 05:10:30', '2025-12-06 11:49:30'),
(9, '2B', '2025/2026', 9, '2025-12-06 05:10:41', '2025-12-06 11:49:23'),
(10, '3A', '2025/2026', 10, '2025-12-06 05:10:56', '2025-12-06 11:49:09'),
(11, '3B', '2025/2026', 11, '2025-12-06 05:11:05', '2025-12-06 11:48:59'),
(12, '4A', '2025/2026', 12, '2025-12-06 05:11:18', '2025-12-06 11:48:51'),
(13, '4B', '2025/2026', 13, '2025-12-06 05:11:30', '2025-12-06 11:48:44'),
(14, '5A', '2025/2026', 14, '2025-12-06 05:11:42', '2025-12-06 11:48:38'),
(15, '5B', '2025/2026', 15, '2025-12-06 05:11:52', '2025-12-06 11:48:31'),
(16, '6A', '2025/2026', 16, '2025-12-06 05:12:02', '2025-12-06 11:48:14'),
(17, '6B', '2025/2026', 17, '2025-12-06 05:12:11', '2025-12-06 11:48:25');

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '2025_09_21_000100_create_kelas_table', 1),
(3, '2025_09_21_000101_create_siswa_table', 1),
(4, '2025_09_21_000102_create_perangkat_table', 1),
(5, '2025_09_21_000103_create_absensi_harian_table', 1),
(6, '2025_09_21_000200_add_profile_fields_to_users_table', 1),
(7, '2025_09_21_000300_add_device_auth_columns_to_perangkat_table', 1),
(8, '2025_09_21_000301_add_finger_id_to_siswa_table', 1),
(9, '2025_11_28_033537_add_nis_nisn_to_siswa_table', 1),
(10, '2025_11_28_040028_make_email_required_in_users_table', 1),
(11, '2025_11_28_120000_add_guru_column_to_kelas_table', 1),
(12, '2025_11_28_120001_fix_null_emails', 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `perangkat`
--

CREATE TABLE `perangkat` (
  `id` bigint UNSIGNED NOT NULL,
  `nama_perangkat` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lokasi_perangkat` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status_perangkat` enum('aktif','nonaktif') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'aktif',
  `device_uid` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `api_key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `perangkat`
--

INSERT INTO `perangkat` (`id`, `nama_perangkat`, `lokasi_perangkat`, `status_perangkat`, `device_uid`, `api_key`, `created_at`, `updated_at`) VALUES
(1, 'ESP32 Pintu Utama', 'Gerbang Depan', 'aktif', 'ESP32-ABCD1234', 'RAHASIA_PERANGKAT', '2025-11-28 10:53:31', '2025-11-28 10:53:31');

-- --------------------------------------------------------

--
-- Struktur dari tabel `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('1tQZPPdAG4gK4c6kzUTV83ZakhA4bUA9ADbYDoOZ', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiS2lqRE5YMWhGMjZzcFZTUE9mUGhiM1Eza3cyUW1hWXdqbGxNNGJhSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE7fQ==', 1765157456),
('u5cUYEeWDnUz5EooL2fBUNTwJXIPpGdauY10QxsX', 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiZUlaNEc0UnVBQkFkODlpZHFoaE1nRzNLc01kUVoxeG8xcGtGVHBxVSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9kYXNoYm9hcmQiO3M6NToicm91dGUiO3M6MTU6ImRhc2hib2FyZC5pbmRleCI7fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjY7fQ==', 1765158105);

-- --------------------------------------------------------

--
-- Struktur dari tabel `siswa`
--

CREATE TABLE `siswa` (
  `id` bigint UNSIGNED NOT NULL,
  `nama_siswa` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nis` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nisn` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `jenis_kelamin` enum('L','P') COLLATE utf8mb4_unicode_ci NOT NULL,
  `template_sidik_jari` text COLLATE utf8mb4_unicode_ci,
  `nama_orang_tua` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_telepon_orang_tua` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kelas_id` bigint UNSIGNED NOT NULL,
  `finger_id` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `siswa`
--

INSERT INTO `siswa` (`id`, `nama_siswa`, `nis`, `nisn`, `jenis_kelamin`, `template_sidik_jari`, `nama_orang_tua`, `no_telepon_orang_tua`, `kelas_id`, `finger_id`, `created_at`, `updated_at`) VALUES
(26, 'Alya Nur Safitri', '20241A001', '1012345601', 'P', NULL, 'Rina Safitri', '081234567801', 6, NULL, '2025-12-06 12:25:50', '2025-12-06 12:25:50'),
(27, 'Bagas Wirawan', '20241A002', '1012345602', 'L', NULL, 'Slamet Wirawan', '081234567802', 6, NULL, '2025-12-06 12:25:50', '2025-12-06 12:25:50'),
(28, 'Cindy Maharani', '20241A003', '1012345603', 'P', NULL, 'Kartika Maharani', '081234567803', 6, NULL, '2025-12-06 12:25:50', '2025-12-06 12:25:50'),
(29, 'Doni Pratama', '20241A004', '1012345604', 'L', NULL, 'Agus Pratama', '081234567804', 6, NULL, '2025-12-06 12:25:50', '2025-12-06 12:25:50'),
(30, 'Eka Putri Ramadhani', '20241A005', '1012345605', 'P', NULL, 'Dewi Ramadhani', '081234567805', 6, NULL, '2025-12-06 12:25:50', '2025-12-06 12:25:50'),
(31, 'Fahri Akbar', '20241A006', '1012345606', 'L', NULL, 'Hendra Akbar', '081234567806', 6, NULL, '2025-12-06 12:25:50', '2025-12-06 12:25:50'),
(32, 'Gina Septiani', '20241A007', '1012345607', 'P', NULL, 'Nur Septiani', '081234567807', 6, NULL, '2025-12-06 12:25:50', '2025-12-06 12:25:50'),
(33, 'Hafiz Ardiansyah', '20241A008', '1012345608', 'L', NULL, 'Sutrisno Ardiansyah', '081234567808', 6, NULL, '2025-12-06 12:25:50', '2025-12-06 12:25:50'),
(34, 'Intan Ayu Lestari', '20241A009', '1012345609', 'P', NULL, 'Wahyuni Lestari', '081234567809', 6, NULL, '2025-12-06 12:25:50', '2025-12-06 12:25:50'),
(35, 'Joko Santoso', '20241A010', '1012345610', 'L', NULL, 'Samsuri Santoso', '081234567810', 6, NULL, '2025-12-06 12:25:50', '2025-12-06 12:25:50'),
(36, 'Aditia Firmansyah', '20241B001', '1012345701', 'L', NULL, 'Herman Firmansyah', '081234568001', 7, NULL, '2025-12-06 12:27:21', '2025-12-06 12:27:21'),
(37, 'Bella Ayu Pertiwi', '20241B002', '1012345702', 'P', NULL, 'Sari Pertiwi', '081234568002', 7, NULL, '2025-12-06 12:27:21', '2025-12-06 12:27:21'),
(38, 'Cahyo Nugroho', '20241B003', '1012345703', 'L', NULL, 'Suroto Nugroho', '081234568003', 7, NULL, '2025-12-06 12:27:21', '2025-12-06 12:27:21'),
(39, 'Dian Prameswari', '20241B004', '1012345704', 'P', NULL, 'Kusmiyati', '081234568004', 7, NULL, '2025-12-06 12:27:21', '2025-12-06 12:27:21'),
(40, 'Evan Julianto', '20241B005', '1012345705', 'L', NULL, 'Julianto', '081234568005', 7, NULL, '2025-12-06 12:27:21', '2025-12-06 12:27:21'),
(41, 'Farah Lestari', '20241B006', '1012345706', 'P', NULL, 'Rahayu Lestari', '081234568006', 7, NULL, '2025-12-06 12:27:21', '2025-12-06 12:27:21'),
(42, 'Gilang Pratomo', '20241B007', '1012345707', 'L', NULL, 'Slamet Pratomo', '081234568007', 7, NULL, '2025-12-06 12:27:21', '2025-12-06 12:27:21'),
(43, 'Hana Safira', '20241B008', '1012345708', 'P', NULL, 'Nuraini', '081234568008', 7, NULL, '2025-12-06 12:27:21', '2025-12-06 12:27:21'),
(44, 'Indra Wijaya', '20241B009', '1012345709', 'L', NULL, 'Wijaya', '081234568009', 7, NULL, '2025-12-06 12:27:21', '2025-12-06 12:27:21'),
(45, 'Jihan Amelia', '20241B010', '1012345710', 'P', NULL, 'Sulastri', '081234568010', 7, NULL, '2025-12-06 12:27:21', '2025-12-06 12:27:21'),
(46, 'Aulia Fadhilah', '20242A001', '1012345801', 'P', NULL, 'Nur Fadhilah', '081234569001', 8, NULL, '2025-12-06 12:28:37', '2025-12-06 12:28:37'),
(47, 'Bintang Aditya', '20242A002', '1012345802', 'L', NULL, 'Suryadi', '081234569002', 8, NULL, '2025-12-06 12:28:37', '2025-12-06 12:28:37'),
(48, 'Cleo Maharani', '20242A003', '1012345803', 'P', NULL, 'Fitri Maharani', '081234569003', 8, NULL, '2025-12-06 12:28:37', '2025-12-06 12:28:37'),
(49, 'Davin Setiawan', '20242A004', '1012345804', 'L', NULL, 'Suwandi', '081234569004', 8, NULL, '2025-12-06 12:28:37', '2025-12-06 12:28:37'),
(50, 'Erisca Putri', '20242A005', '1012345805', 'P', NULL, 'Rahmawati', '081234569005', 8, NULL, '2025-12-06 12:28:37', '2025-12-06 12:28:37'),
(51, 'Fikri Ramadhan', '20242A006', '1012345806', 'L', NULL, 'Ramadhan', '081234569006', 8, NULL, '2025-12-06 12:28:37', '2025-12-06 12:28:37'),
(52, 'Gita Lestari', '20242A007', '1012345807', 'P', NULL, 'Lestari', '081234569007', 8, NULL, '2025-12-06 12:28:37', '2025-12-06 12:28:37'),
(53, 'Haryo Baskoro', '20242A008', '1012345808', 'L', NULL, 'Baskoro', '081234569008', 8, NULL, '2025-12-06 12:28:37', '2025-12-06 12:28:37'),
(54, 'Intan Maharani', '20242A009', '1012345809', 'P', NULL, 'Maharani', '081234569009', 8, NULL, '2025-12-06 12:28:37', '2025-12-06 12:28:37'),
(55, 'Jaya Prakoso', '20242A010', '1012345810', 'L', NULL, 'Prakoso', '081234569010', 8, NULL, '2025-12-06 12:28:37', '2025-12-06 12:28:37'),
(56, 'Kevin Pratama', '20242B001', '1012345901', 'L', NULL, 'Hendro Pratama', '081234570001', 9, NULL, '2025-12-06 12:29:15', '2025-12-06 12:29:15'),
(57, 'Laras Permata', '20242B002', '1012345902', 'P', NULL, 'Sri Permata', '081234570002', 9, NULL, '2025-12-06 12:29:15', '2025-12-06 12:29:15'),
(58, 'Mikhael Bagaskoro', '20242B003', '1012345903', 'L', NULL, 'Bagaskoro', '081234570003', 9, NULL, '2025-12-06 12:29:15', '2025-12-06 12:29:15'),
(59, 'Nayla Az Zahra', '20242B004', '1012345904', 'P', NULL, 'Lutfiah', '081234570004', 9, NULL, '2025-12-06 12:29:15', '2025-12-06 12:29:15'),
(60, 'Oka Juliansyah', '20242B005', '1012345905', 'L', NULL, 'Juliansyah', '081234570005', 9, NULL, '2025-12-06 12:29:15', '2025-12-06 12:29:15'),
(61, 'Putri Maharani', '20242B006', '1012345906', 'P', NULL, 'Siti Maharani', '081234570006', 9, NULL, '2025-12-06 12:29:15', '2025-12-06 12:29:15'),
(62, 'Qori Annisa', '20242B007', '1012345907', 'P', NULL, 'Annisa', '081234570007', 9, NULL, '2025-12-06 12:29:15', '2025-12-06 12:29:15'),
(63, 'Rafi Akbar', '20242B008', '1012345908', 'L', NULL, 'Sudarmo Akbar', '081234570008', 9, NULL, '2025-12-06 12:29:15', '2025-12-06 12:29:15'),
(64, 'Sela Oktaviani', '20242B009', '1012345909', 'P', NULL, 'Oktaviani', '081234570009', 9, NULL, '2025-12-06 12:29:15', '2025-12-06 12:29:15'),
(65, 'Tegar Wibowo', '20242B010', '1012345910', 'L', NULL, 'Wibowo', '081234570010', 9, NULL, '2025-12-06 12:29:15', '2025-12-06 12:29:15'),
(66, 'Umar Satria', '20243A001', '1012346001', 'L', NULL, 'Darmanto', '081234571001', 10, NULL, '2025-12-06 12:29:34', '2025-12-06 12:29:34'),
(67, 'Viona Safitri', '20243A002', '1012346002', 'P', NULL, 'Kartini Safitri', '081234571002', 10, NULL, '2025-12-06 12:29:34', '2025-12-06 12:29:34'),
(68, 'Wahyu Nugraha', '20243A003', '1012346003', 'L', NULL, 'Sutopo Nugraha', '081234571003', 10, NULL, '2025-12-06 12:29:34', '2025-12-06 12:29:34'),
(69, 'Xaviera Ayunda', '20243A004', '1012346004', 'P', NULL, 'Ayunda', '081234571004', 10, NULL, '2025-12-06 12:29:34', '2025-12-06 12:29:34'),
(70, 'Yogi Permadi', '20243A005', '1012346005', 'L', NULL, 'Permadi', '081234571005', 10, NULL, '2025-12-06 12:29:34', '2025-12-06 12:29:34'),
(71, 'Zahra Dwi Putri', '20243A006', '1012346006', 'P', NULL, 'Sulastri Putri', '081234571006', 10, NULL, '2025-12-06 12:29:34', '2025-12-06 12:29:34'),
(72, 'Adnan Rasyid', '20243A007', '1012346007', 'L', NULL, 'Rasyid', '081234571007', 10, NULL, '2025-12-06 12:29:34', '2025-12-06 12:29:34'),
(73, 'Bella Anggun', '20243A008', '1012346008', 'P', NULL, 'Suminah', '081234571008', 10, NULL, '2025-12-06 12:29:34', '2025-12-06 12:29:34'),
(74, 'Chandra Wijaya', '20243A009', '1012346009', 'L', NULL, 'Wijaya', '081234571009', 10, NULL, '2025-12-06 12:29:34', '2025-12-06 12:29:34'),
(75, 'Dewi Arumsari', '20243A010', '1012346010', 'P', NULL, 'Arumsari', '081234571010', 10, NULL, '2025-12-06 12:29:34', '2025-12-06 12:29:34'),
(76, 'Eka Prasetyo', '20243B001', '1012346101', 'L', NULL, 'Sutrisno Prasetyo', '081234572001', 11, NULL, '2025-12-06 12:30:04', '2025-12-06 12:30:04'),
(77, 'Farah Azzahra', '20243B002', '1012346102', 'P', NULL, 'Nur Azizah', '081234572002', 11, NULL, '2025-12-06 12:30:04', '2025-12-06 12:30:04'),
(78, 'Gilang Hartono', '20243B003', '1012346103', 'L', NULL, 'Hartono', '081234572003', 11, NULL, '2025-12-06 12:30:04', '2025-12-06 12:30:04'),
(79, 'Hilda Safitri', '20243B004', '1012346104', 'P', NULL, 'Safitri', '081234572004', 11, NULL, '2025-12-06 12:30:04', '2025-12-06 12:30:04'),
(80, 'Iqbal Ramadhan', '20243B005', '1012346105', 'L', NULL, 'Ramadhan', '081234572005', 11, NULL, '2025-12-06 12:30:04', '2025-12-06 12:30:04'),
(81, 'Jasmine Putri', '20243B006', '1012346106', 'P', NULL, 'Putri Lestari', '081234572006', 11, NULL, '2025-12-06 12:30:04', '2025-12-06 12:30:04'),
(82, 'Kurniawan Pradipta', '20243B007', '1012346107', 'L', NULL, 'Pradipta', '081234572007', 11, NULL, '2025-12-06 12:30:04', '2025-12-06 12:30:04'),
(83, 'Lila Maharani', '20243B008', '1012346108', 'P', NULL, 'Maharani', '081234572008', 11, NULL, '2025-12-06 12:30:04', '2025-12-06 12:30:04'),
(84, 'Maulana Yusuf', '20243B009', '1012346109', 'L', NULL, 'Yusuf', '081234572009', 11, NULL, '2025-12-06 12:30:04', '2025-12-06 12:30:04'),
(85, 'Nadya Salsabila', '20243B010', '1012346110', 'P', NULL, 'Salsabila', '081234572010', 11, NULL, '2025-12-06 12:30:04', '2025-12-06 12:30:04'),
(106, 'Omar Ridwan', '20244A001', '1012346201', 'L', NULL, 'Ridwan', '081234573001', 12, NULL, '2025-12-06 12:40:13', '2025-12-06 12:40:13'),
(107, 'Putri Melinda', '20244A002', '1012346202', 'P', NULL, 'Sri Melinda', '081234573002', 12, NULL, '2025-12-06 12:40:13', '2025-12-06 12:40:13'),
(108, 'Qomarudin Akbar', '20244A003', '1012346203', 'L', NULL, 'Akbar', '081234573003', 12, NULL, '2025-12-06 12:40:13', '2025-12-06 12:40:13'),
(109, 'Rani Febriyanti', '20244A004', '1012346204', 'P', NULL, 'Febriyanti', '081234573004', 12, NULL, '2025-12-06 12:40:13', '2025-12-06 12:40:13'),
(110, 'Satria Mandala', '20244A005', '1012346205', 'L', NULL, 'Mandala', '081234573005', 12, NULL, '2025-12-06 12:40:13', '2025-12-06 12:40:13'),
(111, 'Tasya Lestari', '20244A006', '1012346206', 'P', NULL, 'Lestari', '081234573006', 12, NULL, '2025-12-06 12:40:13', '2025-12-06 12:40:13'),
(112, 'Udan Prakoso', '20244A007', '1012346207', 'L', NULL, 'Prakoso', '081234573007', 12, NULL, '2025-12-06 12:40:13', '2025-12-06 12:40:13'),
(113, 'Vira Maulina', '20244A008', '1012346208', 'P', NULL, 'Maulina', '081234573008', 12, NULL, '2025-12-06 12:40:13', '2025-12-06 12:40:13'),
(114, 'Wira Hidayat', '20244A009', '1012346209', 'L', NULL, 'Hidayat', '081234573009', 12, NULL, '2025-12-06 12:40:13', '2025-12-06 12:40:13'),
(115, 'Xena Karina', '20244A010', '1012346210', 'P', NULL, 'Karina', '081234573010', 12, NULL, '2025-12-06 12:40:13', '2025-12-06 12:40:13'),
(116, 'Gilang Prakoso', '20244B001', '1012346301', 'L', NULL, 'Prakoso', '081234574001', 13, NULL, '2025-12-06 12:40:42', '2025-12-06 12:40:42'),
(117, 'Hana Maharani', '20244B002', '1012346302', 'P', NULL, 'Maharani', '081234574002', 13, NULL, '2025-12-06 12:40:42', '2025-12-06 12:40:42'),
(118, 'Irfan Ramadhan', '20244B003', '1012346303', 'L', NULL, 'Ramadhan', '081234574003', 13, NULL, '2025-12-06 12:40:42', '2025-12-06 12:40:42'),
(119, 'Jihan Safitri', '20244B004', '1012346304', 'P', NULL, 'Safitri', '081234574004', 13, NULL, '2025-12-06 12:40:42', '2025-12-06 12:40:42'),
(120, 'Kevin Ardian', '20244B005', '1012346305', 'L', NULL, 'Ardian', '081234574005', 13, NULL, '2025-12-06 12:40:42', '2025-12-06 12:40:42'),
(121, 'Laras Putri', '20244B006', '1012346306', 'P', NULL, 'Putri', '081234574006', 13, NULL, '2025-12-06 12:40:42', '2025-12-06 12:40:42'),
(122, 'Miko Setiawan', '20244B007', '1012346307', 'L', NULL, 'Setiawan', '081234574007', 13, NULL, '2025-12-06 12:40:42', '2025-12-06 12:40:42'),
(123, 'Nisya Aprillia', '20244B008', '1012346308', 'P', NULL, 'Aprillia', '081234574008', 13, NULL, '2025-12-06 12:40:42', '2025-12-06 12:40:42'),
(124, 'Orlando Dwi', '20244B009', '1012346309', 'L', NULL, 'Dwi', '081234574009', 13, NULL, '2025-12-06 12:40:42', '2025-12-06 12:40:42'),
(125, 'Puspa Lestari', '20244B010', '1012346310', 'P', NULL, 'Lestari', '081234574010', 13, NULL, '2025-12-06 12:40:42', '2025-12-06 12:40:42'),
(126, 'Qory Annisa', '20245A001', '1012346401', 'P', NULL, 'Annisa', '081234575001', 14, NULL, '2025-12-06 12:41:03', '2025-12-06 12:41:03'),
(127, 'Raffi Maulana', '20245A002', '1012346402', 'L', NULL, 'Maulana', '081234575002', 14, NULL, '2025-12-06 12:41:03', '2025-12-06 12:41:03'),
(128, 'Sania Dewi', '20245A003', '1012346403', 'P', NULL, 'Dewi', '081234575003', 14, NULL, '2025-12-06 12:41:03', '2025-12-06 12:41:03'),
(129, 'Tegar Pranata', '20245A004', '1012346404', 'L', NULL, 'Pranata', '081234575004', 14, NULL, '2025-12-06 12:41:03', '2025-12-06 12:41:03'),
(130, 'Umi Khasanah', '20245A005', '1012346405', 'P', NULL, 'Khasanah', '081234575005', 14, NULL, '2025-12-06 12:41:03', '2025-12-06 12:41:03'),
(131, 'Viko Nurhadi', '20245A006', '1012346406', 'L', NULL, 'Nurhadi', '081234575006', 14, NULL, '2025-12-06 12:41:03', '2025-12-06 12:41:03'),
(132, 'Winda Oktavia', '20245A007', '1012346407', 'P', NULL, 'Oktavia', '081234575007', 14, NULL, '2025-12-06 12:41:03', '2025-12-06 12:41:03'),
(133, 'Xavier Putra', '20245A008', '1012346408', 'L', NULL, 'Putra', '081234575008', 14, NULL, '2025-12-06 12:41:03', '2025-12-06 12:41:03'),
(134, 'Yasmin Fitri', '20245A009', '1012346409', 'P', NULL, 'Fitri', '081234575009', 14, NULL, '2025-12-06 12:41:03', '2025-12-06 12:41:03'),
(135, 'Zidan Alfarizi', '20245A010', '1012346410', 'L', NULL, 'Alfarizi', '081234575010', 14, NULL, '2025-12-06 12:41:03', '2025-12-06 12:41:03'),
(136, 'Aldo Saputra', '20245B001', '1012346501', 'L', NULL, 'Saputra', '081234576001', 15, NULL, '2025-12-06 12:41:12', '2025-12-06 12:41:12'),
(137, 'Bella Maulida', '20245B002', '1012346502', 'P', NULL, 'Maulida', '081234576002', 15, NULL, '2025-12-06 12:41:12', '2025-12-06 12:41:12'),
(138, 'Cahyo Putra', '20245B003', '1012346503', 'L', NULL, 'Putra', '081234576003', 15, NULL, '2025-12-06 12:41:12', '2025-12-06 12:41:12'),
(139, 'Dara Kirana', '20245B004', '1012346504', 'P', NULL, 'Kirana', '081234576004', 15, NULL, '2025-12-06 12:41:12', '2025-12-06 12:41:12'),
(140, 'Evan Prasetyo', '20245B005', '1012346505', 'L', NULL, 'Prasetyo', '081234576005', 15, NULL, '2025-12-06 12:41:12', '2025-12-06 12:41:12'),
(141, 'Fiona Pratiwi', '20245B006', '1012346506', 'P', NULL, 'Pratiwi', '081234576006', 15, NULL, '2025-12-06 12:41:12', '2025-12-06 12:41:12'),
(142, 'Genta Wahyudi', '20245B007', '1012346507', 'L', NULL, 'Wahyudi', '081234576007', 15, NULL, '2025-12-06 12:41:12', '2025-12-06 12:41:12'),
(143, 'Hesty Anugrah', '20245B008', '1012346508', 'P', NULL, 'Anugrah', '081234576008', 15, NULL, '2025-12-06 12:41:12', '2025-12-06 12:41:12'),
(144, 'Ivan Dwi', '20245B009', '1012346509', 'L', NULL, 'Dwi', '081234576009', 15, NULL, '2025-12-06 12:41:12', '2025-12-06 12:41:12'),
(145, 'Jelita Sari', '20245B010', '1012346510', 'P', NULL, 'Sari', '081234576010', 15, NULL, '2025-12-06 12:41:12', '2025-12-06 12:41:12'),
(146, 'Karin Aulia', '20246A001', '1012346601', 'P', NULL, 'Aulia', '081234577001', 16, NULL, '2025-12-06 12:41:21', '2025-12-06 12:41:21'),
(147, 'Lutfi Pramana', '20246A002', '1012346602', 'L', NULL, 'Pramana', '081234577002', 16, NULL, '2025-12-06 12:41:21', '2025-12-06 12:41:21'),
(148, 'Mira Salsabila', '20246A003', '1012346603', 'P', NULL, 'Salsabila', '081234577003', 16, NULL, '2025-12-06 12:41:21', '2025-12-06 12:41:21'),
(149, 'Nanda Rizky', '20246A004', '1012346604', 'L', NULL, 'Rizky', '081234577004', 16, NULL, '2025-12-06 12:41:21', '2025-12-06 12:41:21'),
(150, 'Olia Nuraini', '20246A005', '1012346605', 'P', NULL, 'Nuraini', '081234577005', 16, NULL, '2025-12-06 12:41:21', '2025-12-06 12:41:21'),
(151, 'Pandu Wicaksono', '20246A006', '1012346606', 'L', NULL, 'Wicaksono', '081234577006', 16, NULL, '2025-12-06 12:41:21', '2025-12-06 12:41:21'),
(152, 'Qiana Fitri', '20246A007', '1012346607', 'P', NULL, 'Fitri', '081234577007', 16, NULL, '2025-12-06 12:41:21', '2025-12-06 12:41:21'),
(153, 'Rafli Hidayat', '20246A008', '1012346608', 'L', NULL, 'Hidayat', '081234577008', 16, NULL, '2025-12-06 12:41:21', '2025-12-06 12:41:21'),
(154, 'Seli Oktaviani', '20246A009', '1012346609', 'P', NULL, 'Oktaviani', '081234577009', 16, NULL, '2025-12-06 12:41:21', '2025-12-06 12:41:21'),
(155, 'Tomi Prasetya', '20246A010', '1012346610', 'L', NULL, 'Prasetya', '081234577010', 16, NULL, '2025-12-06 12:41:21', '2025-12-06 12:41:21'),
(156, 'Uli Maharani', '20246B001', '1012346701', 'P', NULL, 'Maharani', '081234578001', 17, NULL, '2025-12-06 12:41:31', '2025-12-06 12:41:31'),
(157, 'Vino Pratama', '20246B002', '1012346702', 'L', NULL, 'Pratama', '081234578002', 17, NULL, '2025-12-06 12:41:31', '2025-12-06 12:41:31'),
(158, 'Wina Sari', '20246B003', '1012346703', 'P', NULL, 'Sari', '081234578003', 17, NULL, '2025-12-06 12:41:31', '2025-12-06 12:41:31'),
(159, 'Xander Dwi', '20246B004', '1012346704', 'L', NULL, 'Dwi', '081234578004', 17, NULL, '2025-12-06 12:41:31', '2025-12-06 12:41:31'),
(160, 'Yulia Fitriana', '20246B005', '1012346705', 'P', NULL, 'Fitriana', '081234578005', 17, NULL, '2025-12-06 12:41:31', '2025-12-06 12:41:31'),
(161, 'Zaki Ramdhan', '20246B006', '1012346706', 'L', NULL, 'Ramdhan', '081234578006', 17, NULL, '2025-12-06 12:41:31', '2025-12-06 12:41:31'),
(162, 'Agnes Putri', '20246B007', '1012346707', 'P', NULL, 'Putri', '081234578007', 17, NULL, '2025-12-06 12:41:31', '2025-12-06 12:41:31'),
(163, 'Bahrul Ulum', '20246B008', '1012346708', 'L', NULL, 'Ulum', '081234578008', 17, NULL, '2025-12-06 12:41:31', '2025-12-06 12:41:31'),
(164, 'Cinta Lestari', '20246B009', '1012346709', 'P', NULL, 'Lestari', '081234578009', 17, NULL, '2025-12-06 12:41:31', '2025-12-06 12:41:31'),
(165, 'Dimas Arya', '20246B010', '1012346710', 'L', NULL, 'Arya', '081234578010', 17, NULL, '2025-12-06 12:41:31', '2025-12-06 12:41:31');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `nama_lengkap` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('admin','guru','kepala_sekolah') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'admin',
  `no_telepon` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_login_at` timestamp NULL DEFAULT NULL,
  `last_login_ip` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_login_user_agent` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `nama_lengkap`, `username`, `email`, `password_hash`, `role`, `no_telepon`, `avatar_path`, `remember_token`, `last_login_at`, `last_login_ip`, `last_login_user_agent`, `created_at`, `updated_at`) VALUES
(1, 'Administrator', 'admin', 'admin@example.com', '$2y$12$d6KNis1xodtptqgADBj8hevPrrhUhrGcOfLsLi2D66dD.tyCWvbXu', 'admin', '081234567890', NULL, NULL, '2025-12-07 18:31:56', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-28 10:53:29', '2025-12-07 18:31:56'),
(2, 'Guru', 'guru', 'guru@example.com', '$2y$12$PWuO5MDafidOt4iTIBIFduSsfN0amu6SNvIVvxjZ0J7nyC8.ZooEm', 'guru', '081234567891', NULL, NULL, '2025-12-07 07:14:50', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-28 10:53:30', '2025-12-07 07:14:50'),
(3, 'Kepala Sekolah', 'kepala', 'kepala@example.com', '$2y$12$LsTKx1GaeHV9G.5l8YT83OMl/bF.rqyHlQ1cgwpmOnBmwadn.4mxe', 'kepala_sekolah', '081234567892', NULL, NULL, '2025-12-07 02:27:42', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-11-28 10:53:30', '2025-12-07 02:27:42'),
(6, 'guru1a', 'guru1a', 'guru1a@example.com', '$2y$12$fQgphRmARUQQPjArEB7NW.O/3GbyV0pgx46j4Z4L92cFHXkiv0jUe', 'guru', '089664210818', NULL, NULL, '2025-12-07 18:39:32', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-12-06 05:02:13', '2025-12-07 18:39:32'),
(7, 'guru1b', 'guru1b', 'guru1b@example.com', '$2y$12$WP6ENemlVbkYFsIS1d5nVuqqDlT4OXN3S2fM0FHxK1sHhqybuhUpa', 'guru', '089664210818', NULL, NULL, NULL, NULL, NULL, '2025-12-06 05:02:34', '2025-12-06 05:02:34'),
(8, 'guru2a', 'guru2a', 'guru2a@example.com', '$2y$12$Yr.772pbI0CIn1B9ab0YS.tBgMpzhwYJyB4hxua59AFTE5U/hmfE.', 'guru', '089664210818', NULL, NULL, '2025-12-06 05:49:49', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-12-06 05:02:55', '2025-12-06 05:49:49'),
(9, 'guru2b', 'guru2b', 'guru2b@example.com', '$2y$12$VoE2N76kbP6zSsdcmExm9uLxYoyEZdd8SD9Q8XH7yTV/Gl0zxKOs2', 'guru', '089664210818', NULL, NULL, '2025-12-06 11:14:28', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-12-06 05:03:13', '2025-12-06 11:14:28'),
(10, 'guru3a', 'guru3a', 'guru3a@example.com', '$2y$12$5t3wBZ94XxkaaPYbYbS.aurg6fgOfZ5Ex0iVC6WNdu23NYYTUIF0u', 'guru', '089664210818', NULL, NULL, NULL, NULL, NULL, '2025-12-06 05:04:01', '2025-12-06 05:04:01'),
(11, 'guru3b', 'guru3b', 'guru3b@example.com', '$2y$12$nkQfzupgHizBNGlm1qZs5uOjrx.ttlQt392ZLbA9PHkwknbEzt/Su', 'guru', '089664210818', NULL, NULL, NULL, NULL, NULL, '2025-12-06 05:04:23', '2025-12-06 05:04:23'),
(12, 'guru4a', 'guru4a', 'guru4a@example.com', '$2y$12$ZVnoPiM7ynGNfC.9vKATOujQ8kygTADEBafPiPHAydbqvmE76izMK', 'guru', '089664210818', NULL, NULL, NULL, NULL, NULL, '2025-12-06 05:04:49', '2025-12-06 05:04:49'),
(13, 'guru4b', 'guru4b', 'guru4b@example.com', '$2y$12$Sz49smUeMIfp6kksUgD7E.5Eu5XDa0uy/P1LT.TFpj855w9yMUDuy', 'guru', '089664210818', NULL, NULL, NULL, NULL, NULL, '2025-12-06 05:05:08', '2025-12-06 05:05:08'),
(14, 'guru5a', 'guru5a', 'guru5a@example.com', '$2y$12$20P1rteF/8lFAv68PXizjeC8KMWsGVdHuu0E.U/daVu1JSFu2X9Qm', 'guru', '089664210818', NULL, NULL, NULL, NULL, NULL, '2025-12-06 05:06:02', '2025-12-06 05:06:02'),
(15, 'guru5b', 'guru5b', 'guru5b@example.com', '$2y$12$lVLrpRoLqitdVePYT8jtA.seSXv5NNoowSCBxIEbBUEfnw06I2QmK', 'guru', '089664210818', NULL, NULL, NULL, NULL, NULL, '2025-12-06 05:06:38', '2025-12-06 05:06:38'),
(16, 'guru6a', 'guru6a', 'guru6a@example.com', '$2y$12$LF.qPgxGKZsI95F2tQbYAu0RntrEOOSHd.4bZCeknJFaVAGob1wsG', 'guru', '089664210818', NULL, NULL, '2025-12-06 11:26:19', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-12-06 05:06:56', '2025-12-06 11:26:19'),
(17, 'guru6b', 'guru6b', 'guru6b@example.com', '$2y$12$VIKwqMh4SO.aSLm7zNvG9.RL5rq0TM54xG.QD4DgYcFW425HYpZaG', 'guru', '089664210818', NULL, NULL, NULL, NULL, NULL, '2025-12-06 05:07:25', '2025-12-06 05:07:25');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `absensi_harian`
--
ALTER TABLE `absensi_harian`
  ADD PRIMARY KEY (`id`),
  ADD KEY `absensi_harian_siswa_id_foreign` (`siswa_id`),
  ADD KEY `absensi_harian_perangkat_masuk_id_foreign` (`perangkat_masuk_id`),
  ADD KEY `absensi_harian_perangkat_pulang_id_foreign` (`perangkat_pulang_id`);

--
-- Indeks untuk tabel `kelas`
--
ALTER TABLE `kelas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kelas_guru_foreign` (`guru`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `perangkat`
--
ALTER TABLE `perangkat`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `perangkat_device_uid_unique` (`device_uid`);

--
-- Indeks untuk tabel `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indeks untuk tabel `siswa`
--
ALTER TABLE `siswa`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `siswa_finger_id_unique` (`finger_id`),
  ADD UNIQUE KEY `siswa_nis_unique` (`nis`),
  ADD UNIQUE KEY `siswa_nisn_unique` (`nisn`),
  ADD KEY `siswa_kelas_id_foreign` (`kelas_id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_username_unique` (`username`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `absensi_harian`
--
ALTER TABLE `absensi_harian`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=145;

--
-- AUTO_INCREMENT untuk tabel `kelas`
--
ALTER TABLE `kelas`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT untuk tabel `perangkat`
--
ALTER TABLE `perangkat`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `siswa`
--
ALTER TABLE `siswa`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=166;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `absensi_harian`
--
ALTER TABLE `absensi_harian`
  ADD CONSTRAINT `absensi_harian_perangkat_masuk_id_foreign` FOREIGN KEY (`perangkat_masuk_id`) REFERENCES `perangkat` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `absensi_harian_perangkat_pulang_id_foreign` FOREIGN KEY (`perangkat_pulang_id`) REFERENCES `perangkat` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `absensi_harian_siswa_id_foreign` FOREIGN KEY (`siswa_id`) REFERENCES `siswa` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `kelas`
--
ALTER TABLE `kelas`
  ADD CONSTRAINT `kelas_guru_foreign` FOREIGN KEY (`guru`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `siswa`
--
ALTER TABLE `siswa`
  ADD CONSTRAINT `siswa_kelas_id_foreign` FOREIGN KEY (`kelas_id`) REFERENCES `kelas` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
