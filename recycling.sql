-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 11, 2026 at 05:16 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `recycling`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ewastes`
--

CREATE TABLE `ewastes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `item_name` varchar(255) NOT NULL,
  `condition` varchar(255) NOT NULL DEFAULT 'working',
  `brand_name` varchar(255) NOT NULL,
  `model_no` varchar(255) NOT NULL,
  `address` text NOT NULL,
  `payment_method` varchar(100) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `employee_name` varchar(255) DEFAULT NULL,
  `tracking_link` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `pickup_date` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ewastes`
--

INSERT INTO `ewastes` (`id`, `user_id`, `item_name`, `condition`, `brand_name`, `model_no`, `address`, `payment_method`, `image`, `price`, `employee_name`, `tracking_link`, `status`, `pickup_date`, `created_at`, `updated_at`) VALUES
(1, 4, 'Smartphone', 'working', 'Apple', '16 pro', 'kutch', 'Cash', '1777101088.jpg', NULL, NULL, NULL, 'pending', NULL, '2026-04-25 01:41:28', '2026-04-25 01:41:28'),
(2, 6, 'Laptop', 'working', 'Dell', 'w2', 'rajkot', 'Cash', '1777115516.jpg', 1000.00, 'sahil', NULL, 'completed', '2026-04-25', '2026-04-25 05:41:56', '2026-04-25 05:57:09'),
(3, 7, 'Washing Machine', 'working', 'Whirlpool', 'w2', 'surendrangar', 'Cash', '1777116819.jpg', 2000.00, 'Rajesh kumar', NULL, 'accepted', '2026-04-26', '2026-04-25 06:03:39', '2026-04-25 06:04:38'),
(4, 8, 'Freeze', 'working', 'LG', 'l-98', 'surat', 'Cash', '1777125244.jpg', 5000.00, 'meet patel', NULL, 'completed', '2026-04-26', '2026-04-25 08:24:04', '2026-04-25 08:26:43'),
(5, 9, 'Freeze', 'working', 'LG', 'w2', 'amreli', 'Cash', '1777125901.jpg', 5000.00, 'meet patel', NULL, 'accepted', '2026-04-26', '2026-04-25 08:35:01', '2026-04-25 08:36:01'),
(6, 10, 'Laptop', 'working', 'Lanova', '29', 'ahmedabad', 'Cash', '1777127347.jpg', 2500.00, 'ankit', NULL, 'completed', '2026-04-27', '2026-04-25 08:59:07', '2026-04-25 09:02:25'),
(7, 11, 'Smartphone', 'working', 'Vivo', 'vivo v29', 'ahmedabad', 'Cash', '1777135948.jpg', 600.00, 'prince', NULL, 'completed', '2026-04-25', '2026-04-25 11:22:28', '2026-04-25 11:29:33'),
(8, 13, 'Laptop', 'working', 'Apple', 'l-98', 'rajkot', 'Cash', '1777192768.jpg', 4000.00, 'Rajesh kumar', NULL, 'completed', '2026-04-26', '2026-04-26 03:09:28', '2026-04-26 03:10:46'),
(9, 16, 'Washing Machine', 'dead', 'Samsung', 'w2', 'ahmedabad', 'Cash', '1777200695.jpg', 1000.00, 'Rajesh kumar', NULL, 'completed', '2026-04-26', '2026-04-26 05:21:35', '2026-04-26 05:23:57'),
(10, 17, 'Smartphone', 'dead', 'Apple', 's24', 'surat', 'Cash', '1777201040.jpg', NULL, NULL, NULL, 'pending', NULL, '2026-04-26 05:27:20', '2026-04-26 05:27:20'),
(11, 18, 'Television', 'dead', 'LG', 'LED', 'ahmedabad', 'Cash', '1777539542.jpg', NULL, NULL, NULL, 'pending', NULL, '2026-04-30 03:29:02', '2026-04-30 03:29:02'),
(12, 19, 'Freeze', 'dead', 'Whirlpool', 'w23', 'paldi', 'Cash', '1778171693.jpg', NULL, NULL, NULL, 'pending', NULL, '2026-05-07 11:04:53', '2026-05-07 11:04:53'),
(13, 20, 'Television', 'dead', 'LG', 'LED', 'vasna', 'Cash', '1778172236.jpg', 5000.00, 'meet patel', NULL, 'completed', '2026-05-07', '2026-05-07 11:13:56', '2026-05-07 11:15:24'),
(14, 21, 'Washing Machine', 'dead', 'Samsung', 's21', 'rajkot', 'Cash', '1778220597.jpg', 2000.00, 'sachin', NULL, 'completed', '2026-05-08', '2026-05-08 00:39:57', '2026-05-08 00:41:28'),
(15, 22, 'Freeze', 'dead', 'Whirlpool', 'd23', 'vasna', 'Cash', '1778221027.jpg', NULL, NULL, NULL, 'pending', NULL, '2026-05-08 00:47:07', '2026-05-08 00:47:07'),
(16, 24, 'Laptop', 'dead', 'Dell', 'd23', 'ahemdabad', 'Cash', '1778222637.jpg', 2000.00, 'meet patel', NULL, 'completed', '2026-05-08', '2026-05-08 01:13:57', '2026-05-08 01:15:41'),
(17, 27, 'Laptop', 'dead', 'Apple', 's22', 'ahemedabad', 'Cash', '1793125675.jpg', 2000.00, 'meet patel', NULL, 'accepted', '2026-10-30', '2026-10-27 12:57:55', '2026-10-27 13:13:32'),
(18, 29, 'Smartphone', 'dead', 'Samsung', 's22', 'ahemdabad', 'Cash', '1793607050.jpg', NULL, NULL, NULL, 'pending', NULL, '2026-11-02 02:40:50', '2026-11-02 02:40:50'),
(19, 30, 'Laptop', 'dead', 'Apple', 'a23', 'ahmedabad', 'Cash', '1795680525.jpg', NULL, NULL, NULL, 'pending', NULL, '2026-11-26 02:38:45', '2026-11-26 02:38:45');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_02_22_082034_create_ewaste_table', 1),
(5, '2026_02_23_190553_add_pickup_date_to_ewaste_table', 1),
(6, '2026_04_23_052930_add_wallet_to_users_table', 2),
(7, '2026_04_23_053158_create_wallet_transactions_table', 2),
(8, '2026_04_24_043651_create_notifications_table', 2),
(9, '2026_04_24_100055_add_profile_fields_to_users_table', 2),
(10, '2026_04_26_091334_add_condition_to_ewastes_table', 3);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `message` varchar(255) NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `message`, `is_read`, `created_at`, `updated_at`) VALUES
(1, 6, 'Request Completed', 1, '2026-04-25 05:57:09', '2026-04-25 05:57:38'),
(2, 7, 'Request Accepted', 1, '2026-04-25 06:04:38', '2026-04-25 06:05:00'),
(3, 8, 'Request Completed', 1, '2026-04-25 08:25:34', '2026-04-25 08:25:59'),
(4, 8, 'Request Completed', 0, '2026-04-25 08:26:43', '2026-04-25 08:26:43'),
(5, 9, 'Request Completed', 1, '2026-04-25 08:35:48', '2026-04-25 08:36:21'),
(6, 9, 'Request Accepted', 1, '2026-04-25 08:36:01', '2026-04-25 08:36:21'),
(7, 10, 'Request Accepted', 1, '2026-04-25 09:00:09', '2026-04-25 09:01:37'),
(8, 10, 'Request Accepted', 1, '2026-04-25 09:01:18', '2026-04-25 09:01:37'),
(9, 10, 'Request Completed', 1, '2026-04-25 09:02:25', '2026-04-25 09:02:44'),
(10, 11, 'Request Completed', 1, '2026-04-25 11:29:33', '2026-04-25 11:30:01'),
(11, 1, 'User Maulik Vegda e navo user Navin Makwana ne refer karyo chhe. Admin taraf thi 50 points credit thaya chhe.', 0, '2026-04-25 11:31:49', '2026-04-25 11:31:49'),
(12, 13, 'Request Completed. Receipt ID: 8', 1, '2026-04-26 03:10:47', '2026-04-26 03:11:13'),
(13, 16, 'Request Completed. Receipt ID: 9', 1, '2026-04-26 05:23:57', '2026-04-26 05:24:25'),
(14, 1, 'User Keyan Parmar e navo user Rajiv Chopra ne refer karyo chhe. Admin taraf thi 50 points credit thaya chhe.', 0, '2026-04-26 05:25:40', '2026-04-26 05:25:40'),
(15, 20, 'Request Completed. Receipt ID: 13', 1, '2026-05-07 11:15:24', '2026-05-07 11:16:21'),
(16, 21, 'Request Completed. Receipt ID: 14', 1, '2026-05-08 00:41:28', '2026-05-08 00:42:33'),
(17, 1, 'User Ruhi Sharma e navo user Aarohi Varma ne refer karyo chhe. Admin taraf thi 50 points credit thaya chhe.', 0, '2026-05-08 00:46:08', '2026-05-08 00:46:08'),
(18, 24, 'Request Completed. Receipt ID: 16', 1, '2026-05-08 01:15:41', '2026-05-08 01:16:08'),
(19, 27, 'Request Accepted', 0, '2026-10-27 13:13:32', '2026-10-27 13:13:32');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `mobile` varchar(255) NOT NULL,
  `address` text DEFAULT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'user',
  `password` varchar(255) NOT NULL,
  `wallet_balance` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total_co2_saved` decimal(10,2) NOT NULL DEFAULT 0.00,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `mobile`, `address`, `role`, `password`, `wallet_balance`, `total_co2_saved`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Aaryan', 'aaryu20@gmail.com', NULL, '8879654865', NULL, 'user', '$2y$12$bTGlubWMblbflq8fFFNkPOq6HktTUFqtMU9yYGpYZIjc7LCl/J.ES', 0.00, 0.00, NULL, '2026-04-24 07:40:20', '2026-04-24 07:40:20'),
