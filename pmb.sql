-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 20, 2026 at 10:50 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `pmb`
--

-- --------------------------------------------------------

--
-- Table structure for table `daftar_ulang`
--

CREATE TABLE `daftar_ulang` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `nim` varchar(20) DEFAULT NULL,
  `tempat_lahir` varchar(100) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `jenis_kelamin` enum('Laki-laki','Perempuan') DEFAULT NULL,
  `agama` varchar(20) DEFAULT NULL,
  `nik` varchar(20) DEFAULT NULL,
  `nama_ayah` varchar(100) DEFAULT NULL,
  `nama_ibu` varchar(100) DEFAULT NULL,
  `pekerjaan_ayah` varchar(100) DEFAULT NULL,
  `pekerjaan_ibu` varchar(100) DEFAULT NULL,
  `penghasilan_ortu` varchar(50) DEFAULT NULL,
  `no_telepon` varchar(15) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `ijazah` varchar(255) DEFAULT NULL,
  `ktp` varchar(255) DEFAULT NULL,
  `status` enum('pending','diterima','ditolak') DEFAULT 'pending',
  `tanggal_daftar` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hasil_test`
--

CREATE TABLE `hasil_test` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `nilai` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jawaban_user`
--

CREATE TABLE `jawaban_user` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `soal_id` int(11) DEFAULT NULL,
  `jawaban` varchar(10) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jawaban_user`
--

INSERT INTO `jawaban_user` (`id`, `user_id`, `soal_id`, `jawaban`, `created_at`) VALUES
(1, 2, 1, 'A', '2026-04-20 08:44:14'),
(2, 2, 2, 'A', '2026-04-20 08:44:14'),
(3, 2, 3, 'C', '2026-04-20 08:44:14'),
(4, 2, 4, 'D', '2026-04-20 08:44:14'),
(5, 2, 5, 'B', '2026-04-20 08:44:14');

-- --------------------------------------------------------

--
-- Table structure for table `jurusan`
--

CREATE TABLE `jurusan` (
  `id` int(11) NOT NULL,
  `kode_jurusan` varchar(10) NOT NULL,
  `nama_jurusan` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jurusan`
--

