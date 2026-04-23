-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Apr 23, 2026 at 06:50 AM
-- Server version: 11.4.10-MariaDB-cll-lve-log
-- PHP Version: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `altevtcj_z_hos`
--

-- --------------------------------------------------------

--
-- Table structure for table `drugs`
--

CREATE TABLE `drugs` (
  `id` int(11) NOT NULL,
  `drug_name` varchar(150) DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `reorder_level` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `drugs`
--

INSERT INTO `drugs` (`id`, `drug_name`, `category`, `reorder_level`, `created_at`) VALUES
(1, 'test', 'test', 10, '2026-03-27 09:49:12'),
(2, 'Panadol', 'Antiviral', 10, '2026-04-07 08:13:11');

-- --------------------------------------------------------

--
-- Table structure for table `drug_usage`
--

CREATE TABLE `drug_usage` (
  `id` int(11) NOT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `drug_id` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `used_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `drug_usage`
--

INSERT INTO `drug_usage` (`id`, `patient_id`, `drug_id`, `quantity`, `used_at`) VALUES
(1, 1, 1, 9, '2026-03-27 10:21:55'),
(2, 2, 2, 40, '2026-04-07 08:15:16'),
(3, 3, 2, 22, '2026-04-08 08:17:47');

-- --------------------------------------------------------

--
-- Table structure for table `email_verifications`
--

CREATE TABLE `email_verifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `verification_code` varchar(10) NOT NULL,
  `expires_at` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `health_centers`
--

CREATE TABLE `health_centers` (
  `id` int(11) NOT NULL,
  `name` varchar(150) DEFAULT NULL,
  `district` varchar(100) DEFAULT NULL,
  `location` varchar(150) DEFAULT NULL,
  `contact` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `health_centers`
--

INSERT INTO `health_centers` (`id`, `name`, `district`, `location`, `contact`, `created_at`) VALUES
(2, 'test1', 'test1', 'test', 'TEST', '2026-03-27 09:43:21'),
(3, 'Migoli Health center', 'KIU Kansanga', 'KIU', '07050606070', '2026-04-07 08:12:45');

-- --------------------------------------------------------

--
-- Table structure for table `patient_records`
--

CREATE TABLE `patient_records` (
  `id` int(11) NOT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `health_center_id` int(11) DEFAULT NULL,
  `disease` varchar(150) DEFAULT NULL,
  `drug_id` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `visit_date` date DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `patient_records`
--

INSERT INTO `patient_records` (`id`, `patient_id`, `health_center_id`, `disease`, `drug_id`, `quantity`, `visit_date`) VALUES
(1, 900, 2, 'test', NULL, NULL, '2026-03-27'),
(2, NULL, 3, 'test', NULL, NULL, '2026-04-07'),
(3, NULL, 3, 'Psdopoduem ', NULL, NULL, '2026-04-08');

-- --------------------------------------------------------

--
-- Table structure for table `predictions`
--

CREATE TABLE `predictions` (
  `id` int(11) NOT NULL,
  `health_center_id` int(11) DEFAULT NULL,
  `drug_id` int(11) DEFAULT NULL,
  `days_remaining` decimal(5,2) DEFAULT NULL,
  `risk_level` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `predictions`
--

INSERT INTO `predictions` (`id`, `health_center_id`, `drug_id`, `days_remaining`, `risk_level`, `created_at`) VALUES
(3, 2, 1, 999.99, 'VERY LOW', '2026-04-07 08:16:16'),
(4, 3, 2, 720.00, 'VERY LOW', '2026-04-07 08:16:16');

-- --------------------------------------------------------

--
-- Table structure for table `reorders`
--

CREATE TABLE `reorders` (
  `id` int(11) NOT NULL,
  `health_center_id` int(11) DEFAULT NULL,
  `drug_id` int(11) DEFAULT NULL,
  `supplier_id` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `status` enum('pending','approved','rejected') DEFAULT NULL,
  `approved_by` int(11) DEFAULT NULL,
  `approved_at` datetime DEFAULT NULL,
  `rejected_reason` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `reorders`
--

INSERT INTO `reorders` (`id`, `health_center_id`, `drug_id`, `supplier_id`, `quantity`, `notes`, `created_by`, `status`, `approved_by`, `approved_at`, `rejected_reason`, `created_at`) VALUES
(1, 2, 1, 2, 100, 'ss\nApproval notes: test', NULL, 'approved', 4, '2026-03-27 12:01:15', NULL, '2026-03-27 09:59:42');

-- --------------------------------------------------------

--
-- Table structure for table `stock`
--

CREATE TABLE `stock` (
  `id` int(11) NOT NULL,
  `health_center_id` int(11) DEFAULT NULL,
  `drug_id` int(11) DEFAULT NULL,
  `current_stock` int(11) DEFAULT NULL,
  `qr_code` varchar(255) DEFAULT NULL,
  `batch_number` varchar(100) DEFAULT NULL,
  `expiry_date` date DEFAULT NULL,
  `unit_price` decimal(10,2) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `stock`
--

INSERT INTO `stock` (`id`, `health_center_id`, `drug_id`, `current_stock`, `qr_code`, `batch_number`, `expiry_date`, `unit_price`, `updated_at`) VALUES
(1, 2, 1, 991, NULL, NULL, NULL, NULL, '2026-03-27 12:01:15'),
(2, 3, 2, 12200, NULL, NULL, NULL, NULL, '2026-04-08 08:17:47');

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `id` int(11) NOT NULL,
  `supplier_name` varchar(150) NOT NULL,
  `contact_person` varchar(100) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `suppliers`
--

INSERT INTO `suppliers` (`id`, `supplier_name`, `contact_person`, `phone`, `email`, `address`, `category`, `status`, `created_at`) VALUES
(2, 'Test', 'TEST TEST', '0705015316', 'emmymorgan1278@gmail.com', 'Seeta\\r\\nGwaffu road', 'test', 'active', '2026-03-27 12:01:01'),
(3, 'Migoli Drugs Limited', 'Migoli@123$$', '0705015568', 'migoli@gmail.com', 'Kampala', 'Migoli@123$$', 'active', '2026-04-07 08:13:49');

-- --------------------------------------------------------

--
-- Table structure for table `system_settings`
--

CREATE TABLE `system_settings` (
  `id` int(11) NOT NULL,
  `system_name` varchar(150) DEFAULT NULL,
  `sidebar_color` varchar(50) DEFAULT NULL,
  `font_family` varchar(50) DEFAULT NULL,
  `font_size` varchar(20) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `system_settings`
--

INSERT INTO `system_settings` (`id`, `system_name`, `sidebar_color`, `font_family`, `font_size`) VALUES
(1, 'Stock Forecaster', '#18528b', 'Times New Roman', '14px');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `fullname` varchar(120) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `email_verified` tinyint(1) NOT NULL DEFAULT 0,
  `verification_code` varchar(10) DEFAULT NULL,
  `verification_token` varchar(255) DEFAULT NULL,
  `verification_expires` datetime DEFAULT NULL,
  `role` enum('admin','staff') DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `fullname`, `email`, `password`, `email_verified`, `verification_code`, `verification_token`, `verification_expires`, `role`, `created_at`) VALUES
(5, 'Namisi Edrine ', 'edrinemorgan123@gmail.com', '$2y$10$0ZHdHOVWFPCqPgpRfHn68uqgFc6Z31jmsCtkjkqOIhFEuDWtdeQ2a', 1, NULL, NULL, '2026-03-28 19:16:53', 'admin', '2026-03-27 19:16:53'),
(4, 'Emmanuel', 'emmymorgan1278@gmail.com', '$2y$10$0pYR9ZLjQXTmblrL.HZSwuFFO6s7PwUPZSUJEloXSVgH9OfkSJ5ka', 1, NULL, NULL, '2026-03-28 05:12:09', 'admin', '2026-03-27 09:12:09'),
(6, 'Owen', 'ayosesahoowen@gmail.com', '$2y$10$BmmU/P6zvRYUROGUscViAOtd42fZE.ZV.NyEkkMC5DFXWg56qxFFa', 1, NULL, NULL, '2026-03-29 16:56:17', 'admin', '2026-03-28 16:56:17'),
(7, 'MUWEWE ALI MIGOLI', 'migoliali@gmail.com', '$2y$10$1koo7zfQnvRl288PfM5LNeSW7CWeJI.qRKrvjmAkmcqQPTJ3OEfPe', 1, NULL, NULL, '2026-04-08 08:11:40', 'admin', '2026-04-07 08:11:40'),
(8, 'MUTYAGABA INNOCEENT', 'innocentmutyagab@gmail.com', '$2y$10$AhxcCrReG7fqaLD4vEH5/u56f01vBlMk5ZReQBUaBxwpoDAHwQXuW', 1, NULL, NULL, '2026-04-09 08:35:53', 'admin', '2026-04-08 08:35:53'),
(9, 'NATUKUNDA RUTH', 'natruth@gmail.com', '$2y$10$JtG0NLjJ/jSUTP/w/Zg08eFe0r2fbfUnaNJwkVWokPTLmaSxAretu', 0, '', NULL, '2026-04-09 08:52:39', 'staff', '2026-04-08 08:52:39'),
(10, 'Natukunda Ruth', 'rnatukunda49@gmail.com', '$2y$10$gUlkTxJQ/uuQ8Q92fYDYBePLfieXK/V4p6Iim25zrkvjrVz4v/KA6', 1, NULL, NULL, '2026-04-09 09:17:38', 'admin', '2026-04-08 09:17:38'),
(11, 'Natukunda Ruth', 'rnatukunda@gmail.com', '$2y$10$rhfZSlJGTiorDHRZDSNJ1uPxzn.fRCw3xC8i06KEjnrCQ8y3Ag1s6', 0, 'PXRGNG', NULL, '2026-04-09 09:34:28', 'admin', '2026-04-08 09:31:00'),
(12, 'Namisi', 'namisiedrine123@gmail.com', '$2y$10$tCahztfJEg7s.jsn92q33e/eiOVKs6KEKES7Jy0dEMpNn1dfL0bWy', 1, NULL, NULL, '2026-04-09 09:51:33', 'admin', '2026-04-08 09:51:33'),
(13, 'NTULUME DANIEL ', 'ntulumedaniel23@gmail.com', '$2y$10$WNFkzfmu8g5uPCDX2tuKqOpVIjeUYZ.fRb4BCuohneyLcRs964wXa', 0, 'M7H3SQ', NULL, '2026-04-09 11:28:07', 'admin', '2026-04-08 11:28:07'),
(14, 'Nakiriza Nasifa ', 'y55102414@gmail.com', '$2y$10$qTKyizfdRpNaiWjo5DkcuONSIhyCKxRO4JYe9EXsWZaLzShGouGlG', 0, '3RQ8KY', NULL, '2026-04-09 19:09:29', 'admin', '2026-04-08 19:03:36'),
(15, 'Nakiriza Nasifa ', 'yangmi@gmail.com', '$2y$10$JLHRkFQueSUkKz1cqMU95OZ2usFngnMvpJmKNV7Nl1aVrSsvdDs6m', 0, 'H1WPZA', NULL, '2026-04-09 19:21:13', 'admin', '2026-04-08 19:12:56'),
(16, 'Kirabo Praise', 'praiseariella@gmail.com', '$2y$10$p0uQgeJJoXVseDxT.fSsYe.gJZbTXWhXSOuuSkXJpgUFKTUp9sjKq', 1, NULL, NULL, '2026-04-10 10:21:38', 'admin', '2026-04-09 10:21:38');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `drugs`
--
ALTER TABLE `drugs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `drug_usage`
--
ALTER TABLE `drug_usage`
  ADD PRIMARY KEY (`id`),
  ADD KEY `patient_id` (`patient_id`),
  ADD KEY `drug_id` (`drug_id`);

--
-- Indexes for table `email_verifications`
--
ALTER TABLE `email_verifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `verification_code` (`verification_code`);

--
-- Indexes for table `health_centers`
--
ALTER TABLE `health_centers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `patient_records`
--
ALTER TABLE `patient_records`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_patient_id` (`patient_id`),
  ADD KEY `idx_drug_id` (`drug_id`),
  ADD KEY `idx_visit_date` (`visit_date`),
  ADD KEY `idx_health_center_id` (`health_center_id`);

--
-- Indexes for table `predictions`
--
ALTER TABLE `predictions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `health_center_id` (`health_center_id`),
  ADD KEY `drug_id` (`drug_id`);

--
-- Indexes for table `reorders`
--
ALTER TABLE `reorders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `health_center_id` (`health_center_id`),
  ADD KEY `drug_id` (`drug_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_created_at` (`created_at`),
  ADD KEY `supplier_id` (`supplier_id`),
  ADD KEY `approved_by` (`approved_by`),
  ADD KEY `status` (`status`),
  ADD KEY `idx_supplier_id` (`supplier_id`),
  ADD KEY `idx_approved_by` (`approved_by`),
  ADD KEY `idx_created_by` (`created_by`);

--
-- Indexes for table `stock`
--
ALTER TABLE `stock`
  ADD PRIMARY KEY (`id`),
  ADD KEY `health_center_id` (`health_center_id`),
  ADD KEY `drug_id` (`drug_id`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `system_settings`
--
ALTER TABLE `system_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_verification_token` (`verification_token`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `drugs`
--
ALTER TABLE `drugs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `drug_usage`
--
ALTER TABLE `drug_usage`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `email_verifications`
--
ALTER TABLE `email_verifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `health_centers`
--
ALTER TABLE `health_centers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `patient_records`
--
ALTER TABLE `patient_records`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `predictions`
--
ALTER TABLE `predictions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `reorders`
--
ALTER TABLE `reorders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `stock`
--
ALTER TABLE `stock`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `system_settings`
--
ALTER TABLE `system_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
