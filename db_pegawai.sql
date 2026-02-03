-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Feb 03, 2026 at 02:12 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_pegawai`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int NOT NULL,
  `username` varchar(40) NOT NULL,
  `password` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`) VALUES
(1, 'fauzan12', '12345'),
(2, 'fauzan123', 'fauzan1');

-- --------------------------------------------------------

--
-- Table structure for table `divisi`
--

CREATE TABLE `divisi` (
  `id_divisi` int NOT NULL,
  `nama_divisi` varchar(40) NOT NULL,
  `honor_divisi` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `divisi`
--

INSERT INTO `divisi` (`id_divisi`, `nama_divisi`, `honor_divisi`) VALUES
(3, 'administrasi', '1700'),
(8, 'bank', '12000'),
(7, 'fumigasi', '20001'),
(6, 'inspeksi', '2000'),
(2, 'kepegawaian', '1600'),
(1, 'keuangan', '1500'),
(4, 'laboratorium', '1800'),
(5, 'pemasaran', '1900');

-- --------------------------------------------------------

--
-- Table structure for table `jabatan`
--

CREATE TABLE `jabatan` (
  `id_jabatan` int NOT NULL,
  `jabatan` varchar(40) NOT NULL,
  `gaji_pokok` bigint NOT NULL,
  `tunj_jabatan` bigint NOT NULL,
  `tunj_anak` bigint NOT NULL,
  `tunj_kesehatan` bigint NOT NULL,
  `perj_dinas` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `jabatan`
--

INSERT INTO `jabatan` (`id_jabatan`, `jabatan`, `gaji_pokok`, `tunj_jabatan`, `tunj_anak`, `tunj_kesehatan`, `perj_dinas`) VALUES
(4, 'kepala bagian fumigasi', 6700000, 1100000, 500000, 500000, 1300000),
(5, 'kepala bagian HRD', 5000000, 1000000, 500000, 500000, 1100000),
(2, 'kepala bagian kepegawaian', 6080000, 1300000, 500000, 500000, 1200000),
(1, 'kepala bagian keuangan', 5000000, 1000000, 500000, 500000, 1000000),
(3, 'kepala bagian operasional', 5500000, 1000000, 550000, 100000, 1200000),
(6, 'kepala laboratorium', 5500000, 1000000, 500000, 500000, 1100000);

-- --------------------------------------------------------

--
-- Table structure for table `pegawai`
--

CREATE TABLE `pegawai` (
  `id_pegawai` int NOT NULL,
  `id_divisi` int NOT NULL,
  `id_jabatan` int NOT NULL,
  `nama` varchar(70) NOT NULL,
  `usia` int NOT NULL,
  `alamat` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pegawai`
--

INSERT INTO `pegawai` (`id_pegawai`, `id_divisi`, `id_jabatan`, `nama`, `usia`, `alamat`) VALUES
(13071975, 1, 3, 'nurhayati', 47, 'Bandung'),
(20211977, 1, 5, 'Budi Laksono', 45, 'Cibitung'),
(23011978, 2, 1, 'Endar', 44, 'Purwokerto'),
(17081983, 2, 2, 'Evi Nurhayati', 39, 'Krawang'),
(21121981, 2, 6, 'Eva Nurfaiza', 41, 'Purwokerto'),
(11112011, 3, 3, 'inka', 29, 'jakarta');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `divisi`
--
ALTER TABLE `divisi`
  ADD PRIMARY KEY (`id_divisi`),
  ADD KEY `nama_divisi` (`nama_divisi`,`honor_divisi`);

--
-- Indexes for table `jabatan`
--
ALTER TABLE `jabatan`
  ADD PRIMARY KEY (`id_jabatan`),
  ADD KEY `jabatan` (`jabatan`,`gaji_pokok`,`tunj_jabatan`,`tunj_anak`,`tunj_kesehatan`,`perj_dinas`);

--
-- Indexes for table `pegawai`
--
ALTER TABLE `pegawai`
  ADD PRIMARY KEY (`id_pegawai`),
  ADD UNIQUE KEY `id_divisi_3` (`id_divisi`,`id_jabatan`),
  ADD KEY `id_divisi` (`id_divisi`,`id_jabatan`,`nama`,`usia`,`alamat`),
  ADD KEY `id_jabatan` (`id_jabatan`),
  ADD KEY `id_divisi_4` (`id_divisi`,`id_jabatan`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `divisi`
--
ALTER TABLE `divisi`
  MODIFY `id_divisi` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `jabatan`
--
ALTER TABLE `jabatan`
  MODIFY `id_jabatan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `pegawai`
--
ALTER TABLE `pegawai`
  MODIFY `id_pegawai` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23011979;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `pegawai`
--
ALTER TABLE `pegawai`
  ADD CONSTRAINT `pegawai_ibfk_1` FOREIGN KEY (`id_divisi`) REFERENCES `divisi` (`id_divisi`),
  ADD CONSTRAINT `pegawai_ibfk_2` FOREIGN KEY (`id_jabatan`) REFERENCES `jabatan` (`id_jabatan`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