INSERT INTO `jurusan` (`id`, `kode_jurusan`, `nama_jurusan`, `created_at`) VALUES
(1, 'SI', 'Sistem Informasi', '2026-04-20 00:00:00'),
(2, 'TI', 'Teknik Informatika', '2026-04-20 00:00:00'),
(3, 'RPL', 'Rekayasa Perangkat Lunak', '2026-04-20 00:00:00'),
(4, 'CS', 'Cyber Security', '2026-04-20 00:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `pengumuman`
--

CREATE TABLE `pengumuman` (
  `id` int(11) NOT NULL,
  `judul` varchar(200) NOT NULL,
  `isi` text NOT NULL,
  `kategori` enum('umum','penting','pengumuman') DEFAULT 'umum',
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `soal`
--

CREATE TABLE `soal` (
  `id` int(11) NOT NULL,
  `pertanyaan` text NOT NULL,
  `jawaban_a` text NOT NULL,
  `jawaban_b` text NOT NULL,
  `jawaban_c` text NOT NULL,
  `jawaban_d` text NOT NULL,
  `kunci_jawaban` enum('A','B','C','D') NOT NULL,
  `jurusan` varchar(50) NOT NULL DEFAULT 'Umum',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `soal`
--

INSERT INTO `soal` (`id`, `pertanyaan`, `jawaban_a`, `jawaban_b`, `jawaban_c`, `jawaban_d`, `kunci_jawaban`, `jurusan`, `created_at`, `updated_at`) VALUES
(1, 'Apa singkatan dari SQL?', 'Structured Query Language', 'Simple Query Language', 'Standard Query Language', 'System Query Language', 'A', 'Sistem Informasi', '2026-04-20 00:00:00', '2026-04-20 00:00:00'),
(2, 'Apa fungsi utama dari sistem informasi?', 'Mengolah data menjadi informasi', 'Menyimpan file', 'Membuat program', 'Desain grafis', 'A', 'Sistem Informasi', '2026-04-20 00:00:00', '2026-04-20 00:00:00'),
(3, 'Apa itu database?', 'Kumpulan data terstruktur', 'Kumpulan file', 'Sistem operasi', 'Aplikasi office', 'A', 'Sistem Informasi', '2026-04-20 00:00:00', '2026-04-20 00:00:00'),
(4, 'Apa kepanjangan dari ERD?', 'Entity Relationship Diagram', 'Entity Relation Data', 'Entity Record Diagram', 'Entity Relationship Database', 'A', 'Sistem Informasi', '2026-04-20 00:00:00', '2026-04-20 00:00:00'),
(5, 'Apa itu Data Mining?', 'Proses mencari pola dalam data', 'Menyimpan data', 'Menghapus data', 'Mengirim data', 'A', 'Sistem Informasi', '2026-04-20 00:00:00', '2026-04-20 00:00:00'),
(6, 'Bahasa pemrograman apa yang paling umum digunakan untuk membuat website dinamis?', 'Python', 'Java', 'PHP', 'C++', 'C', 'Teknik Informatika', '2026-04-20 00:00:00', '2026-04-20 00:00:00'),
(7, 'Apa kepanjangan dari HTML?', 'Hyper Text Markup Language', 'High Text Machine Language', 'Hyper Transfer Markup Language', 'Home Tool Markup Language', 'A', 'Teknik Informatika', '2026-04-20 00:00:00', '2026-04-20 00:00:00'),
(8, 'Apa fungsi dari CSS?', 'Mempercantik tampilan website', 'Membuat database', 'Membuat server', 'Mengelola data', 'A', 'Teknik Informatika', '2026-04-20 00:00:00', '2026-04-20 00:00:00'),
(9, 'Apa itu JavaScript?', 'Bahasa pemrograman web', 'Framework PHP', 'Database', 'Sistem operasi', 'A', 'Teknik Informatika', '2026-04-20 00:00:00', '2026-04-20 00:00:00'),
(10, 'Apa singkatan dari API?', 'Application Programming Interface', 'Application Program Interface', 'Applied Programming Interface', 'Application Protocol Interface', 'A', 'Teknik Informatika', '2026-04-20 00:00:00', '2026-04-20 00:00:00'),
(11, 'Apa yang dimaksud dengan Agile Development?', 'Metode pengembangan software iteratif', 'Metode pengembangan hardware', 'Metode pengujian sistem', 'Metode dokumentasi', 'A', 'Rekayasa Perangkat Lunak', '2026-04-20 00:00:00', '2026-04-20 00:00:00'),
(12, 'Apa fungsi dari Git?', 'Version control system', 'Database management', 'Web server', 'Programming language', 'A', 'Rekayasa Perangkat Lunak', '2026-04-20 00:00:00', '2026-04-20 00:00:00'),
(13, 'Apa itu SDLC?', 'Software Development Life Cycle', 'System Design Life Cycle', 'Software Data Life Cycle', 'System Development Life Cycle', 'A', 'Rekayasa Perangkat Lunak', '2026-04-20 00:00:00', '2026-04-20 00:00:00'),
(14, 'Apa yang dimaksud dengan UML?', 'Unified Modeling Language', 'Unified Markup Language', 'Universal Modeling Language', 'Unified Model Language', 'A', 'Rekayasa Perangkat Lunak', '2026-04-20 00:00:00', '2026-04-20 00:00:00'),
(15, 'Apa itu Debugging?', 'Proses mencari dan memperbaiki error', 'Membuat program', 'Menjalankan program', 'Menguji program', 'A', 'Rekayasa Perangkat Lunak', '2026-04-20 00:00:00', '2026-04-20 00:00:00'),
(16, 'Apa yang dimaksud dengan Phishing?', 'Pencurian data melalui email palsu', 'Virus komputer', 'Perangkat keras', 'Sistem enkripsi', 'A', 'Cyber Security', '2026-04-20 00:00:00', '2026-04-20 00:00:00'),
(17, 'Apa singkatan dari DDoS?', 'Distributed Denial of Service', 'Direct Denial of Security', 'Data Distribution Service', 'Digital Defense System', 'A', 'Cyber Security', '2026-04-20 00:00:00', '2026-04-20 00:00:00'),
(18, 'Apa itu Enkripsi?', 'Proses mengubah data menjadi kode rahasia', 'Proses menghapus data', 'Proses mengirim data', 'Proses menyimpan data', 'A', 'Cyber Security', '2026-04-20 00:00:00', '2026-04-20 00:00:00'),
(19, 'Apa yang dimaksud dengan Firewall?', 'Sistem keamanan jaringan', 'Virus komputer', 'Perangkat keras', 'Aplikasi office', 'A', 'Cyber Security', '2026-04-20 00:00:00', '2026-04-20 00:00:00'),
(20, 'Apa itu Malware?', 'Perangkat lunak berbahaya', 'Sistem operasi', 'Database', 'Browser', 'A', 'Cyber Security', '2026-04-20 00:00:00', '2026-04-20 00:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `telepon` varchar(15) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `jurusan` varchar(50) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` enum('admin','user') DEFAULT 'user',
  `status_test` varchar(20) DEFAULT 'belum',
  `nilai_test` int(11) DEFAULT NULL,
  `no_test` varchar(20) DEFAULT NULL,
  `nim` varchar(20) DEFAULT NULL,
  `fakultas` varchar(100) DEFAULT NULL,
  `program_studi` varchar(100) DEFAULT NULL,
  `tempat_lahir` varchar(100) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `jenis_kelamin` enum('L','P') DEFAULT NULL,
  `agama` varchar(20) DEFAULT NULL,
  `pekerjaan_ortu` varchar(100) DEFAULT NULL,
  `no_wa` varchar(15) DEFAULT NULL,
  `nama_ortu` varchar(100) DEFAULT NULL,
  `foto_profil` varchar(255) DEFAULT NULL,
  `reset_token` varchar(255) DEFAULT NULL,
  `reset_expired` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp(),
  `tanggal_daftar_ulang` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `nama`, `email`, `telepon`, `alamat`, `jurusan`, `password`, `role`, `status_test`, `nilai_test`, `no_test`, `nim`, `fakultas`, `program_studi`, `tempat_lahir`, `tanggal_lahir`, `jenis_kelamin`, `agama`, `pekerjaan_ortu`, `no_wa`, `nama_ortu`, `foto_profil`, `reset_token`, `reset_expired`, `created_at`, `updated_at`, `tanggal_daftar_ulang`) VALUES
(1, 'Administrator', 'admin@technity.ac.id', NULL, NULL, NULL, '$2a$12$Km47lH1OW3CfO2E3Nn9HOeDkfFw4.P3pii5id3FoycTVXDDOXiAau', 'admin', 'belum', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-04-20 08:23:01', NULL, NULL),
(2, 'kirana', 'kirana@gmail.com', '0895402693393', 'jl.pancawarga 22', 'Sistem Informasi', '$2y$10$vP6Ac4gBmVSQ3HegkezcQu0oxxsFpxTTE7enSu14lz2iqbgl4XRY.', 'user', 'tidak', 40, 'TEST-202604-0001', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-04-20 08:26:58', '2026-04-20 08:44:14', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `daftar_ulang`
--
ALTER TABLE `daftar_ulang`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nim` (`nim`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `hasil_test`
--
ALTER TABLE `hasil_test`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jawaban_user`
--
ALTER TABLE `jawaban_user`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `soal_id` (`soal_id`);

--
-- Indexes for table `jurusan`
--
ALTER TABLE `jurusan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_jurusan` (`kode_jurusan`);

--
-- Indexes for table `pengumuman`
--
ALTER TABLE `pengumuman`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `soal`
--
ALTER TABLE `soal`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_email` (`email`),
  ADD UNIQUE KEY `unique_telepon` (`telepon`),
  ADD UNIQUE KEY `unique_no_test` (`no_test`),
  ADD UNIQUE KEY `unique_nim` (`nim`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `daftar_ulang`
--
ALTER TABLE `daftar_ulang`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hasil_test`
--
ALTER TABLE `hasil_test`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jawaban_user`
--
ALTER TABLE `jawaban_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `jurusan`
--
ALTER TABLE `jurusan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `pengumuman`
--
ALTER TABLE `pengumuman`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `soal`
--
ALTER TABLE `soal`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `daftar_ulang`
--
ALTER TABLE `daftar_ulang`
  ADD CONSTRAINT `daftar_ulang_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `jawaban_user`
--
ALTER TABLE `jawaban_user`
  ADD CONSTRAINT `jawaban_user_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `jawaban_user_ibfk_2` FOREIGN KEY (`soal_id`) REFERENCES `soal` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `pengumuman`
--
ALTER TABLE `pengumuman`
  ADD CONSTRAINT `pengumuman_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
