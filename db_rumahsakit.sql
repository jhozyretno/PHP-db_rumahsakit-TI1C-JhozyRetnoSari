-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 08, 2026 at 08:01 AM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_rumahsakit`
--

-- --------------------------------------------------------

--
-- Table structure for table `dokter`
--

CREATE TABLE `dokter` (
  `id_dokter` varchar(15) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `spesialisasi` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `dokter`
--

INSERT INTO `dokter` (`id_dokter`, `nama`, `spesialisasi`) VALUES
('DK001', 'dr. Ahmad Kurniawan', 'Penyakit Dalam'),
('DK002', 'dr. Budi Setiawan', 'Anak'),
('DK003', 'dr. Citra Maharani', 'Kandungan (Obgyn)'),
('DK004', 'dr. Dimas Prasetyo', 'Bedah Umum'),
('DK005', 'dr. Eka Yulianti', 'Saraf (Neurologi)'),
('DK006', 'dr. Fajar Ramadhan', 'Jantung (Kardiologi)'),
('DK007', 'dr. Gita Puspita', 'Mata'),
('DK008', 'dr. Hendra Saputra', 'THT'),
('DK009', 'dr. Indah Permatasari', 'Kulit dan Kelamin'),
('DK010', 'dr. Joko Widodo', 'Gigi');

-- --------------------------------------------------------

--
-- Table structure for table `pasien`
--

CREATE TABLE `pasien` (
  `no_rm` varchar(15) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `alamat` text,
  `no_hp` varchar(15) DEFAULT NULL,
  `jenis_kelamin` enum('L','P') NOT NULL,
  `jenis_layanan` varchar(50) DEFAULT NULL,
  `tgl_lahir` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pasien`
--

INSERT INTO `pasien` (`no_rm`, `nama`, `alamat`, `no_hp`, `jenis_kelamin`, `jenis_layanan`, `tgl_lahir`) VALUES
('RM0001', 'Budi Santoso', 'Jl. Merdeka No. 10, Jakarta', '081234567890', 'L', 'Umum', '1985-04-12'),
('RM0002', 'Siti Aminah', 'Jl. Sudirman No. 25, Bandung', '085678901234', 'P', 'BPJS', '1990-08-20'),
('RM0003', 'Andi Wijaya', 'Jl. Melati No. 5, Surabaya', '081345678901', 'L', 'Asuransi', '1982-11-05'),
('RM0004', 'Rina Marlina', 'Jl. Anggrek No. 12, Semarang', '087812345678', 'P', 'BPJS', '1995-02-14'),
('RM0005', 'Joko Susilo', 'Jl. Pahlawan No. 8, Yogyakarta', '082198765432', 'L', 'Umum', '1978-06-30'),
('RM0006', 'Dewi Lestari', 'Jl. Mawar No. 3, Malang', '081122334455', 'P', 'BPJS', '1988-12-10'),
('RM0007', 'Hendra Gunawan', 'Jl. Diponegoro No. 15, Medan', '085733445566', 'L', 'Asuransi', '1992-03-25'),
('RM0008', 'Maya Sari', 'Jl. Veteran No. 20, Makassar', '081987654321', 'P', 'Umum', '1980-09-18'),
('RM0009', 'Rudi Hartono', 'Jl. Gajah Mada No. 7, Palembang', '082233445566', 'L', 'BPJS', '1975-01-08'),
('RM0010', 'Fitri Handayani', 'Jl. Cendrawasih No. 9, Denpasar', '085811223344', 'P', 'BPJS', '1998-07-22'),
('RM0011', 'Agus Pratama', 'Jl. Hasanuddin No. 11, Banjarmasin', '081355667788', 'L', 'Umum', '1986-10-15'),
('RM0012', 'Nita Kusuma', 'Jl. Kartini No. 4, Balikpapan', '087766554433', 'P', 'Asuransi', '1991-05-28'),
('RM0013', 'Dodi Irawan', 'Jl. Imam Bonjol No. 14, Pontianak', '082144556677', 'L', 'BPJS', '1983-04-03'),
('RM0014', 'Sri Rahayu', 'Jl. Teuku Umar No. 6, Samarinda', '085699887766', 'P', 'Umum', '1979-11-11'),
('RM0015', 'Arif Budiarto', 'Jl. Gatot Subroto No. 2, Padang', '081199887766', 'L', 'BPJS', '1994-08-08');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `dokter`
--
ALTER TABLE `dokter`
  ADD PRIMARY KEY (`id_dokter`);

--
-- Indexes for table `pasien`
--
ALTER TABLE `pasien`
  ADD PRIMARY KEY (`no_rm`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
