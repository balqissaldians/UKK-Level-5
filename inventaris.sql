-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 24, 2025 at 06:02 AM
-- Server version: 10.4.21-MariaDB
-- PHP Version: 8.0.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `inventaris`
--

-- --------------------------------------------------------

--
-- Table structure for table `barang`
--

CREATE TABLE `barang` (
  `id` int(11) NOT NULL,
  `nama` varchar(150) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `jumlah` int(11) NOT NULL DEFAULT 0,
  `tersedia` int(11) NOT NULL DEFAULT 0,
  `lokasi` varchar(100) DEFAULT NULL,
  `kode` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `barang`
--

INSERT INTO `barang` (`id`, `nama`, `deskripsi`, `jumlah`, `tersedia`, `lokasi`, `kode`, `created_at`) VALUES
(5, 'Salon', 'Salon untuk acara', 10, 10, 'Aula', '12', '2025-11-23 20:21:44'),
(6, 'Terpal', 'Terpal untuk 4R', 20, 20, 'Gudang Sekolah', 'Biru', '2025-11-23 20:22:47'),
(7, 'Kabel HDMI', 'Kabel panjang', 25, 25, 'Laboratorium', '91', '2025-11-23 20:38:22'),
(8, 'Televisi', 'TV LG', 30, 29, 'Ruang Guru', '23', '2025-11-23 20:39:51'),
(9, 'Meja', 'Meja untuk ruang kelas', 327, 324, 'Ruang Kelas', '1212', '2025-11-24 04:50:31');

-- --------------------------------------------------------

--
-- Table structure for table `transaksi`
--

CREATE TABLE `transaksi` (
  `id` int(11) NOT NULL,
  `barang_id` int(11) NOT NULL,
  `peminjam` varchar(100) NOT NULL,
  `jenis` enum('pinjam','kembali') NOT NULL,
  `jumlah` int(11) NOT NULL,
  `tanggal` datetime DEFAULT current_timestamp(),
  `catatan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `transaksi`
--

INSERT INTO `transaksi` (`id`, `barang_id`, `peminjam`, `jenis`, `jumlah`, `tanggal`, `catatan`) VALUES
(7, 6, 'XII RPL 1', 'pinjam', 2, '2025-11-24 03:23:03', 'Pinjam untuk acara 4R'),
(8, 6, 'XII RPL 1', 'kembali', 2, '2025-11-24 03:23:13', 'Sudah selesai memakai'),
(9, 5, 'Balqis', 'pinjam', 1, '2025-11-24 03:24:32', 'Pinjam untuk sosialisasi'),
(10, 5, 'Balqis', 'kembali', 1, '2025-11-24 03:24:46', 'Mengembalikan salon'),
(11, 7, 'XII RPL 1', 'pinjam', 1, '2025-11-24 03:39:03', 'Untuk menyambungkan laptop ke televisi'),
(12, 8, 'balqis 12 rpl 1', 'pinjam', 2, '2025-11-24 03:40:31', 'Untuk senam di lapangan'),
(13, 7, 'XII RPL 1', 'kembali', 1, '2025-11-24 04:01:30', 'Sudah selesai'),
(14, 9, 'Balqis', 'pinjam', 3, '2025-11-24 11:51:08', 'Pinjam untuk 4R'),
(15, 8, 'Balqis', 'kembali', 1, '2025-11-24 11:51:23', 'Sudah selesai memakai');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `fullname` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `fullname`, `created_at`) VALUES
(4, 'admin', '$2y$10$ISViYVaZNJ2x0.aRV4yL6eCjgtSvWuf6.AJs0iNmXz0cMmAlo7nNm', 'Administrator', '2025-11-10 06:49:46'),
(6, 'qis', '$2y$10$gbBmNI0OOul2ZItyPaYh.efzrWg1apG9DMAmXUg3HWWDn.rZeQmtG', 'balqis', '2025-11-23 20:49:39'),
(7, 'balqis', '$2y$10$gbBmNI0OOul2ZItyPaYh.efzrWg1apG9DMAmXUg3HWWDn.rZeQmtG', 'balqis', '2025-11-23 20:49:14');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `barang`
--
ALTER TABLE `barang`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode` (`kode`);

--
-- Indexes for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `barang_id` (`barang_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `barang`
--
ALTER TABLE `barang`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD CONSTRAINT `transaksi_ibfk_1` FOREIGN KEY (`barang_id`) REFERENCES `barang` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
