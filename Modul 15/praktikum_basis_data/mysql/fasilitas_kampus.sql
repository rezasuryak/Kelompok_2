-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 25, 2026 at 07:07 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `fasilitas_kampus`
--

-- --------------------------------------------------------

--
-- Table structure for table `dosen`
--

CREATE TABLE `dosen` (
  `id_pengguna` int(11) NOT NULL,
  `peran` enum('Mahasiswa','Dosen','Tendik') NOT NULL DEFAULT 'Dosen',
  `jurusan` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `dosen`
--

INSERT INTO `dosen` (`id_pengguna`, `peran`, `jurusan`) VALUES
(2, 'Dosen', 'Teknik');

-- --------------------------------------------------------

--
-- Table structure for table `email_pengguna`
--

CREATE TABLE `email_pengguna` (
  `id_pengguna` int(11) NOT NULL,
  `email` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `email_pengguna`
--

INSERT INTO `email_pengguna` (`id_pengguna`, `email`) VALUES
(1, 'budi.santoso@gmail.com'),
(1, 'budi@kampus.ac.id'),
(2, 'siti@kampus.ac.id');

-- --------------------------------------------------------

--
-- Table structure for table `fasilitas`
--

CREATE TABLE `fasilitas` (
  `id_fasilitas` int(11) NOT NULL,
  `nama_fasilitas` varchar(100) NOT NULL,
  `kode_qr` varchar(50) DEFAULT NULL,
  `id_ruangan` int(11) NOT NULL,
  `spesifikasi` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`spesifikasi`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `fasilitas`
--

INSERT INTO `fasilitas` (`id_fasilitas`, `nama_fasilitas`, `kode_qr`, `id_ruangan`, `spesifikasi`) VALUES
(1, 'AC', 'QR-001', 1, '{\"merek\": \"Daikin\", \"daya_pk\": 1.5, \"jenis_freon\": \"R32\", \"tegangan\": \"220V\"}'),
(2, 'Proyektor', 'QR-002', 2, '{\r\n    \"merek\": \"Epson\",\r\n    \"lumens\": 3600,\r\n    \"resolusi\": \"1920x1080\",\r\n    \"input\": [\"HDMI\", \"VGA\"]\r\n}'),
(3, 'Fasilitas 1', 'QR-X1', 1, NULL),
(4, 'Fasilitas 2', 'QR-X2', 1, NULL),
(5, 'Fasilitas 3', 'QR-X3', 1, NULL),
(6, 'Fasilitas 4', 'QR-X4', 1, NULL),
(7, 'Fasilitas 5', 'QR-X5', 1, NULL),
(8, 'Fasilitas 6', 'QR-X6', 1, NULL),
(9, 'Fasilitas 7', 'QR-X7', 1, NULL),
(10, 'Fasilitas 8', 'QR-X8', 1, NULL),
(11, 'Fasilitas 9', 'QR-X9', 1, NULL),
(12, 'Fasilitas 10', 'QR-X10', 1, NULL),
(13, 'Fasilitas 11', 'QR-X11', 1, NULL),
(14, 'Fasilitas 12', 'QR-X12', 1, NULL),
(15, 'Fasilitas 13', 'QR-X13', 1, NULL),
(16, 'Fasilitas 14', 'QR-X14', 1, NULL),
(17, 'Fasilitas 15', 'QR-X15', 1, NULL),
(18, 'Fasilitas 16', 'QR-X16', 1, NULL),
(19, 'Fasilitas 17', 'QR-X17', 1, NULL),
(20, 'Fasilitas 18', 'QR-X18', 1, NULL),
(21, 'Fasilitas 19', 'QR-X19', 1, NULL),
(22, 'Fasilitas 20', 'QR-X20', 1, NULL),
(23, 'Fasilitas 21', 'QR-X21', 1, NULL),
(24, 'Fasilitas 22', 'QR-X22', 1, NULL),
(25, 'Fasilitas 23', 'QR-X23', 1, NULL),
(26, 'Fasilitas 24', 'QR-X24', 1, NULL),
(27, 'Fasilitas 25', 'QR-X25', 1, NULL),
(28, 'Fasilitas 26', 'QR-X26', 1, NULL),
(29, 'Fasilitas 27', 'QR-X27', 1, NULL),
(30, 'Fasilitas 28', 'QR-X28', 1, NULL),
(31, 'Fasilitas 29', 'QR-X29', 1, NULL),
(32, 'Fasilitas 30', 'QR-X30', 1, NULL),
(33, 'Fasilitas 31', 'QR-X31', 1, NULL),
(34, 'Fasilitas 32', 'QR-X32', 1, NULL),
(35, 'Fasilitas 33', 'QR-X33', 1, NULL),
(36, 'Fasilitas 34', 'QR-X34', 1, NULL),
(37, 'Fasilitas 35', 'QR-X35', 1, NULL),
(38, 'Fasilitas 36', 'QR-X36', 1, NULL),
(39, 'Fasilitas 37', 'QR-X37', 1, NULL),
(40, 'Fasilitas 38', 'QR-X38', 1, NULL),
(41, 'Fasilitas 39', 'QR-X39', 1, NULL),
(42, 'Fasilitas 40', 'QR-X40', 1, NULL),
(43, 'Fasilitas 41', 'QR-X41', 1, NULL),
(44, 'Fasilitas 42', 'QR-X42', 1, NULL),
(45, 'Fasilitas 43', 'QR-X43', 1, NULL),
(46, 'Fasilitas 44', 'QR-X44', 1, NULL),
(47, 'Fasilitas 45', 'QR-X45', 1, NULL),
(48, 'Fasilitas 46', 'QR-X46', 1, NULL),
(49, 'Fasilitas 47', 'QR-X47', 1, NULL),
(50, 'Fasilitas 48', 'QR-X48', 1, NULL),
(51, 'Fasilitas 49', 'QR-X49', 1, NULL),
(52, 'Fasilitas 50', 'QR-X50', 1, NULL),
(53, 'Fasilitas 51', 'QR-X51', 1, NULL),
(54, 'Fasilitas 52', 'QR-X52', 1, NULL),
(55, 'Fasilitas 53', 'QR-X53', 1, NULL),
(56, 'Fasilitas 54', 'QR-X54', 1, NULL),
(57, 'Fasilitas 55', 'QR-X55', 1, NULL),
(58, 'Fasilitas 56', 'QR-X56', 1, NULL),
(59, 'Fasilitas 57', 'QR-X57', 1, NULL),
(60, 'Fasilitas 58', 'QR-X58', 1, NULL),
(61, 'Fasilitas 59', 'QR-X59', 1, NULL),
(62, 'Fasilitas 60', 'QR-X60', 1, NULL),
(63, 'Fasilitas 61', 'QR-X61', 1, NULL),
(64, 'Fasilitas 62', 'QR-X62', 1, NULL),
(65, 'Fasilitas 63', 'QR-X63', 1, NULL),
(66, 'Fasilitas 64', 'QR-X64', 1, NULL),
(67, 'Fasilitas 65', 'QR-X65', 1, NULL),
(68, 'Fasilitas 66', 'QR-X66', 1, NULL),
(69, 'Fasilitas 67', 'QR-X67', 1, NULL),
(70, 'Fasilitas 68', 'QR-X68', 1, NULL),
(71, 'Fasilitas 69', 'QR-X69', 1, NULL),
(72, 'Fasilitas 70', 'QR-X70', 1, NULL),
(73, 'Fasilitas 71', 'QR-X71', 1, NULL),
(74, 'Fasilitas 72', 'QR-X72', 1, NULL),
(75, 'Fasilitas 73', 'QR-X73', 1, NULL),
(76, 'Fasilitas 74', 'QR-X74', 1, NULL),
(77, 'Fasilitas 75', 'QR-X75', 1, NULL),
(78, 'Fasilitas 76', 'QR-X76', 1, NULL),
(79, 'Fasilitas 77', 'QR-X77', 1, NULL),
(80, 'Fasilitas 78', 'QR-X78', 1, NULL),
(81, 'Fasilitas 79', 'QR-X79', 1, NULL),
(82, 'Fasilitas 80', 'QR-X80', 1, NULL),
(83, 'Fasilitas 81', 'QR-X81', 1, NULL),
(84, 'Fasilitas 82', 'QR-X82', 1, NULL),
(85, 'Fasilitas 83', 'QR-X83', 1, NULL),
(86, 'Fasilitas 84', 'QR-X84', 1, NULL),
(87, 'Fasilitas 85', 'QR-X85', 1, NULL),
(88, 'Fasilitas 86', 'QR-X86', 1, NULL),
(89, 'Fasilitas 87', 'QR-X87', 1, NULL),
(90, 'Fasilitas 88', 'QR-X88', 1, NULL),
(91, 'Fasilitas 89', 'QR-X89', 1, NULL),
(92, 'Fasilitas 90', 'QR-X90', 1, NULL),
(93, 'Fasilitas 91', 'QR-X91', 1, NULL),
(94, 'Fasilitas 92', 'QR-X92', 1, NULL),
(95, 'Fasilitas 93', 'QR-X93', 1, NULL),
(96, 'Fasilitas 94', 'QR-X94', 1, NULL),
(97, 'Fasilitas 95', 'QR-X95', 1, NULL),
(98, 'Fasilitas 96', 'QR-X96', 1, NULL),
(99, 'Fasilitas 97', 'QR-X97', 1, NULL),
(100, 'Fasilitas 98', 'QR-X98', 1, NULL),
(101, 'Fasilitas 99', 'QR-X99', 1, NULL),
(102, 'Fasilitas 100', 'QR-X100', 1, NULL),
(107, 'Komputer', 'QR-003', 1, '{\"ram\": \"32GB\", \"storage\": \"512GB SSD\", \"prosesor\": \"Intel Core i5\", \"ukuran_layar\": \"24 inch\"}');

-- --------------------------------------------------------

--
-- Table structure for table `gedung`
--

CREATE TABLE `gedung` (
  `id_gedung` int(11) NOT NULL,
  `nama_gedung` varchar(100) NOT NULL,
  `lokasi` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `gedung`
--

INSERT INTO `gedung` (`id_gedung`, `nama_gedung`, `lokasi`) VALUES
(1, 'Gedung A', 'Kampus Utara'),
(2, 'Gedung B', 'Kampus Selatan');

-- --------------------------------------------------------

--
-- Table structure for table `laporan`
--

CREATE TABLE `laporan` (
  `id_laporan` int(11) NOT NULL,
  `deskripsi_kerusakan` text NOT NULL,
  `foto_bukti` varchar(255) DEFAULT NULL,
  `tanggal_lapor` datetime NOT NULL DEFAULT current_timestamp(),
  `tingkat_urgensi` enum('Rendah','Sedang','Tinggi') NOT NULL DEFAULT 'Sedang',
  `id_pengguna` int(11) NOT NULL,
  `id_fasilitas` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `laporan`
--

INSERT INTO `laporan` (`id_laporan`, `deskripsi_kerusakan`, `foto_bukti`, `tanggal_lapor`, `tingkat_urgensi`, `id_pengguna`, `id_fasilitas`) VALUES
(1, 'AC tidak dingin', NULL, '2026-11-04 05:59:45', 'Tinggi', 1, 1),
(2, 'Proyektor tidak menyala', NULL, '2026-11-04 06:01:07', 'Sedang', 2, 2),
(3, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(4, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(5, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(6, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(7, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(8, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(9, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(10, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(11, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(12, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(13, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(14, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(15, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(16, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(17, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(18, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(19, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(20, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(21, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(22, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(23, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(24, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(25, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(26, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(27, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(28, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(29, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(30, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(31, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(32, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(33, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(34, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(35, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(36, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(37, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(38, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(39, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(40, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(41, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(42, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(43, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(44, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(45, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(46, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(47, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(48, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(49, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(50, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(51, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(52, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(53, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(54, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(55, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(56, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(57, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(58, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(59, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(60, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(61, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(62, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(63, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(64, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(65, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(66, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(67, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(68, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(69, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(70, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(71, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(72, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(73, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(74, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(75, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(76, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(77, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(78, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(79, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(80, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(81, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(82, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(83, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(84, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(85, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(86, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(87, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(88, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(89, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(90, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(91, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(92, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(93, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(94, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(95, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(96, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(97, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(98, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(99, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(100, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(101, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(102, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(103, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(104, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(105, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(106, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(107, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(108, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(109, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(110, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(111, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(112, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(113, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(114, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(115, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(116, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(117, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(118, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(119, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(120, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(121, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(122, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(123, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(124, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(125, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(126, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(127, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(128, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(129, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(130, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(131, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(132, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(133, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(134, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(135, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(136, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(137, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(138, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(139, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(140, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(141, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(142, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(143, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(144, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(145, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(146, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(147, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(148, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(149, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(150, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(151, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(152, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(153, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(154, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(155, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(156, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(157, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(158, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(159, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(160, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(161, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(162, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(163, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(164, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(165, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(166, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(167, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(168, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(169, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(170, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(171, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(172, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(173, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(174, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(175, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(176, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(177, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(178, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(179, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(180, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(181, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(182, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(183, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(184, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(185, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(186, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(187, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(188, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(189, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(190, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(191, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(192, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(193, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(194, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(195, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(196, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(197, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(198, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(199, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(200, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(201, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(202, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(203, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(204, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(205, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(206, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(207, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(208, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(209, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(210, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(211, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(212, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(213, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(214, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(215, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(216, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(217, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(218, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(219, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(220, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(221, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(222, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(223, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(224, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(225, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(226, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(227, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(228, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(229, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(230, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(231, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(232, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(233, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(234, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(235, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(236, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(237, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(238, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(239, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(240, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(241, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(242, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(243, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(244, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(245, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(246, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(247, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(248, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(249, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(250, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(251, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(252, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(253, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(254, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(255, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(256, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(257, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(258, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(259, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(260, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(261, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(262, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(263, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(264, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(265, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(266, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(267, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(268, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(269, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(270, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(271, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(272, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(273, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(274, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(275, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(276, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(277, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(278, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(279, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(280, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(281, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(282, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(283, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(284, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(285, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(286, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(287, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(288, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(289, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(290, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(291, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(292, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(293, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(294, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(295, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(296, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(297, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(298, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(299, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(300, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(301, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1),
(302, 'DATA UJI', NULL, '2026-11-04 06:25:52', 'Rendah', 1, 1);

--
-- Triggers `laporan`
--
DELIMITER $$
CREATE TRIGGER `trg_laporan_ai` AFTER INSERT ON `laporan` FOR EACH ROW BEGIN
  CALL sp_refresh_rekap_laporan(NEW.id_laporan);
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `id_pengguna` int(11) NOT NULL,
  `peran` enum('Mahasiswa','Dosen','Tendik') NOT NULL DEFAULT 'Mahasiswa',
  `prodi` varchar(100) DEFAULT NULL,
  `angkatan` year(4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `mahasiswa`
--

INSERT INTO `mahasiswa` (`id_pengguna`, `peran`, `prodi`, `angkatan`) VALUES
(1, 'Mahasiswa', 'Teknologi Rekayasa Perangkat Lunak', '2026');

-- --------------------------------------------------------

--
-- Table structure for table `pemakaian_suku_cadang`
--

CREATE TABLE `pemakaian_suku_cadang` (
  `id_laporan` int(11) NOT NULL,
  `id_perbaikan` int(11) NOT NULL,
  `id_suku_cadang` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `harga_saat_pakai` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pemakaian_suku_cadang`
--

INSERT INTO `pemakaian_suku_cadang` (`id_laporan`, `id_perbaikan`, `id_suku_cadang`, `jumlah`, `harga_saat_pakai`) VALUES
(1, 1, 1, 2, 150000.00),
(1, 1, 2, 5, 8000.00);

-- --------------------------------------------------------

--
-- Table structure for table `pemasok`
--

CREATE TABLE `pemasok` (
  `id_pemasok` int(11) NOT NULL,
  `nama_pemasok` varchar(100) NOT NULL,
  `kontak` varchar(50) DEFAULT NULL,
  `alamat` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pemasok`
--

INSERT INTO `pemasok` (`id_pemasok`, `nama_pemasok`, `kontak`, `alamat`) VALUES
(1, 'CV Sumber Teknik', '081234567890', 'Madiun');

-- --------------------------------------------------------

--
-- Table structure for table `pengguna`
--

CREATE TABLE `pengguna` (
  `id_pengguna` int(11) NOT NULL,
  `nama_pengguna` varchar(100) NOT NULL,
  `nomor_pengenal` varchar(30) NOT NULL,
  `peran` enum('Mahasiswa','Dosen','Tendik') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pengguna`
--

INSERT INTO `pengguna` (`id_pengguna`, `nama_pengguna`, `nomor_pengenal`, `peran`) VALUES
(1, 'Budi Santoso', '264311001', 'Mahasiswa'),
(2, 'Dr. Siti Aminah', '198001012005012001', 'Dosen');

-- --------------------------------------------------------

--
-- Table structure for table `penilaian`
--

CREATE TABLE `penilaian` (
  `id_penilaian` int(11) NOT NULL,
  `rating` tinyint(4) NOT NULL,
  `komentar` text DEFAULT NULL,
  `tanggal_penilaian` datetime NOT NULL DEFAULT current_timestamp(),
  `id_laporan` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `penilaian`
--

INSERT INTO `penilaian` (`id_penilaian`, `rating`, `komentar`, `tanggal_penilaian`, `id_laporan`) VALUES
(1, 5, 'Perbaikan cepat dan rapi', '2026-11-04 06:18:27', 2);

-- --------------------------------------------------------

--
-- Table structure for table `perbaikan`
--

CREATE TABLE `perbaikan` (
  `id_laporan` int(11) NOT NULL,
  `id_perbaikan` int(11) NOT NULL,
  `tanggal_mulai` datetime DEFAULT NULL,
  `tanggal_selesai` datetime DEFAULT NULL,
  `biaya_jasa` decimal(12,2) NOT NULL DEFAULT 0.00,
  `status_penanganan` enum('Menunggu','Diproses','Selesai') NOT NULL DEFAULT 'Menunggu',
  `id_teknisi` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `perbaikan`
--

INSERT INTO `perbaikan` (`id_laporan`, `id_perbaikan`, `tanggal_mulai`, `tanggal_selesai`, `biaya_jasa`, `status_penanganan`, `id_teknisi`) VALUES
(1, 1, '2026-11-04 05:59:45', NULL, 200000.00, 'Diproses', 1),
(2, 1, NULL, '2026-11-04 06:02:16', 100000.00, 'Selesai', 1);

--
-- Triggers `perbaikan`
--
DELIMITER $$
CREATE TRIGGER `trg_perbaikan_ad` AFTER DELETE ON `perbaikan` FOR EACH ROW BEGIN
  CALL sp_refresh_rekap_laporan(OLD.id_laporan);
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_perbaikan_ai` AFTER INSERT ON `perbaikan` FOR EACH ROW BEGIN
  CALL sp_refresh_rekap_laporan(NEW.id_laporan);
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_perbaikan_au` AFTER UPDATE ON `perbaikan` FOR EACH ROW BEGIN
  CALL sp_refresh_rekap_laporan(NEW.id_laporan);
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `rekap_laporan_gedung`
--

CREATE TABLE `rekap_laporan_gedung` (
  `id_gedung` int(11) NOT NULL,
  `total_laporan` int(11) NOT NULL DEFAULT 0,
  `jml_menunggu` int(11) NOT NULL DEFAULT 0,
  `jml_diproses` int(11) NOT NULL DEFAULT 0,
  `jml_selesai` int(11) NOT NULL DEFAULT 0,
  `terakhir_diperbarui` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rekap_laporan_gedung`
--

INSERT INTO `rekap_laporan_gedung` (`id_gedung`, `total_laporan`, `jml_menunggu`, `jml_diproses`, `jml_selesai`, `terakhir_diperbarui`) VALUES
(1, 301, 0, 1, 0, '2026-11-04 06:29:28'),
(2, 1, 0, 0, 1, '2026-11-04 06:29:28');

-- --------------------------------------------------------

--
-- Table structure for table `ruangan`
--

CREATE TABLE `ruangan` (
  `id_ruangan` int(11) NOT NULL,
  `nama_ruangan` varchar(100) NOT NULL,
  `lantai` int(11) DEFAULT NULL,
  `id_gedung` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ruangan`
--

INSERT INTO `ruangan` (`id_ruangan`, `nama_ruangan`, `lantai`, `id_gedung`) VALUES
(1, 'Lab Komputer 1', 2, 1),
(2, 'Ruang Kelas B1', 1, 2);

-- --------------------------------------------------------

--
-- Table structure for table `suku_cadang`
--

CREATE TABLE `suku_cadang` (
  `id_suku_cadang` int(11) NOT NULL,
  `nama_suku_cadang` varchar(100) NOT NULL,
  `satuan` varchar(20) NOT NULL,
  `stok` int(11) NOT NULL DEFAULT 0,
  `stok_minimum` int(11) NOT NULL DEFAULT 0,
  `harga_satuan` decimal(12,2) NOT NULL,
  `id_pemasok` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `suku_cadang`
--

INSERT INTO `suku_cadang` (`id_suku_cadang`, `nama_suku_cadang`, `satuan`, `stok`, `stok_minimum`, `harga_satuan`, `id_pemasok`) VALUES
(1, 'Freon R32', 'kg', 10, 3, 150000.00, 1),
(2, 'Kabel NYM 2x1.5', 'meter', 45, 10, 8000.00, 1);

-- --------------------------------------------------------

--
-- Table structure for table `teknisi`
--

CREATE TABLE `teknisi` (
  `id_teknisi` int(11) NOT NULL,
  `nama_teknisi` varchar(100) NOT NULL,
  `spesialis` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `teknisi`
--

INSERT INTO `teknisi` (`id_teknisi`, `nama_teknisi`, `spesialis`) VALUES
(1, 'Pak Andi', 'Elektrikal');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `dosen`
--
ALTER TABLE `dosen`
  ADD PRIMARY KEY (`id_pengguna`),
  ADD KEY `id_pengguna` (`id_pengguna`,`peran`);

--
-- Indexes for table `email_pengguna`
--
ALTER TABLE `email_pengguna`
  ADD PRIMARY KEY (`id_pengguna`,`email`),
  ADD UNIQUE KEY `uq_email` (`email`);

--
-- Indexes for table `fasilitas`
--
ALTER TABLE `fasilitas`
  ADD PRIMARY KEY (`id_fasilitas`),
  ADD UNIQUE KEY `kode_qr` (`kode_qr`),
  ADD KEY `id_ruangan` (`id_ruangan`),
  ADD KEY `idx_fasilitas_nama` (`nama_fasilitas`);

--
-- Indexes for table `gedung`
--
ALTER TABLE `gedung`
  ADD PRIMARY KEY (`id_gedung`),
  ADD UNIQUE KEY `nama_gedung` (`nama_gedung`);

--
-- Indexes for table `laporan`
--
ALTER TABLE `laporan`
  ADD PRIMARY KEY (`id_laporan`),
  ADD KEY `id_pengguna` (`id_pengguna`),
  ADD KEY `id_fasilitas` (`id_fasilitas`),
  ADD KEY `idx_laporan_tanggal` (`tanggal_lapor`);

--
-- Indexes for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`id_pengguna`),
  ADD KEY `id_pengguna` (`id_pengguna`,`peran`);

--
-- Indexes for table `pemakaian_suku_cadang`
--
ALTER TABLE `pemakaian_suku_cadang`
  ADD PRIMARY KEY (`id_laporan`,`id_perbaikan`,`id_suku_cadang`),
  ADD KEY `id_suku_cadang` (`id_suku_cadang`);

--
-- Indexes for table `pemasok`
--
ALTER TABLE `pemasok`
  ADD PRIMARY KEY (`id_pemasok`);

--
-- Indexes for table `pengguna`
--
ALTER TABLE `pengguna`
  ADD PRIMARY KEY (`id_pengguna`),
  ADD UNIQUE KEY `nomor_pengenal` (`nomor_pengenal`),
  ADD UNIQUE KEY `uq_pengguna_peran` (`id_pengguna`,`peran`);

--
-- Indexes for table `penilaian`
--
ALTER TABLE `penilaian`
  ADD PRIMARY KEY (`id_penilaian`),
  ADD UNIQUE KEY `id_laporan` (`id_laporan`);

--
-- Indexes for table `perbaikan`
--
ALTER TABLE `perbaikan`
  ADD PRIMARY KEY (`id_laporan`,`id_perbaikan`),
  ADD KEY `id_teknisi` (`id_teknisi`),
  ADD KEY `idx_perbaikan_status` (`status_penanganan`);

--
-- Indexes for table `rekap_laporan_gedung`
--
ALTER TABLE `rekap_laporan_gedung`
  ADD PRIMARY KEY (`id_gedung`);

--
-- Indexes for table `ruangan`
--
ALTER TABLE `ruangan`
  ADD PRIMARY KEY (`id_ruangan`),
  ADD KEY `id_gedung` (`id_gedung`);

--
-- Indexes for table `suku_cadang`
--
ALTER TABLE `suku_cadang`
  ADD PRIMARY KEY (`id_suku_cadang`),
  ADD KEY `id_pemasok` (`id_pemasok`);

--
-- Indexes for table `teknisi`
--
ALTER TABLE `teknisi`
  ADD PRIMARY KEY (`id_teknisi`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `fasilitas`
--
ALTER TABLE `fasilitas`
  MODIFY `id_fasilitas` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=108;

--
-- AUTO_INCREMENT for table `gedung`
--
ALTER TABLE `gedung`
  MODIFY `id_gedung` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `laporan`
--
ALTER TABLE `laporan`
  MODIFY `id_laporan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=303;

--
-- AUTO_INCREMENT for table `pemasok`
--
ALTER TABLE `pemasok`
  MODIFY `id_pemasok` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pengguna`
--
ALTER TABLE `pengguna`
  MODIFY `id_pengguna` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `penilaian`
--
ALTER TABLE `penilaian`
  MODIFY `id_penilaian` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `ruangan`
--
ALTER TABLE `ruangan`
  MODIFY `id_ruangan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `suku_cadang`
--
ALTER TABLE `suku_cadang`
  MODIFY `id_suku_cadang` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `teknisi`
--
ALTER TABLE `teknisi`
  MODIFY `id_teknisi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `dosen`
--
ALTER TABLE `dosen`
  ADD CONSTRAINT `dosen_ibfk_1` FOREIGN KEY (`id_pengguna`,`peran`) REFERENCES `pengguna` (`id_pengguna`, `peran`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `email_pengguna`
--
ALTER TABLE `email_pengguna`
  ADD CONSTRAINT `email_pengguna_ibfk_1` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `fasilitas`
--
ALTER TABLE `fasilitas`
  ADD CONSTRAINT `fasilitas_ibfk_1` FOREIGN KEY (`id_ruangan`) REFERENCES `ruangan` (`id_ruangan`) ON UPDATE CASCADE;

--
-- Constraints for table `laporan`
--
ALTER TABLE `laporan`
  ADD CONSTRAINT `laporan_ibfk_1` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id_pengguna`) ON UPDATE CASCADE,
  ADD CONSTRAINT `laporan_ibfk_2` FOREIGN KEY (`id_fasilitas`) REFERENCES `fasilitas` (`id_fasilitas`) ON UPDATE CASCADE;

--
-- Constraints for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD CONSTRAINT `mahasiswa_ibfk_1` FOREIGN KEY (`id_pengguna`,`peran`) REFERENCES `pengguna` (`id_pengguna`, `peran`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pemakaian_suku_cadang`
--
ALTER TABLE `pemakaian_suku_cadang`
  ADD CONSTRAINT `pemakaian_suku_cadang_ibfk_1` FOREIGN KEY (`id_laporan`,`id_perbaikan`) REFERENCES `perbaikan` (`id_laporan`, `id_perbaikan`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pemakaian_suku_cadang_ibfk_2` FOREIGN KEY (`id_suku_cadang`) REFERENCES `suku_cadang` (`id_suku_cadang`) ON UPDATE CASCADE;

--
-- Constraints for table `penilaian`
--
ALTER TABLE `penilaian`
  ADD CONSTRAINT `penilaian_ibfk_1` FOREIGN KEY (`id_laporan`) REFERENCES `laporan` (`id_laporan`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `perbaikan`
--
ALTER TABLE `perbaikan`
  ADD CONSTRAINT `perbaikan_ibfk_1` FOREIGN KEY (`id_laporan`) REFERENCES `laporan` (`id_laporan`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `perbaikan_ibfk_2` FOREIGN KEY (`id_teknisi`) REFERENCES `teknisi` (`id_teknisi`) ON UPDATE CASCADE;

--
-- Constraints for table `rekap_laporan_gedung`
--
ALTER TABLE `rekap_laporan_gedung`
  ADD CONSTRAINT `rekap_laporan_gedung_ibfk_1` FOREIGN KEY (`id_gedung`) REFERENCES `gedung` (`id_gedung`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `ruangan`
--
ALTER TABLE `ruangan`
  ADD CONSTRAINT `ruangan_ibfk_1` FOREIGN KEY (`id_gedung`) REFERENCES `gedung` (`id_gedung`) ON UPDATE CASCADE;

--
-- Constraints for table `suku_cadang`
--
ALTER TABLE `suku_cadang`
  ADD CONSTRAINT `suku_cadang_ibfk_1` FOREIGN KEY (`id_pemasok`) REFERENCES `pemasok` (`id_pemasok`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
