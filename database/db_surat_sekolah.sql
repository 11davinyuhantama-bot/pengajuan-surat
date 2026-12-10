-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 10 Des 2026 pada 06.33
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_surat_sekolah`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `jenis_surat`
--

CREATE TABLE `jenis_surat` (
  `id` int(11) NOT NULL,
  `nama_surat` varchar(150) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `persyaratan` text DEFAULT NULL,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `jenis_surat`
--

INSERT INTO `jenis_surat` (`id`, `nama_surat`, `deskripsi`, `persyaratan`, `status`) VALUES
(1, 'Surat Keterangan Kelakuan Baik', 'Keterangan kelakuan baik siswa', 'Kartu pelajar', 'aktif'),
(2, 'Surat Izin Kegiatan', 'Surat izin mengikuti kegiatan', 'Surat undangan kegiatan', 'aktif'),
(3, 'Surat Pengantar Magang/PKL', 'Surat pengantar praktik kerja lapangan', 'Surat penerimaan dari perusahaan', 'aktif'),
(4, 'Surat Keterangan Aktif Siswa', 'Keterangan status siswa aktif', 'Kartu pelajar', 'aktif');

-- --------------------------------------------------------

--
-- Struktur dari tabel `nomor_surat`
--

CREATE TABLE `nomor_surat` (
  `id` int(11) NOT NULL,
  `tahun` year(4) NOT NULL,
  `nomor_urut` int(11) NOT NULL,
  `nomor_lengkap` varchar(100) NOT NULL,
  `pengajuan_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `nomor_surat`
--

INSERT INTO `nomor_surat` (`id`, `tahun`, `nomor_urut`, `nomor_lengkap`, `pengajuan_id`) VALUES
(1, '2026', 1, '421.3/001/SMK-PGRI2/XII/2026', 1),
(2, '2026', 2, '421.3/002/SMK-PGRI2/XII/2026', 4),
(3, '2026', 3, '421.3/003/SMK-PGRI2/XII/2026', 5);

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengajuan_surat`
--

CREATE TABLE `pengajuan_surat` (
  `id` int(11) NOT NULL,
  `kode_registrasi` varchar(30) NOT NULL,
  `user_id` int(11) NOT NULL,
  `jenis_surat_id` int(11) NOT NULL,
  `keperluan` text NOT NULL,
  `lampiran` varchar(255) DEFAULT NULL,
  `status` varchar(40) NOT NULL DEFAULT 'Menunggu Verifikasi TU',
  `catatan_tu` text DEFAULT NULL,
  `catatan_pejabat` text DEFAULT NULL,
  `tanggal_pengajuan` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pengajuan_surat`
--

INSERT INTO `pengajuan_surat` (`id`, `kode_registrasi`, `user_id`, `jenis_surat_id`, `keperluan`, `lampiran`, `status`, `catatan_tu`, `catatan_pejabat`, `tanggal_pengajuan`, `updated_at`) VALUES
(1, 'REG-2026-0001', 1, 2, 'ada kerja bakti', 'f15233fc28c1c72945e58ec07f99db70925d5ae6.jpg', 'Disetujui', NULL, 'siap', '2026-12-10 08:12:00', '2026-12-10 08:13:48'),
(2, 'REG-2026-0002', 6, 4, 'taruna', NULL, 'Ditolak TU', 'boong', NULL, '2026-12-10 08:34:10', '2026-12-10 08:34:27'),
(3, 'REG-2026-0003', 6, 1, 'mencuri', NULL, 'Perlu Perbaikan', 'ss', NULL, '2026-12-10 08:34:51', '2026-12-10 08:34:58'),
(4, 'REG-2026-0004', 1, 3, 'mancing', NULL, 'Disetujui', NULL, 'oke baik', '2026-12-10 08:35:22', '2026-12-10 08:36:48'),
(5, 'REG-2026-0005', 1, 2, 'sakit poll', NULL, 'Disetujui', NULL, 'oke', '2026-12-10 11:35:24', '2026-12-10 11:38:50');

-- --------------------------------------------------------

--
-- Struktur dari tabel `riwayat_pengajuan`
--