(2, 'Rashvi Vegda', 'rashu23@gmail.com', NULL, '9876543215', NULL, 'user', '$2y$12$K49rOpt/ZTVOQazF.czyXesrPmCV9pINJuHXVFMQu38I3oZpHfpG.', 0.00, 0.00, NULL, '2026-04-24 07:45:46', '2026-04-24 07:45:46'),
(3, 'Rashvi Vegda', 'rashu22@gmail.com', NULL, '9876543218', NULL, 'user', '$2y$12$OXuQiwltm5fCqINt1ef1r.NbmM1frA9.tikZc/KEQaC4GMXRRA92i', 0.00, 0.00, NULL, '2026-04-24 07:46:38', '2026-04-24 07:46:38'),
(4, 'Sachin Makwana', 'sachinmakwana1908@gmail.com', NULL, '8469942425', NULL, 'admin', '$2y$12$j4RxBYENbe4VdIG5RexyF.WHNXBbAEyDCo.3tMxp8lfJvcwxio.y.', 0.00, 0.00, NULL, '2026-04-25 00:39:04', '2026-04-25 00:39:04'),
(5, 'Kahani Makwana', 'kahu23@gmail.com', NULL, '6549873215', NULL, 'user', '$2y$12$/w1cyg1w6VcXA2EuRe3EpeRLF3L2OywF60oQNHi5AbAHjBbLXQ2ye', 0.00, 0.00, NULL, '2026-04-25 01:12:25', '2026-04-25 01:12:25'),
(6, 'Aaryan Makwana', 'aaryu24@gmail.com', NULL, '6549873217', NULL, 'user', '$2y$12$aR/PuijYlwJg9vHb4n1Jp.ZGO3dc/xSTcQvej8Eite7dXrsC/xETO', 1000.00, 0.00, NULL, '2026-04-25 05:41:09', '2026-04-25 05:57:09'),
(7, 'Nishika parmar', 'nishika800@gmail.com', NULL, '8879654887', NULL, 'user', '$2y$12$Fl6OPxzQBaVkFWWFTbb8vu0ECAYeEF.ITrlpfUuNe4wr.R7.k4cVW', 0.00, 0.00, NULL, '2026-04-25 06:03:04', '2026-04-25 06:03:04'),
(8, 'Dhara ugharejiya', 'dharu19@gmail.com', NULL, '9469942425', NULL, 'user', '$2y$12$QOnQL56Zb6MdIcYAOKr9/O1VaDm9C35AjGlnigR4tllMNxj7o3RI6', 6000.00, 0.00, NULL, '2026-04-25 08:23:19', '2026-04-25 08:25:34'),
(9, 'sahil patel', 'sahu28@gmail.com', NULL, '6353216231', NULL, 'user', '$2y$12$G7NCb1bX0EpF0cnEyTCJrujQOkMWe8vWhp.q/mdEI9qMCrmG30xiW', 5000.00, 0.00, NULL, '2026-04-25 08:33:58', '2026-04-25 08:35:48'),
(10, 'Nayra Maheta', 'nayu78@gmail.com', NULL, '9816158012', NULL, 'user', '$2y$12$Kwr2MMcGi3X/jXCOzCYA1ed4ABzNvKAaxzBesWxyx9lMYSlIfDxXC', 2500.00, 0.00, NULL, '2026-04-25 08:58:07', '2026-04-25 09:02:25'),
(11, 'Maulik Vegda', 'mayuvegda89@gmail.com', NULL, '9816158015', NULL, 'user', '$2y$12$km7bWRoxViFPN05GFobUaOmIK/Mjp70Jg6QZaOg5nBbJIaZxIvaOy', 650.00, 0.00, NULL, '2026-04-25 11:21:37', '2026-04-25 11:31:49'),
(12, 'Navin Makwana', 'navin11@gmail.com', NULL, '9456251435', NULL, 'user', '$2y$12$gpKvlngFvAkp34ThH/L.Se.OWhxK.Lk8xZ.QBDevRV1dbvee7QWVa', 0.00, 0.00, NULL, '2026-04-25 11:31:49', '2026-04-25 11:31:49'),
(13, 'Mihir Solanki', 'mihir20@gmail.com', NULL, '8469942428', NULL, 'user', '$2y$12$apTScVTOIsCXMIbM7DH6Ru2TevDIjSDu4mlSEPzGb3hVq0Ho3HAtO', 4000.00, 0.00, NULL, '2026-04-26 03:08:54', '2026-04-26 03:10:46'),
(14, 'Mihika Sharma', 'mihika29@gmail.com', NULL, '9942425564', NULL, 'user', '$2y$12$7PhGMKRsMUbEu7pK9HXhVO77f3oY6kCHxv/h5.RqzNJnPxFNym5Ka', 0.00, 0.00, NULL, '2026-04-26 03:48:38', '2026-04-26 03:48:38'),
(15, 'Aaysha Varma', 'aayu34@gmail.com', NULL, '9469952425', NULL, 'user', '$2y$12$L4SQjpH8YNA8JexF1etVseVHc2ro.7mA9gGF/46X5hL..6fc58eGa', 0.00, 0.00, NULL, '2026-04-26 04:53:05', '2026-04-26 04:53:05'),
(16, 'Keyan Parmar', 'keyu08@gmail.com', NULL, '6547893215', NULL, 'user', '$2y$12$WOOorMyynPEVoBkitKmVku.fTHokE9/gkIJqWmkIIGQ.fPDwx.LRW', 1050.00, 0.00, NULL, '2026-04-26 05:19:13', '2026-04-26 05:25:40'),
(17, 'Rajiv Chopra', 'raju37@gmail.com', NULL, '6547893218', NULL, 'user', '$2y$12$1NQnIPfDtg.kZ26fFfVwK.5l7vlSOANKKqAqtKxSvFKBmTy88NPFG', 0.00, 0.00, NULL, '2026-04-26 05:25:40', '2026-04-26 05:25:40'),
(18, 'Zinaxi Sharma', 'zinu23@gmail.com', NULL, '9746994242', NULL, 'user', '$2y$12$SEG.7Iyxl3U8m0nivsIFYeeZBpkjToFC6qeRjFqhaO31sHhJJ7tX2', 0.00, 0.00, NULL, '2026-04-30 03:22:52', '2026-04-30 03:22:52'),
(19, 'Aaryan parmar', 'aaru24@gmail.com', NULL, '9664610772', NULL, 'user', '$2y$12$1eq2YV1fjygtUt6ySNzZV.flI7qa84FXO1tB7WP5ELInEXhflF0Li', 0.00, 0.00, NULL, '2026-05-07 11:03:57', '2026-05-07 11:03:57'),
(20, 'rajesh', 'raju38@gmail.com', NULL, '6547893245', NULL, 'user', '$2y$12$G/AcTOHDA3UbOwjCT7giA.jV7rcvt4DuYC1V381IU0mdIbHwM89lm', 5000.00, 0.00, NULL, '2026-05-07 11:12:56', '2026-05-07 11:15:24'),
(21, 'Ruhi Sharma', 'ruhi19@gmail.com', NULL, '9876543245', NULL, 'user', '$2y$12$CuYQAHTvKVBFXIqNShciluZDs3QcoaJoU0VdFacWx181vUqZ8.0Su', 2050.00, 0.00, NULL, '2026-05-08 00:38:37', '2026-05-08 00:46:08'),
(22, 'Aarohi Varma', 'aaru78@gmail.com', NULL, '6353216235', NULL, 'user', '$2y$12$n8ZzH2/jcNQ92UJ5JubLleojBPKsxn1kXZ41hLx/xaBLABK566VJu', 0.00, 0.00, NULL, '2026-05-08 00:46:08', '2026-05-08 00:46:08'),
(23, 'Aaru', 'aaru@gmail.com', NULL, '6543217895', NULL, 'user', '$2y$12$anQIQ.9Yvcylsu6OZfWv/ODEghN2UMLslQkV08GNAiTnoG7xmfZbe', 0.00, 0.00, NULL, '2026-05-08 01:10:40', '2026-05-08 01:10:40'),
(24, 'Aaru', 'aaru2@gmail.com', NULL, '4561237895', NULL, 'user', '$2y$12$DHNXDO5IxPyE8rTW7BEZie41Xeht/tlLsuD4o72nytqTUGKAt.4xi', 2000.00, 0.00, NULL, '2026-05-08 01:11:06', '2026-05-08 01:15:41'),
(25, 'jignasha prajapati', 'jig23@gmail.com', NULL, '6543219885', NULL, 'user', '$2y$12$MampiTEn88hebwhg1VctLeUF83i6nOSUQmI0DcWVBfhCpVCvuygQu', 0.00, 0.00, NULL, '2026-07-25 10:03:27', '2026-07-25 10:03:27'),
(26, 'rashi', 'rashi@34gmail.com', NULL, '9687564125', NULL, 'user', '$2y$12$oLkSn2y.LyxzRoEZqzUPO.lXuDOXFguwEi3EfjqJeg09KFvyLVrai', 0.00, 0.00, NULL, '2026-10-27 01:22:01', '2026-10-27 01:22:01'),
(27, 'darshu', 'darshu34@gmail.com', NULL, '9876544521', NULL, 'user', '$2y$12$ar/jQ.ORotUd4s1iKqf6UOtBvF29PYJWDXMH/wG/TiGo1RyIcYIwe', 0.00, 0.00, NULL, '2026-10-27 12:47:02', '2026-10-27 12:47:02'),
(28, 'Roshani Makwana', 'roshanimakwana@gmail.com', NULL, '9016158012', NULL, 'user', '$2y$12$iultUQdM9MdnXyzNALPZI.gtF7mJEAoM/solMmBzQZP8JKRkjx8Ni', 0.00, 0.00, NULL, '2026-11-02 02:37:45', '2026-11-02 02:37:45'),
(29, 'rohini', 'rohi@gmail.com', NULL, '9016158014', NULL, 'user', '$2y$12$3.XxVQCcD64a8FBrY.ii.O1jQFEo4vIiJoPWle6VDD8Cb1u4JgDJa', 0.00, 0.00, NULL, '2026-11-02 02:38:51', '2026-11-02 02:38:51'),
(30, 'roshani', 'sachinmakwana198@gmail.com', NULL, '5698742445', NULL, 'user', '$2y$12$mfjI1r.n4AZHKDbe1nw2GOBAq0lA6wGjC/QgjLkIH8Q5khhJMglR6', 0.00, 0.00, NULL, '2026-11-26 02:37:30', '2026-11-26 02:37:30');

