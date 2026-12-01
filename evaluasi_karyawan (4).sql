-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 01 Des 2026 pada 10.52
-- Versi server: 10.4.28-MariaDB
-- Versi PHP: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `evaluasi_karyawan`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `attendances`
--

CREATE TABLE `attendances` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `tanggal` date NOT NULL,
  `jam_masuk` time DEFAULT NULL,
  `jam_pulang` time DEFAULT NULL,
  `work_mode` enum('wfo','hybrid','lapangan','izin','sakit','alpha') NOT NULL,
  `telat_menit` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `keterangan` text DEFAULT NULL,
  `lat_masuk` decimal(10,7) DEFAULT NULL,
  `lng_masuk` decimal(10,7) DEFAULT NULL,
  `lat_pulang` decimal(10,7) DEFAULT NULL,
  `lng_pulang` decimal(10,7) DEFAULT NULL,
  `verifikasi_status` enum('tidak_perlu','menunggu','disetujui','ditolak') NOT NULL DEFAULT 'tidak_perlu',
  `verified_by` bigint(20) UNSIGNED DEFAULT NULL,
  `verified_at` timestamp NULL DEFAULT NULL,
  `catatan_verifikasi` varchar(255) DEFAULT NULL,
  `source` enum('web','mobile','sistem') NOT NULL DEFAULT 'web',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `foto_masuk` varchar(255) DEFAULT NULL,
  `foto_pulang` varchar(255) DEFAULT NULL,
  `jarak_masuk_meter` int(10) UNSIGNED DEFAULT NULL,
  `akurasi_masuk_meter` int(10) UNSIGNED DEFAULT NULL,
  `pulang_cepat_menit` smallint(5) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `attendances`
--

INSERT INTO `attendances` (`id`, `user_id`, `tanggal`, `jam_masuk`, `jam_pulang`, `work_mode`, `telat_menit`, `keterangan`, `lat_masuk`, `lng_masuk`, `lat_pulang`, `lng_pulang`, `verifikasi_status`, `verified_by`, `verified_at`, `catatan_verifikasi`, `source`, `created_at`, `updated_at`, `foto_masuk`, `foto_pulang`, `jarak_masuk_meter`, `akurasi_masuk_meter`, `pulang_cepat_menit`) VALUES
(104, 5, '2026-09-22', '09:56:15', NULL, 'wfo', 116, NULL, -6.9770348, 107.6322462, NULL, NULL, 'tidak_perlu', NULL, NULL, NULL, 'web', '2026-09-22 02:56:16', '2026-09-22 02:56:16', 'absensi/2026/09/masuk-51bcd546-c779-4ec8-9201-7351b8fb1edb.jpg', NULL, 33, 100, 0),
(105, 5, '2026-10-15', '15:12:54', '15:13:28', 'wfo', 432, NULL, -6.9770208, 107.6322053, -6.9770216, 107.6322218, 'tidak_perlu', NULL, NULL, NULL, 'web', '2026-10-15 08:12:57', '2026-10-15 08:13:28', 'absensi/2026/10/masuk-cb8d65e7-a446-498f-8de6-ad7a4a0f63b8.jpg', 'absensi/2026/10/pulang-5fec8ad2-f45a-4b4e-a5f5-8ee8ab46ff42.jpg', 37, 90, 106),
(107, 5, '2026-11-30', '20:10:25', NULL, 'wfo', 730, 'qqa', -6.9769846, 107.6322799, NULL, NULL, 'tidak_perlu', NULL, NULL, NULL, 'web', '2026-11-30 13:10:28', '2026-11-30 13:10:28', 'absensi/2026/11/masuk-db22dc1f-3155-492e-a4a3-3f8d7369410f.jpg', NULL, 36, 92, 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `divisions`
--

CREATE TABLE `divisions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(100) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `jenis_report` enum('harian','mingguan') NOT NULL DEFAULT 'harian',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `divisions`
--

INSERT INTO `divisions` (`id`, `nama`, `deskripsi`, `jenis_report`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'IT', NULL, 'harian', 1, '2026-09-20 02:03:58', '2026-09-20 02:03:58'),
(2, 'Promosi', NULL, 'harian', 1, '2026-09-20 02:03:58', '2026-09-20 02:03:58'),
(3, 'Ilustrator', NULL, 'harian', 1, '2026-09-20 02:03:58', '2026-09-20 02:03:58'),
(4, 'Penulis', NULL, 'harian', 1, '2026-09-20 02:03:58', '2026-09-20 02:03:58'),
(5, 'Editor', NULL, 'harian', 1, '2026-09-20 02:03:58', '2026-09-20 02:03:58');

-- --------------------------------------------------------

--
-- Struktur dari tabel `division_histories`
--

CREATE TABLE `division_histories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `division_id` bigint(20) UNSIGNED NOT NULL,
  `jenis_report` enum('harian','mingguan') NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `berlaku_sampai` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `division_user`
--

CREATE TABLE `division_user` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `division_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `is_head` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `division_user`
--

INSERT INTO `division_user` (`id`, `division_id`, `user_id`, `is_head`, `created_at`, `updated_at`) VALUES
(1, 1, 3, 0, '2026-09-20 02:29:46', '2026-09-20 05:22:13'),
(2, 2, 4, 1, '2026-09-20 02:29:47', '2026-09-20 02:29:47'),
(3, 3, 4, 1, '2026-09-20 02:29:47', '2026-09-20 02:29:47'),
(4, 1, 5, 0, '2026-09-20 02:29:47', '2026-09-20 05:22:13'),
(5, 4, 6, 0, '2026-09-20 02:29:47', '2026-09-20 02:29:47'),
(6, 1, 7, 1, '2026-09-20 05:21:47', '2026-09-20 05:23:19');

-- --------------------------------------------------------

--
-- Struktur dari tabel `follow_up_decisions`
--

CREATE TABLE `follow_up_decisions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `tanggal` date NOT NULL,
  `keputusan` enum('dimaklumi','alpha') NOT NULL,
  `temuan` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`temuan`)),
  `attendance_snapshot` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`attendance_snapshot`)),
  `catatan` varchar(255) DEFAULT NULL,
  `decided_by` bigint(20) UNSIGNED DEFAULT NULL,
  `decided_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `holidays`
--

CREATE TABLE `holidays` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tanggal` date NOT NULL,
  `keterangan` varchar(150) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `holidays`
