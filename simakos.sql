-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 04, 2025 at 05:54 AM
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
-- Database: `simakos`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id_admin` int(10) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id_admin`, `username`, `password`) VALUES
(0, 'admin', '123'),
(1, 'alfin', '123');

-- --------------------------------------------------------

--
-- Table structure for table `daftar`
--

CREATE TABLE `daftar` (
  `Nama Lengkap` varchar(30) NOT NULL,
  `Email` varchar(30) NOT NULL,
  `No Hp` int(15) NOT NULL,
  `Tanggal Lahir` int(14) NOT NULL,
  `Username` varchar(10) NOT NULL,
  `Password` int(5) NOT NULL,
  `Jenis Kelamin` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kamar`
--

CREATE TABLE `kamar` (
  `id_kamar` int(10) NOT NULL,
  `nomor_kamar` varchar(50) NOT NULL,
  `id_users` int(11) DEFAULT NULL,
  `harga` decimal(12,2) NOT NULL,
  `fasilitas` text DEFAULT NULL,
  `foto` varchar(200) DEFAULT NULL,
  `status` enum('Kosong','Terisi') NOT NULL DEFAULT 'Kosong'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `kamar`
--

INSERT INTO `kamar` (`id_kamar`, `nomor_kamar`, `id_users`, `harga`, `fasilitas`, `foto`, `status`) VALUES
(1, 'kamar 1', 3, 900000.00, 'ac, tv, kamar mandi, kasur, wifi', NULL, 'Kosong'),
(2, 'Kamar 2', 1, 900000.00, 'AC, TV, Kamar Mandi, Kipas, Kasur, Tempat Sampah Dll', NULL, 'Kosong');

-- --------------------------------------------------------

--
-- Table structure for table `komentar_baru`
--

CREATE TABLE `komentar_baru` (
  `id_komentar` int(11) NOT NULL,
  `id_users` int(10) DEFAULT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `isi_komentar` varchar(500) NOT NULL,
  `tanggal` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `komentar_baru`
--

INSERT INTO `komentar_baru` (`id_komentar`, `id_users`, `nama_lengkap`, `isi_komentar`, `tanggal`) VALUES
(11, 1, 'Ghifari', 'Kotor Jorok', '2025-12-04');

-- --------------------------------------------------------

--
-- Table structure for table `pembayaran`
--

CREATE TABLE `pembayaran` (
  `id_pembayaran` int(10) NOT NULL,
  `id_penyewa` int(10) NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `nomor_kamar` varchar(10) NOT NULL,
  `harga_sewa` int(10) NOT NULL,
  `metode_pembayaran` varchar(50) NOT NULL,
  `jumlah_dibayarkan` int(10) NOT NULL,
  `tanggal` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pembayaran`
--

INSERT INTO `pembayaran` (`id_pembayaran`, `id_penyewa`, `nama_lengkap`, `nomor_kamar`, `harga_sewa`, `metode_pembayaran`, `jumlah_dibayarkan`, `tanggal`) VALUES
(1, 1, 'Zamy', '1', 900000, 'Cash', 900000, '2025-01-02'),
(2, 2, 'User', '1', 900000, 'QRIS', 900000, '2025-01-03'),
(3, 3, 'Ghifari', '1', 900000, 'Transfer', 900000, '2021-12-21');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_users` int(10) NOT NULL,
  `nama_lengkap` varchar(50) NOT NULL,
  `email` varchar(50) DEFAULT NULL,
  `no_Hp` varchar(15) NOT NULL,
  `tgl_lahir` date DEFAULT NULL,
  `jenis_kelamin` enum('laki-laki','perempuan') DEFAULT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id_users`, `nama_lengkap`, `email`, `no_Hp`, `tgl_lahir`, `jenis_kelamin`, `username`, `password`) VALUES
(1, 'Muhammad Zamy Alfiansyah', 'm.zamy1933@gmail.com', '0895602856080', '2025-11-07', 'laki-laki', 'zamy', '123'),
(2, 'useerrss', 'user@gmail.com', '08945466845', '2025-11-07', 'laki-laki', 'user', '123'),
(3, 'Ghifari', 'Ghifari@gmail.com', '090129', '2025-12-10', 'laki-laki', 'ghifari', '123');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id_admin`);

--
-- Indexes for table `daftar`
--
ALTER TABLE `daftar`
  ADD PRIMARY KEY (`Username`);

--
-- Indexes for table `kamar`
--
ALTER TABLE `kamar`
  ADD PRIMARY KEY (`id_kamar`);

--
-- Indexes for table `komentar_baru`
--
ALTER TABLE `komentar_baru`
  ADD PRIMARY KEY (`id_komentar`);

--
-- Indexes for table `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD PRIMARY KEY (`id_pembayaran`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_users`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `kamar`
--
ALTER TABLE `kamar`
  MODIFY `id_kamar` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `komentar_baru`
--
ALTER TABLE `komentar_baru`
  MODIFY `id_komentar` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `pembayaran`
--
ALTER TABLE `pembayaran`
  MODIFY `id_pembayaran` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=133;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