-- --------------------------------------------------------

--
-- Table structure for table `wallet_transactions`
--

CREATE TABLE `wallet_transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `type` varchar(255) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `wallet_transactions`
--

INSERT INTO `wallet_transactions` (`id`, `user_id`, `amount`, `type`, `description`, `created_at`, `updated_at`) VALUES
(1, 6, 1000.00, 'credit', 'Reward for recycling Laptop', '2026-04-25 05:57:09', '2026-04-25 05:57:09'),
(2, 8, 6000.00, 'credit', 'Reward for recycling Freeze', '2026-04-25 08:25:34', '2026-04-25 08:25:34'),
(3, 9, 5000.00, 'credit', 'Reward for recycling Freeze', '2026-04-25 08:35:48', '2026-04-25 08:35:48'),
(4, 10, 2500.00, 'credit', 'Reward for recycling Laptop', '2026-04-25 09:02:25', '2026-04-25 09:02:25'),
(5, 11, 600.00, 'credit', 'Reward for recycling Smartphone', '2026-04-25 11:29:33', '2026-04-25 11:29:33'),
(6, 11, 50.00, 'credit', 'Referral Bonus: Joined Navin Makwana', '2026-04-25 11:31:49', '2026-04-25 11:31:49'),
(7, 13, 4000.00, 'credit', 'Reward for recycling Laptop', '2026-04-26 03:10:47', '2026-04-26 03:10:47'),
(8, 16, 50.00, 'credit', 'Referral Bonus: Joined Rajiv Chopra', '2026-04-26 05:25:40', '2026-04-26 05:25:40'),
(9, 21, 50.00, 'credit', 'Referral Bonus: Joined Aarohi Varma', '2026-05-08 00:46:08', '2026-05-08 00:46:08');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `ewastes`
--
ALTER TABLE `ewastes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ewastes_user_id_foreign` (`user_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_user_id_foreign` (`user_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_mobile_unique` (`mobile`);

--
-- Indexes for table `wallet_transactions`
--
ALTER TABLE `wallet_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `wallet_transactions_user_id_foreign` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `ewastes`
--
ALTER TABLE `ewastes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `wallet_transactions`
--
ALTER TABLE `wallet_transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `ewastes`
--
ALTER TABLE `ewastes`
  ADD CONSTRAINT `ewastes_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `wallet_transactions`
--
ALTER TABLE `wallet_transactions`
  ADD CONSTRAINT `wallet_transactions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