--

INSERT INTO `holidays` (`id`, `tanggal`, `keterangan`, `created_at`, `updated_at`) VALUES
(1, '2026-08-17', 'HUT Kemerdekaan RI', '2026-09-20 11:16:33', '2026-09-20 11:16:33');

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2026_11_14_211942_create_sessions_table', 1),
(2, '2026_11_15_000001_revisi_penilaian_sp_dan_masa_akun', 1),
(3, '0001_01_01_000000_create_skema_dasar', 2),
(4, '2026_11_28_000001_create_division_histories_table', 2);

-- --------------------------------------------------------

--
-- Struktur dari tabel `monthly_summaries`
--

CREATE TABLE `monthly_summaries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `tahun` smallint(5) UNSIGNED NOT NULL,
  `bulan` tinyint(3) UNSIGNED NOT NULL,
  `hari_kerja` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `hari_wfo` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `hari_hybrid` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `hari_lapangan` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `hari_izin` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `hari_sakit` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `hari_alpha` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `total_telat_kali` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `total_telat_menit` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `report_wajib` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `report_tepat_waktu` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `rata_rating` decimal(3,2) DEFAULT NULL,
  `skor_kehadiran` decimal(5,2) NOT NULL DEFAULT 0.00,
  `skor_report` decimal(5,2) NOT NULL DEFAULT 0.00,
  `skor_kualitas` decimal(5,2) NOT NULL DEFAULT 0.00,
  `jumlah_sp` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `sp_tertinggi` tinyint(3) UNSIGNED DEFAULT NULL,
  `potongan_alpha` decimal(6,2) NOT NULL DEFAULT 0.00,
  `potongan_sp` decimal(6,2) NOT NULL DEFAULT 0.00,
  `skor_total` decimal(5,2) NOT NULL DEFAULT 0.00,
  `gaji_pokok` decimal(12,2) NOT NULL DEFAULT 0.00,
  `gaji_terhitung` decimal(12,2) NOT NULL DEFAULT 0.00,
  `total_tunjangan` decimal(12,2) NOT NULL DEFAULT 0.00,
  `gaji_total` decimal(12,2) NOT NULL DEFAULT 0.00,
  `rule_snapshot` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`rule_snapshot`)),
  `catatan_head` text DEFAULT NULL,
  `catatan_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('draft','final') NOT NULL DEFAULT 'draft',
  `generated_at` timestamp NULL DEFAULT NULL,
  `finalized_by` bigint(20) UNSIGNED DEFAULT NULL,
  `finalized_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `monthly_summaries`
--

INSERT INTO `monthly_summaries` (`id`, `user_id`, `tahun`, `bulan`, `hari_kerja`, `hari_wfo`, `hari_hybrid`, `hari_lapangan`, `hari_izin`, `hari_sakit`, `hari_alpha`, `total_telat_kali`, `total_telat_menit`, `report_wajib`, `report_tepat_waktu`, `rata_rating`, `skor_kehadiran`, `skor_report`, `skor_kualitas`, `jumlah_sp`, `sp_tertinggi`, `potongan_alpha`, `potongan_sp`, `skor_total`, `gaji_pokok`, `gaji_terhitung`, `total_tunjangan`, `gaji_total`, `rule_snapshot`, `catatan_head`, `catatan_by`, `status`, `generated_at`, `finalized_by`, `finalized_at`, `created_at`, `updated_at`) VALUES
(1, 7, 2026, 11, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 0.00, 0.00, 0.00, 0, NULL, 0.00, 0.00, 100.00, 1000000.00, 0.00, 0.00, 0.00, '{\"versi_skor\":2,\"potongan\":{\"alpha\":5,\"sp1\":10,\"sp2\":20,\"sp3\":30},\"surat_peringatan\":[],\"bolong_menunggu\":20,\"hari_tanpa_catatan\":20,\"hari_kerja_bulan\":21,\"gaji_harian\":47619.05,\"batas_hitung\":\"2026-11-28\",\"lapangan_menunggu\":0,\"lapangan_ditolak\":0,\"aturan\":{\"wfo\":{\"persen\":100,\"tunjangan\":25000},\"hybrid\":{\"persen\":100,\"tunjangan\":0},\"lapangan\":{\"persen\":100,\"tunjangan\":50000},\"izin\":{\"persen\":0,\"tunjangan\":0},\"sakit\":{\"persen\":100,\"tunjangan\":0},\"alpha\":{\"persen\":0,\"tunjangan\":0}},\"hari_tanpa_pulang\":0,\"report_tidak_dikirim\":0,\"report_terlambat\":0}', NULL, NULL, 'draft', '2026-11-28 11:07:55', NULL, NULL, '2026-11-28 11:07:55', '2026-11-28 11:07:55'),
(2, 5, 2026, 11, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 0.00, 0.00, 0.00, 0, NULL, 0.00, 0.00, 100.00, 4500000.00, 0.00, 0.00, 0.00, '{\"versi_skor\":2,\"potongan\":{\"alpha\":5,\"sp1\":10,\"sp2\":20,\"sp3\":30},\"surat_peringatan\":[],\"bolong_menunggu\":20,\"hari_tanpa_catatan\":20,\"hari_kerja_bulan\":21,\"gaji_harian\":214285.71,\"batas_hitung\":\"2026-11-28\",\"lapangan_menunggu\":0,\"lapangan_ditolak\":0,\"aturan\":{\"wfo\":{\"persen\":100,\"tunjangan\":25000},\"hybrid\":{\"persen\":100,\"tunjangan\":0},\"lapangan\":{\"persen\":100,\"tunjangan\":50000},\"izin\":{\"persen\":0,\"tunjangan\":0},\"sakit\":{\"persen\":100,\"tunjangan\":0},\"alpha\":{\"persen\":0,\"tunjangan\":0}},\"hari_tanpa_pulang\":0,\"report_tidak_dikirim\":0,\"report_terlambat\":0}', NULL, NULL, 'draft', '2026-11-28 11:07:55', NULL, NULL, '2026-11-28 11:07:55', '2026-11-28 11:07:55'),
(3, 3, 2026, 11, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 0.00, 0.00, 0.00, 0, NULL, 0.00, 0.00, 100.00, 6000000.00, 0.00, 0.00, 0.00, '{\"versi_skor\":2,\"potongan\":{\"alpha\":5,\"sp1\":10,\"sp2\":20,\"sp3\":30},\"surat_peringatan\":[],\"bolong_menunggu\":20,\"hari_tanpa_catatan\":20,\"hari_kerja_bulan\":21,\"gaji_harian\":285714.29,\"batas_hitung\":\"2026-11-28\",\"lapangan_menunggu\":0,\"lapangan_ditolak\":0,\"aturan\":{\"wfo\":{\"persen\":100,\"tunjangan\":25000},\"hybrid\":{\"persen\":100,\"tunjangan\":0},\"lapangan\":{\"persen\":100,\"tunjangan\":50000},\"izin\":{\"persen\":0,\"tunjangan\":0},\"sakit\":{\"persen\":100,\"tunjangan\":0},\"alpha\":{\"persen\":0,\"tunjangan\":0}},\"hari_tanpa_pulang\":0,\"report_tidak_dikirim\":0,\"report_terlambat\":0}', NULL, NULL, 'draft', '2026-11-28 11:07:55', NULL, NULL, '2026-11-28 11:07:55', '2026-11-28 11:07:55'),
(4, 4, 2026, 11, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 0.00, 0.00, 0.00, 0, NULL, 0.00, 0.00, 100.00, 6000000.00, 0.00, 0.00, 0.00, '{\"versi_skor\":2,\"potongan\":{\"alpha\":5,\"sp1\":10,\"sp2\":20,\"sp3\":30},\"surat_peringatan\":[],\"bolong_menunggu\":20,\"hari_tanpa_catatan\":20,\"hari_kerja_bulan\":21,\"gaji_harian\":285714.29,\"batas_hitung\":\"2026-11-28\",\"lapangan_menunggu\":0,\"lapangan_ditolak\":0,\"aturan\":{\"wfo\":{\"persen\":100,\"tunjangan\":25000},\"hybrid\":{\"persen\":100,\"tunjangan\":0},\"lapangan\":{\"persen\":100,\"tunjangan\":50000},\"izin\":{\"persen\":0,\"tunjangan\":0},\"sakit\":{\"persen\":100,\"tunjangan\":0},\"alpha\":{\"persen\":0,\"tunjangan\":0}},\"hari_tanpa_pulang\":0,\"report_tidak_dikirim\":0,\"report_terlambat\":0}', NULL, NULL, 'draft', '2026-11-28 11:07:55', NULL, NULL, '2026-11-28 11:07:55', '2026-11-28 11:07:55'),
(5, 1, 2026, 11, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 0.00, 0.00, 0.00, 0, NULL, 0.00, 0.00, 100.00, 5000000.00, 0.00, 0.00, 0.00, '{\"versi_skor\":2,\"potongan\":{\"alpha\":5,\"sp1\":10,\"sp2\":20,\"sp3\":30},\"surat_peringatan\":[],\"bolong_menunggu\":20,\"hari_tanpa_catatan\":20,\"hari_kerja_bulan\":21,\"gaji_harian\":238095.24,\"batas_hitung\":\"2026-11-28\",\"lapangan_menunggu\":0,\"lapangan_ditolak\":0,\"aturan\":{\"wfo\":{\"persen\":100,\"tunjangan\":25000},\"hybrid\":{\"persen\":100,\"tunjangan\":0},\"lapangan\":{\"persen\":100,\"tunjangan\":50000},\"izin\":{\"persen\":0,\"tunjangan\":0},\"sakit\":{\"persen\":100,\"tunjangan\":0},\"alpha\":{\"persen\":0,\"tunjangan\":0}},\"hari_tanpa_pulang\":0,\"report_tidak_dikirim\":0,\"report_terlambat\":0}', NULL, NULL, 'draft', '2026-11-28 11:07:55', NULL, NULL, '2026-11-28 11:07:55', '2026-11-28 11:07:55'),
(6, 6, 2026, 11, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 0.00, 0.00, 0.00, 0, NULL, 0.00, 0.00, 100.00, 1500000.00, 0.00, 0.00, 0.00, '{\"versi_skor\":2,\"potongan\":{\"alpha\":5,\"sp1\":10,\"sp2\":20,\"sp3\":30},\"surat_peringatan\":[],\"bolong_menunggu\":20,\"hari_tanpa_catatan\":20,\"hari_kerja_bulan\":21,\"gaji_harian\":71428.57,\"batas_hitung\":\"2026-11-28\",\"lapangan_menunggu\":0,\"lapangan_ditolak\":0,\"aturan\":{\"wfo\":{\"persen\":100,\"tunjangan\":25000},\"hybrid\":{\"persen\":100,\"tunjangan\":0},\"lapangan\":{\"persen\":100,\"tunjangan\":50000},\"izin\":{\"persen\":0,\"tunjangan\":0},\"sakit\":{\"persen\":100,\"tunjangan\":0},\"alpha\":{\"persen\":0,\"tunjangan\":0}},\"hari_tanpa_pulang\":0,\"report_tidak_dikirim\":0,\"report_terlambat\":0}', NULL, NULL, 'draft', '2026-11-28 11:07:55', NULL, NULL, '2026-11-28 11:07:55', '2026-11-28 11:07:55'),
(7, 7, 2026, 10, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 0.00, 0.00, 0.00, 0, NULL, 0.00, 0.00, 100.00, 1000000.00, 0.00, 0.00, 0.00, '{\"versi_skor\":2,\"potongan\":{\"alpha\":5,\"sp1\":10,\"sp2\":20,\"sp3\":30},\"surat_peringatan\":[],\"bolong_menunggu\":22,\"hari_tanpa_catatan\":22,\"hari_kerja_bulan\":22,\"gaji_harian\":45454.55,\"batas_hitung\":\"2026-10-31\",\"lapangan_menunggu\":0,\"lapangan_ditolak\":0,\"aturan\":{\"wfo\":{\"persen\":100,\"tunjangan\":0},\"hybrid\":{\"persen\":100,\"tunjangan\":0},\"lapangan\":{\"persen\":100,\"tunjangan\":0},\"izin\":{\"persen\":0,\"tunjangan\":0},\"sakit\":{\"persen\":100,\"tunjangan\":0},\"alpha\":{\"persen\":0,\"tunjangan\":0}},\"hari_tanpa_pulang\":0,\"report_tidak_dikirim\":0,\"report_terlambat\":0}', NULL, NULL, 'draft', '2026-11-28 12:03:28', NULL, NULL, '2026-11-28 12:03:28', '2026-11-28 12:03:28'),
(8, 5, 2026, 10, 22, 1, 0, 0, 0, 0, 0, 1, 432, 1, 1, NULL, 0.00, 0.00, 0.00, 0, NULL, 0.00, 0.00, 100.00, 4500000.00, 204545.45, 0.00, 204545.45, '{\"versi_skor\":2,\"potongan\":{\"alpha\":5,\"sp1\":10,\"sp2\":20,\"sp3\":30},\"surat_peringatan\":[],\"bolong_menunggu\":21,\"hari_tanpa_catatan\":21,\"hari_kerja_bulan\":22,\"gaji_harian\":204545.45,\"batas_hitung\":\"2026-10-31\",\"lapangan_menunggu\":0,\"lapangan_ditolak\":0,\"aturan\":{\"wfo\":{\"persen\":100,\"tunjangan\":0},\"hybrid\":{\"persen\":100,\"tunjangan\":0},\"lapangan\":{\"persen\":100,\"tunjangan\":0},\"izin\":{\"persen\":0,\"tunjangan\":0},\"sakit\":{\"persen\":100,\"tunjangan\":0},\"alpha\":{\"persen\":0,\"tunjangan\":0}},\"hari_tanpa_pulang\":0,\"report_tidak_dikirim\":0,\"report_terlambat\":0}', NULL, NULL, 'draft', '2026-11-28 12:03:29', NULL, NULL, '2026-11-28 12:03:29', '2026-11-28 12:03:29'),
(9, 3, 2026, 10, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 0.00, 0.00, 0.00, 0, NULL, 0.00, 0.00, 100.00, 6000000.00, 0.00, 0.00, 0.00, '{\"versi_skor\":2,\"potongan\":{\"alpha\":5,\"sp1\":10,\"sp2\":20,\"sp3\":30},\"surat_peringatan\":[],\"bolong_menunggu\":22,\"hari_tanpa_catatan\":22,\"hari_kerja_bulan\":22,\"gaji_harian\":272727.27,\"batas_hitung\":\"2026-10-31\",\"lapangan_menunggu\":0,\"lapangan_ditolak\":0,\"aturan\":{\"wfo\":{\"persen\":100,\"tunjangan\":0},\"hybrid\":{\"persen\":100,\"tunjangan\":0},\"lapangan\":{\"persen\":100,\"tunjangan\":0},\"izin\":{\"persen\":0,\"tunjangan\":0},\"sakit\":{\"persen\":100,\"tunjangan\":0},\"alpha\":{\"persen\":0,\"tunjangan\":0}},\"hari_tanpa_pulang\":0,\"report_tidak_dikirim\":0,\"report_terlambat\":0}', NULL, NULL, 'draft', '2026-11-28 12:03:29', NULL, NULL, '2026-11-28 12:03:29', '2026-11-28 12:03:29'),
(10, 4, 2026, 10, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 0.00, 0.00, 0.00, 0, NULL, 0.00, 0.00, 100.00, 6000000.00, 0.00, 0.00, 0.00, '{\"versi_skor\":2,\"potongan\":{\"alpha\":5,\"sp1\":10,\"sp2\":20,\"sp3\":30},\"surat_peringatan\":[],\"bolong_menunggu\":22,\"hari_tanpa_catatan\":22,\"hari_kerja_bulan\":22,\"gaji_harian\":272727.27,\"batas_hitung\":\"2026-10-31\",\"lapangan_menunggu\":0,\"lapangan_ditolak\":0,\"aturan\":{\"wfo\":{\"persen\":100,\"tunjangan\":0},\"hybrid\":{\"persen\":100,\"tunjangan\":0},\"lapangan\":{\"persen\":100,\"tunjangan\":0},\"izin\":{\"persen\":0,\"tunjangan\":0},\"sakit\":{\"persen\":100,\"tunjangan\":0},\"alpha\":{\"persen\":0,\"tunjangan\":0}},\"hari_tanpa_pulang\":0,\"report_tidak_dikirim\":0,\"report_terlambat\":0}', NULL, NULL, 'draft', '2026-11-28 12:03:29', NULL, NULL, '2026-11-28 12:03:29', '2026-11-28 12:03:29'),
(11, 1, 2026, 10, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 0.00, 0.00, 0.00, 0, NULL, 0.00, 0.00, 100.00, 5000000.00, 0.00, 0.00, 0.00, '{\"versi_skor\":2,\"potongan\":{\"alpha\":5,\"sp1\":10,\"sp2\":20,\"sp3\":30},\"surat_peringatan\":[],\"bolong_menunggu\":22,\"hari_tanpa_catatan\":22,\"hari_kerja_bulan\":22,\"gaji_harian\":227272.73,\"batas_hitung\":\"2026-10-31\",\"lapangan_menunggu\":0,\"lapangan_ditolak\":0,\"aturan\":{\"wfo\":{\"persen\":100,\"tunjangan\":0},\"hybrid\":{\"persen\":100,\"tunjangan\":0},\"lapangan\":{\"persen\":100,\"tunjangan\":0},\"izin\":{\"persen\":0,\"tunjangan\":0},\"sakit\":{\"persen\":100,\"tunjangan\":0},\"alpha\":{\"persen\":0,\"tunjangan\":0}},\"hari_tanpa_pulang\":0,\"report_tidak_dikirim\":0,\"report_terlambat\":0}', NULL, NULL, 'draft', '2026-11-28 12:03:29', NULL, NULL, '2026-11-28 12:03:29', '2026-11-28 12:03:29'),
(12, 6, 2026, 10, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 0.00, 0.00, 0.00, 0, NULL, 0.00, 0.00, 100.00, 1500000.00, 0.00, 0.00, 0.00, '{\"versi_skor\":2,\"potongan\":{\"alpha\":5,\"sp1\":10,\"sp2\":20,\"sp3\":30},\"surat_peringatan\":[],\"bolong_menunggu\":22,\"hari_tanpa_catatan\":22,\"hari_kerja_bulan\":22,\"gaji_harian\":68181.82,\"batas_hitung\":\"2026-10-31\",\"lapangan_menunggu\":0,\"lapangan_ditolak\":0,\"aturan\":{\"wfo\":{\"persen\":100,\"tunjangan\":0},\"hybrid\":{\"persen\":100,\"tunjangan\":0},\"lapangan\":{\"persen\":100,\"tunjangan\":0},\"izin\":{\"persen\":0,\"tunjangan\":0},\"sakit\":{\"persen\":100,\"tunjangan\":0},\"alpha\":{\"persen\":0,\"tunjangan\":0}},\"hari_tanpa_pulang\":0,\"report_tidak_dikirim\":0,\"report_terlambat\":0}', NULL, NULL, 'draft', '2026-11-28 12:03:29', NULL, NULL, '2026-11-28 12:03:29', '2026-11-28 12:03:29');

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `reports`
--

CREATE TABLE `reports` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `division_id` bigint(20) UNSIGNED NOT NULL,
  `jenis` enum('harian','mingguan') NOT NULL,
  `periode_mulai` date NOT NULL,
  `periode_selesai` date NOT NULL,
  `kendala` text DEFAULT NULL,
  `rencana` text DEFAULT NULL,
  `status` enum('draft','submitted','revisi','approved') NOT NULL DEFAULT 'draft',
  `submitted_at` timestamp NULL DEFAULT NULL,
  `is_terlambat` tinyint(1) NOT NULL DEFAULT 0,
  `rating` tinyint(3) UNSIGNED DEFAULT NULL,
  `catatan_head` text DEFAULT NULL,
  `reviewed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `reports`