CREATE TABLE `riwayat_pengajuan` (
  `id` int(11) NOT NULL,
  `pengajuan_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `status_sebelumnya` varchar(40) NOT NULL,
  `status_baru` varchar(40) NOT NULL,
  `catatan` text DEFAULT NULL,
  `waktu` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `riwayat_pengajuan`
--

INSERT INTO `riwayat_pengajuan` (`id`, `pengajuan_id`, `user_id`, `status_sebelumnya`, `status_baru`, `catatan`, `waktu`) VALUES
(1, 1, 1, '', 'Menunggu Verifikasi TU', 'Pengajuan dibuat', '2026-12-10 08:12:00'),
(2, 1, 2, 'Menunggu Verifikasi TU', 'Menunggu Persetujuan', '', '2026-12-10 08:13:12'),
(3, 1, 3, 'Menunggu Persetujuan', 'Disetujui', 'siap', '2026-12-10 08:13:48'),
(4, 2, 2, '', 'Menunggu Verifikasi TU', 'Pengajuan dibuat oleh TU atas nama siswa.', '2026-12-10 08:34:10'),
(5, 2, 2, 'Menunggu Verifikasi TU', 'Ditolak TU', 'boong', '2026-12-10 08:34:27'),
(6, 3, 2, '', 'Menunggu Verifikasi TU', 'Pengajuan dibuat oleh TU atas nama siswa.', '2026-12-10 08:34:51'),
(7, 3, 2, 'Menunggu Verifikasi TU', 'Perlu Perbaikan', 'ss', '2026-12-10 08:34:58'),
(8, 4, 2, '', 'Menunggu Verifikasi TU', 'Pengajuan dibuat oleh TU atas nama siswa.', '2026-12-10 08:35:22'),
(9, 4, 2, 'Menunggu Verifikasi TU', 'Menunggu Persetujuan', '', '2026-12-10 08:35:27'),
(10, 4, 3, 'Menunggu Persetujuan', 'Disetujui', 'oke baik', '2026-12-10 08:36:48'),
(11, 5, 1, '', 'Menunggu Verifikasi TU', 'Pengajuan dibuat', '2026-12-10 11:35:24'),
(12, 5, 2, 'Menunggu Verifikasi TU', 'Menunggu Persetujuan', '', '2026-12-10 11:37:58'),
(13, 5, 3, 'Menunggu Persetujuan', 'Disetujui', 'oke', '2026-12-10 11:38:50');

-- --------------------------------------------------------

--
-- Struktur dari tabel `siswa`
--

CREATE TABLE `siswa` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `nis` varchar(30) NOT NULL,
  `kelas` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `siswa`
--

INSERT INTO `siswa` (`id`, `user_id`, `nis`, `kelas`) VALUES
(1, 1, '2026001', 'XII RPL 1'),
(2, 5, '2026002', 'XII RPL 1'),
(3, 6, '2026003', 'XII RPL 2'),
(5, 8, '202231', 'XII RPL 1');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('siswa','tu','pejabat','admin') NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `rfid_code` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `nama`, `username`, `password`, `role`, `created_at`, `rfid_code`) VALUES
(1, 'Siti Aminah', 'siswa', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'siswa', '2026-12-10 08:10:19', NULL),
(2, 'Budi Santoso', 'tu', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'tu', '2026-12-10 08:10:19', NULL),
(3, 'Drs. Ahmad', 'pejabat', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'pejabat', '2026-12-10 08:10:19', NULL),
(4, 'Administrator', 'admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin', '2026-12-10 08:10:19', '0009404261'),
(5, 'Rizky Pratama', 'siswa2', '$2y$10$ZQHB8QsxXGhtn8PTBE46jegYdFvjihGUSY06TjO/XfCD7Sal41Yo6', 'siswa', '2026-12-10 08:10:19', NULL),
(6, 'Dewi Lestari', 'siswa3', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'siswa', '2026-12-10 08:10:19', NULL),
(8, 'danu', 'danu', '$2y$10$bZ/wWBZftim3YzxUz1CcwuWoSiZW6UmHpWcMRL8TvY1lQ1X7Go3FK', 'siswa', '2026-12-10 10:01:03', NULL);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `jenis_surat`
--
ALTER TABLE `jenis_surat`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `nomor_surat`
--
ALTER TABLE `nomor_surat`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nomor_lengkap` (`nomor_lengkap`),
  ADD UNIQUE KEY `pengajuan_id` (`pengajuan_id`),
  ADD UNIQUE KEY `uq_nomor_tahun_urut` (`tahun`,`nomor_urut`);

--
-- Indeks untuk tabel `pengajuan_surat`
--
ALTER TABLE `pengajuan_surat`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_registrasi` (`kode_registrasi`),
  ADD KEY `status` (`status`),
  ADD KEY `tanggal_pengajuan` (`tanggal_pengajuan`),
  ADD KEY `fk_pengajuan_user` (`user_id`),
  ADD KEY `fk_pengajuan_jenis` (`jenis_surat_id`);

--
-- Indeks untuk tabel `riwayat_pengajuan`
--
ALTER TABLE `riwayat_pengajuan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pengajuan_id` (`pengajuan_id`,`waktu`),
  ADD KEY `fk_riwayat_user` (`user_id`);

--
-- Indeks untuk tabel `siswa`
--
ALTER TABLE `siswa`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`),
  ADD UNIQUE KEY `nis` (`nis`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `rfid_code` (`rfid_code`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `jenis_surat`
--
ALTER TABLE `jenis_surat`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `nomor_surat`
--
ALTER TABLE `nomor_surat`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `pengajuan_surat`
--
ALTER TABLE `pengajuan_surat`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `riwayat_pengajuan`
--
ALTER TABLE `riwayat_pengajuan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT untuk tabel `siswa`
--
ALTER TABLE `siswa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `nomor_surat`
--
ALTER TABLE `nomor_surat`
  ADD CONSTRAINT `fk_nomor_pengajuan` FOREIGN KEY (`pengajuan_id`) REFERENCES `pengajuan_surat` (`id`);

--
-- Ketidakleluasaan untuk tabel `pengajuan_surat`
--
ALTER TABLE `pengajuan_surat`
  ADD CONSTRAINT `fk_pengajuan_jenis` FOREIGN KEY (`jenis_surat_id`) REFERENCES `jenis_surat` (`id`),
  ADD CONSTRAINT `fk_pengajuan_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Ketidakleluasaan untuk tabel `riwayat_pengajuan`
--
ALTER TABLE `riwayat_pengajuan`
  ADD CONSTRAINT `fk_riwayat_pengajuan` FOREIGN KEY (`pengajuan_id`) REFERENCES `pengajuan_surat` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_riwayat_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Ketidakleluasaan untuk tabel `siswa`
--
ALTER TABLE `siswa`
  ADD CONSTRAINT `fk_siswa_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