--

INSERT INTO `reports` (`id`, `user_id`, `division_id`, `jenis`, `periode_mulai`, `periode_selesai`, `kendala`, `rencana`, `status`, `submitted_at`, `is_terlambat`, `rating`, `catatan_head`, `reviewed_by`, `reviewed_at`, `created_at`, `updated_at`) VALUES
(81, 5, 1, 'harian', '2026-09-22', '2026-09-22', NULL, NULL, 'submitted', '2026-09-22 02:57:35', 0, NULL, NULL, NULL, NULL, '2026-09-22 02:57:35', '2026-09-22 02:57:35'),
(82, 5, 1, 'harian', '2026-10-15', '2026-10-15', NULL, NULL, 'submitted', '2026-10-15 08:13:18', 0, NULL, NULL, NULL, NULL, '2026-10-15 08:13:18', '2026-10-15 08:13:18');

-- --------------------------------------------------------

--
-- Struktur dari tabel `report_items`
--

CREATE TABLE `report_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `report_id` bigint(20) UNSIGNED NOT NULL,
  `judul` varchar(200) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `durasi_jam` decimal(4,2) DEFAULT NULL,
  `progress_persen` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `status` enum('selesai','berjalan','terhambat') NOT NULL DEFAULT 'berjalan',
  `bukti_url` varchar(500) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `report_items`
--

INSERT INTO `report_items` (`id`, `report_id`, `judul`, `deskripsi`, `durasi_jam`, `progress_persen`, `status`, `bukti_url`, `created_at`, `updated_at`) VALUES
(198, 81, 'mmmmmxnnx', 'xxxxxxxxxxxxxxxxxxxxx', 8.00, 0, 'berjalan', NULL, '2026-09-22 02:57:35', '2026-09-22 02:57:35'),
(199, 82, 'aaaaaaaaa', 'aa', 2.00, 0, 'selesai', NULL, '2026-10-15 08:13:18', '2026-10-15 08:13:18');

-- --------------------------------------------------------

--
-- Struktur dari tabel `salary_rules`
--

CREATE TABLE `salary_rules` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `work_mode` enum('wfo','hybrid','lapangan','izin','sakit','alpha') NOT NULL,
  `persen_gaji` tinyint(3) UNSIGNED NOT NULL DEFAULT 100,
  `tunjangan_harian` decimal(12,2) NOT NULL DEFAULT 0.00,
  `keterangan` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `salary_rules`
--

INSERT INTO `salary_rules` (`id`, `work_mode`, `persen_gaji`, `tunjangan_harian`, `keterangan`, `created_at`, `updated_at`) VALUES
(1, 'wfo', 100, 0.00, 'Contoh, sesuaikan kebijakan', '2026-09-20 02:03:58', '2026-11-28 11:08:36'),
(2, 'hybrid', 100, 0.00, 'Contoh, sesuaikan kebijakan', '2026-09-20 02:03:58', '2026-09-20 02:03:58'),
(3, 'lapangan', 100, 0.00, 'Contoh, hanya jika terverifikasi', '2026-09-20 02:03:58', '2026-11-28 11:08:36'),
(4, 'izin', 0, 0.00, 'Contoh, sesuaikan kebijakan', '2026-09-20 02:03:58', '2026-09-20 02:03:58'),
(5, 'sakit', 100, 0.00, 'Contoh, sesuaikan kebijakan', '2026-09-20 02:03:58', '2026-09-20 02:03:58'),
(6, 'alpha', 0, 0.00, 'Tanpa keterangan', '2026-09-20 02:03:58', '2026-09-20 02:03:58');

-- --------------------------------------------------------

--
-- Struktur dari tabel `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('HDP1r3jCRe1b1DRXYStMChyYvuAAkqkbcysCYyB1', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJwSmZjWWhLa3VlZ3VpWDZrdWI4NEtmSU1TbFE5Y0VDWGVMT3BsU1FOIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2VtcGxveWVlcyIsInJvdXRlIjoiZW1wbG95ZWVzLmluZGV4In0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjoxfQ==', 1796045804);

-- --------------------------------------------------------

--
-- Struktur dari tabel `settings`
--

CREATE TABLE `settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `key` varchar(100) NOT NULL,
  `value` varchar(255) NOT NULL,
  `keterangan` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `settings`
--

INSERT INTO `settings` (`id`, `key`, `value`, `keterangan`, `created_at`, `updated_at`) VALUES
(1, 'jam_masuk', '08:00', 'Jam masuk kantor', '2026-09-20 02:03:58', '2026-09-20 02:03:58'),
(2, 'jam_pulang', '17:00', 'Jam pulang kantor', '2026-09-20 02:03:58', '2026-09-20 02:03:58'),
(3, 'toleransi_telat_menit', '0', 'Toleransi keterlambatan (menit)', '2026-09-20 02:03:58', '2026-09-20 02:03:58'),
(4, 'hari_kerja', '1,2,3,4,5', 'Hari kerja (1=Senin ... 7=Minggu)', '2026-09-20 02:03:58', '2026-09-20 05:40:10'),
(5, 'deadline_harian_jam', '09:00', 'Batas kirim report harian (H+1)', '2026-09-20 02:03:58', '2026-09-20 02:03:58'),
(6, 'deadline_mingguan_hari', '6', 'Batas kirim report mingguan (6=Sabtu)', '2026-09-20 02:03:58', '2026-09-20 02:03:58'),
(10, 'lokasi_aktif', '1', 'Validasi lokasi absen WFO (1 = aktif, 0 = nonaktif)', '2026-09-21 05:40:31', '2026-09-21 05:44:31'),
(11, 'lokasi_lat', '-6.9772591', 'Latitude titik kantor', '2026-09-21 05:40:31', '2026-09-21 05:44:31'),
(12, 'lokasi_lng', '107.6324451', 'Longitude titik kantor', '2026-09-21 05:40:31', '2026-09-21 05:44:31'),
(13, 'lokasi_radius', '212', 'Radius absen WFO (meter)', '2026-09-21 05:40:31', '2026-09-21 05:44:31'),
(14, 'lokasi_nama', 'Kantor', 'Nama lokasi absen', '2026-09-21 05:40:31', '2026-09-21 05:40:31'),
(15, 'foto_mode', 'masuk_pulang', 'Foto absen: nonaktif, masuk, atau masuk_pulang', '2026-09-21 05:40:31', '2026-09-21 05:44:31'),
(16, 'absen_masuk_paling_awal', '06:00', 'Absen masuk paling awal (jam:menit)', '2026-09-21 05:40:31', '2026-09-21 05:40:31'),
(17, 'absen_durasi_minimal_menit', '0', 'Durasi kerja minimal sebelum absen pulang (menit)', '2026-09-21 05:40:31', '2026-10-15 08:11:58'),
(18, 'potongan_alpha', '5', 'Potongan nilai kinerja per 1 hari alpha (poin)', '2026-11-14 17:16:49', '2026-11-14 17:16:49'),
(19, 'potongan_sp1', '10', 'Potongan nilai kinerja bila mendapat SP1 pada bulan itu (poin)', '2026-11-14 17:16:49', '2026-11-14 17:16:49'),
(20, 'potongan_sp2', '20', 'Potongan nilai kinerja bila mendapat SP2 pada bulan itu (poin)', '2026-11-14 17:16:49', '2026-11-14 17:16:49'),
(21, 'potongan_sp3', '30', 'Potongan nilai kinerja bila mendapat SP3 pada bulan itu (poin)', '2026-11-14 17:16:49', '2026-11-14 17:16:49');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('karyawan','hr','owner') NOT NULL DEFAULT 'karyawan',
  `employment_type` enum('tetap','magang') DEFAULT NULL,
  `nomor_induk` varchar(30) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `gaji_pokok` decimal(12,2) NOT NULL DEFAULT 0.00,
  `tanggal_masuk` date DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `akun_mulai` date DEFAULT NULL,
  `akun_berakhir` date DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `employment_type`, `nomor_induk`, `phone`, `gaji_pokok`, `tanggal_masuk`, `is_active`, `akun_mulai`, `akun_berakhir`, `remember_token`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Rina Kusuma', 'hr@eval.test', '$2y$12$ZZl3PQzISVW.hjgIIg7L1O8PWojl9G.9i5XiGm9D1jIDcKaCHXAZu', 'hr', 'tetap', 'EMP001', NULL, 5000000.00, '2026-06-20', 1, NULL, NULL, NULL, '2026-09-20 02:29:46', '2026-09-20 02:29:46', NULL),
(2, 'Bambang Wijaya', 'owner@eval.test', '$2y$12$l7eXS.bP8DqGcwL9EhdV0eMT0OU7rV1qCoq70SHrc6mtD2EX/KDSG', 'owner', NULL, 'EMP002', NULL, 0.00, '2026-06-20', 1, NULL, NULL, NULL, '2026-09-20 02:29:46', '2026-09-20 02:29:46', NULL),
(3, 'Dimas Prakoso', 'head.it@eval.test', '$2y$12$k.sGQpd/3hRhcC3z6bpB9.xR20nMkMzH4Ch0E.EzD6/NKa3kqqOgS', 'karyawan', 'tetap', 'EMP003', NULL, 6000000.00, '2026-06-20', 1, NULL, NULL, NULL, '2026-09-20 02:29:46', '2026-09-20 02:29:46', NULL),
(4, 'Nadia Putri', 'head.kreatif@eval.test', '$2y$12$r5erpowO4mvFd1d098pjXu9sL5AipvYiFMa9AH1AiNUl2wVAOa2Gy', 'karyawan', 'tetap', 'EMP004', NULL, 6000000.00, '2026-06-20', 1, NULL, NULL, NULL, '2026-09-20 02:29:47', '2026-09-20 02:29:47', NULL),
(5, 'Budi Santoso', 'budi@eval.test', '$2y$12$rOy8BxET1RoF3dBMnUMAjepjpvPZTHnWPSTqEexDJug6koaNCU2U2', 'karyawan', 'tetap', 'EMP005', NULL, 4500000.00, '2026-06-20', 1, NULL, NULL, NULL, '2026-09-20 02:29:47', '2026-09-20 02:29:47', NULL),
(6, 'Sari Lestari', 'sari@eval.test', '$2y$12$w2teFtTp9MAM/n.isbafj.TyCBn5Hx5hVpCQqBmxX9Lel9X.0lx1S', 'karyawan', 'magang', 'MGN001', NULL, 1500000.00, '2026-06-20', 1, NULL, NULL, NULL, '2026-09-20 02:29:47', '2026-09-20 02:29:47', NULL),
(7, 'Alief Muzakhi Bahran', 'alief@gmail.com', '$2y$12$jMx.G9nq3Nme02YGDgqDd.chjFw6AgFONbhFX0kpHugn9sTGlW4cm', 'karyawan', 'tetap', '0895408246677', '0895408246677', 1000000.00, '2026-09-20', 1, NULL, NULL, NULL, '2026-09-20 05:21:47', '2026-09-20 05:21:47', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `warning_letters`
--

CREATE TABLE `warning_letters` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `tingkat` tinyint(3) UNSIGNED NOT NULL,
  `nomor_surat` varchar(50) DEFAULT NULL,
  `tanggal_terbit` date NOT NULL,
  `alasan` text NOT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `attendances`
--
ALTER TABLE `attendances`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_attendance_user_tanggal` (`user_id`,`tanggal`),
  ADD KEY `idx_attendance_tanggal_mode` (`tanggal`,`work_mode`),
  ADD KEY `idx_attendance_verifikasi` (`verifikasi_status`),
  ADD KEY `fk_att_verifier` (`verified_by`);

--
-- Indeks untuk tabel `divisions`
--
ALTER TABLE `divisions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_divisions_nama` (`nama`);

--
-- Indeks untuk tabel `division_histories`
--
ALTER TABLE `division_histories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_divhist_division_tanggal` (`division_id`,`berlaku_sampai`);

--
-- Indeks untuk tabel `division_user`
--
ALTER TABLE `division_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_division_user` (`division_id`,`user_id`),
  ADD KEY `idx_division_user_user` (`user_id`);

--
-- Indeks untuk tabel `follow_up_decisions`
--
ALTER TABLE `follow_up_decisions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_followup_user_tanggal` (`user_id`,`tanggal`),
  ADD KEY `idx_followup_tanggal` (`tanggal`),
  ADD KEY `fk_followup_decider` (`decided_by`);

--
-- Indeks untuk tabel `holidays`
--
ALTER TABLE `holidays`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_holidays_tanggal` (`tanggal`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `monthly_summaries`
--
ALTER TABLE `monthly_summaries`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_summary_user_periode` (`user_id`,`tahun`,`bulan`),
  ADD KEY `idx_summary_periode_status` (`tahun`,`bulan`,`status`),
  ADD KEY `fk_sum_catatan` (`catatan_by`),
  ADD KEY `fk_sum_finalizer` (`finalized_by`);

--
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_pat_token` (`token`),
  ADD KEY `idx_pat_tokenable` (`tokenable_type`,`tokenable_id`),
  ADD KEY `idx_pat_expires` (`expires_at`);

--
-- Indeks untuk tabel `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_reports_periode` (`user_id`,`division_id`,`jenis`,`periode_mulai`),
  ADD KEY `idx_reports_status_periode` (`status`,`periode_mulai`),
  ADD KEY `idx_reports_division` (`division_id`),
  ADD KEY `fk_rep_reviewer` (`reviewed_by`);

--
-- Indeks untuk tabel `report_items`
--
ALTER TABLE `report_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_items_report` (`report_id`);

--
-- Indeks untuk tabel `salary_rules`
--
ALTER TABLE `salary_rules`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_salary_rules_mode` (`work_mode`);

--
-- Indeks untuk tabel `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indeks untuk tabel `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_settings_key` (`key`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_users_email` (`email`),
  ADD UNIQUE KEY `uq_users_nomor_induk` (`nomor_induk`),
  ADD KEY `idx_users_role` (`role`);

--
-- Indeks untuk tabel `warning_letters`
--
ALTER TABLE `warning_letters`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_sp_user_tanggal` (`user_id`,`tanggal_terbit`),
  ADD KEY `idx_sp_tanggal` (`tanggal_terbit`),
  ADD KEY `fk_sp_creator` (`created_by`),
  ADD KEY `fk_sp_updater` (`updated_by`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `attendances`
--
ALTER TABLE `attendances`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=108;

--
-- AUTO_INCREMENT untuk tabel `divisions`
--
ALTER TABLE `divisions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `division_histories`
--
ALTER TABLE `division_histories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `division_user`
--
ALTER TABLE `division_user`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `follow_up_decisions`
--
ALTER TABLE `follow_up_decisions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `holidays`
--
ALTER TABLE `holidays`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `monthly_summaries`
--
ALTER TABLE `monthly_summaries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `reports`
--
ALTER TABLE `reports`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=83;

--
-- AUTO_INCREMENT untuk tabel `report_items`
--
ALTER TABLE `report_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=200;

--
-- AUTO_INCREMENT untuk tabel `salary_rules`
--
ALTER TABLE `salary_rules`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `warning_letters`
--
ALTER TABLE `warning_letters`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `attendances`
--
ALTER TABLE `attendances`
  ADD CONSTRAINT `fk_att_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_att_verifier` FOREIGN KEY (`verified_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `division_histories`
--
ALTER TABLE `division_histories`
  ADD CONSTRAINT `fk_divhist_division` FOREIGN KEY (`division_id`) REFERENCES `divisions` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `division_user`
--
ALTER TABLE `division_user`
  ADD CONSTRAINT `fk_du_division` FOREIGN KEY (`division_id`) REFERENCES `divisions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_du_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `follow_up_decisions`
--
ALTER TABLE `follow_up_decisions`
  ADD CONSTRAINT `fk_followup_decider` FOREIGN KEY (`decided_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_followup_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `monthly_summaries`
--
ALTER TABLE `monthly_summaries`
  ADD CONSTRAINT `fk_sum_catatan` FOREIGN KEY (`catatan_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_sum_finalizer` FOREIGN KEY (`finalized_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_sum_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `reports`
--
ALTER TABLE `reports`
  ADD CONSTRAINT `fk_rep_division` FOREIGN KEY (`division_id`) REFERENCES `divisions` (`id`),
  ADD CONSTRAINT `fk_rep_reviewer` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_rep_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `report_items`
--
ALTER TABLE `report_items`
  ADD CONSTRAINT `fk_item_report` FOREIGN KEY (`report_id`) REFERENCES `reports` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `warning_letters`
--
ALTER TABLE `warning_letters`
  ADD CONSTRAINT `fk_sp_creator` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_sp_updater` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_sp_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
