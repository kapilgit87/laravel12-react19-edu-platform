-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 19, 2026 at 09:07 AM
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
-- Database: `api`
--

-- --------------------------------------------------------

--
-- Table structure for table `abouts`
--

CREATE TABLE `abouts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `heading` varchar(255) NOT NULL,
  `paragraph` longtext NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `abouts`
--

INSERT INTO `abouts` (`id`, `heading`, `paragraph`, `image`, `created_at`, `updated_at`) VALUES
(1, 'Our Mission', 'At LearnHub, we believe education should be accessible, affordable, and impactful. Our platform offers expertly crafted online courses to help learners achieve their goals.\r\n\r\nWhether you want to upgrade your tech skills, learn business strategies, or explore creative fields — we provide practical knowledge with real-world applications.', 'about/1771420225_photo-1523240795612-9a054b0db644.jpg', '2026-02-18 07:18:13', '2026-02-18 07:40:25');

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
-- Table structure for table `contents`
--

CREATE TABLE `contents` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `heading` varchar(255) NOT NULL,
  `paragraph` text NOT NULL,
  `image` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contents`
--

INSERT INTO `contents` (`id`, `heading`, `paragraph`, `image`, `created_at`, `updated_at`) VALUES
(4, 'Upgrade Your Skills With Online Courses', 'Learn from industry experts and grow your career with practical, real-world knowledge', 'content/1771485233_upgrade.jpg', '2026-02-19 01:34:50', '2026-02-19 01:43:53');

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
(4, '2025_11_27_070315_create_personal_access_tokens_table', 2),
(5, '2026_02_11_063453_create_personal_access_tokens_table', 3),
(6, '2026_02_14_053809_create_contents', 3),
(7, '2026_02_14_083127_create_pcourses', 4),
(8, '2026_02_18_115932_create_abouts_table', 5);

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
-- Table structure for table `pcourses`
--

CREATE TABLE `pcourses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `heading` varchar(255) NOT NULL,
  `paragraph` text NOT NULL,
  `image` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `price` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pcourses`
--

INSERT INTO `pcourses` (`id`, `heading`, `paragraph`, `image`, `created_at`, `updated_at`, `price`) VALUES
(4, 'Graphic design', 'Create stunning designs using modern tools.', 'course/1771059009_4.jpg', '2026-02-14 03:20:09', '2026-02-14 03:20:09', 599),
(5, 'Web Devlopement', 'Learn Html Css javascript php Mysql Laravel.', 'course/1771059055_5.jpg', '2026-02-14 03:20:55', '2026-02-14 03:20:55', 999),
(6, 'Digital Marketing', 'Create stunning designs using modern tools.', 'course/1771059087_c.jpg', '2026-02-14 03:21:27', '2026-02-14 03:21:27', 999);

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 9, 'abc', '04fae294a143b85ff13ee5c844a39da0c96b5aeb78254830ef45e3f92d8e57a4', '[\"*\"]', NULL, NULL, '2026-02-14 03:55:26', '2026-02-14 03:55:26'),
(2, 'App\\Models\\User', 13, 'abc', 'fcc4fe8cc61526bc25a4a6d02659976a456a66f6aa9583372c75610d033381cf', '[\"*\"]', NULL, NULL, '2026-02-18 05:23:43', '2026-02-18 05:23:43'),
(3, 'App\\Models\\User', 13, 'abc', '73b81cfc25cdbe4675c56f34eaefefa9f3d66deac75103b348cc9dd0731fdabe', '[\"*\"]', NULL, NULL, '2026-02-18 05:24:01', '2026-02-18 05:24:01'),
(4, 'App\\Models\\User', 13, 'abc', '5ce6103dffb0dc369a6519ba94c67af079d2acb9ce27f19351ab612f24c562ac', '[\"*\"]', NULL, NULL, '2026-02-18 05:24:02', '2026-02-18 05:24:02'),
(5, 'App\\Models\\User', 13, 'abc', '989243ec75445c59112692b4f3b3a78835636731020314586f78bb053f119b20', '[\"*\"]', NULL, NULL, '2026-02-18 05:35:21', '2026-02-18 05:35:21'),
(6, 'App\\Models\\User', 13, 'abc', '63a5b8035684e038101ed29d48a6bee6ae00754305a7d225c78c07cfb8ac6dd8', '[\"*\"]', NULL, NULL, '2026-02-18 05:35:34', '2026-02-18 05:35:34'),
(7, 'App\\Models\\User', 13, 'abc', '9308653ea6cda24da023610100ae6cc4c0a9511a87f636adaac7ea7169c45121', '[\"*\"]', NULL, NULL, '2026-02-18 05:35:41', '2026-02-18 05:35:41'),
(8, 'App\\Models\\User', 13, 'abc', '268810ff6ead6dc701ff0aad34a7ee5a1d874e402c66fd4321fcc0d5a9fabb8e', '[\"*\"]', NULL, NULL, '2026-02-18 05:35:59', '2026-02-18 05:35:59'),
(9, 'App\\Models\\User', 10, 'abc', 'be0546050f2f94e098548dfb5b6b9269edf9ade4811bd9a1635ecca0362f835b', '[\"*\"]', NULL, NULL, '2026-02-18 05:37:48', '2026-02-18 05:37:48'),
(10, 'App\\Models\\User', 13, 'abc', '639bce09f14f5272132ef4da571230952b8be779bcd7db0b99725bbf3fcaac22', '[\"*\"]', NULL, NULL, '2026-02-18 05:39:32', '2026-02-18 05:39:32'),
(11, 'App\\Models\\User', 13, 'abc', 'c89cc2442ffc3309c0d16d2ef98ee28b9de69084f491c39fd33786f3a86ec2ae', '[\"*\"]', NULL, NULL, '2026-02-18 05:39:51', '2026-02-18 05:39:51'),
(12, 'App\\Models\\User', 13, 'abc', '7647a257ae88003cda95644a86f5eb018edf26422a4ed55d9a84ae36f7483a5d', '[\"*\"]', NULL, NULL, '2026-02-18 05:41:41', '2026-02-18 05:41:41'),
(13, 'App\\Models\\User', 8, 'abc', 'adc5055ad42001fa81569f1d66b56aaffdd956c2f67263f1377578512ee4df57', '[\"*\"]', NULL, NULL, '2026-02-18 05:42:05', '2026-02-18 05:42:05'),
(14, 'App\\Models\\User', 15, 'abc', 'e02e955b50f0d7bbbdb4630d9a74446d17f91231c5a7414ed1dd39e8be02c51e', '[\"*\"]', NULL, NULL, '2026-02-18 05:55:47', '2026-02-18 05:55:47'),
(15, 'App\\Models\\User', 13, 'abc', '06f1070821e0de77ce558aaba1d35551bba4f88ac88db8b4f3a1dc78339d1501', '[\"*\"]', NULL, NULL, '2026-02-18 05:57:31', '2026-02-18 05:57:31'),
(16, 'App\\Models\\User', 13, 'abc', '80855ea7895f3e0c5e0968f944987544baac2511ebb4c48df912b32d366096b7', '[\"*\"]', NULL, NULL, '2026-02-18 05:58:36', '2026-02-18 05:58:36'),
(17, 'App\\Models\\User', 13, 'abc', '9f24f0c3bd4c1d488669fe4d837249ed52308230ae89914fcb9098584786544d', '[\"*\"]', NULL, NULL, '2026-02-18 07:03:14', '2026-02-18 07:03:14'),
(18, 'App\\Models\\User', 13, 'abc', '8ddf5c27393b69becd930993a2a4311b44d2ad68627d476d508c64de257ab4fc', '[\"*\"]', NULL, NULL, '2026-02-18 07:38:15', '2026-02-18 07:38:15'),
(19, 'App\\Models\\User', 13, 'abc', '7042423bfaac6cb8e42f36eeb6be85f7e024bcb1f21f825a9548272e75813746', '[\"*\"]', NULL, NULL, '2026-02-18 07:39:50', '2026-02-18 07:39:50'),
(20, 'App\\Models\\User', 13, 'abc', 'daf5d4716f3639af6fc670aea8428907e899ae3fbff733fcd339704cd14494b5', '[\"*\"]', NULL, NULL, '2026-02-19 01:05:43', '2026-02-19 01:05:43'),
(21, 'App\\Models\\User', 13, 'abc', 'd9e673bb8ef4e666c8341ca57b55950ec6e91b4d24940d7fd9b427cdbada67a8', '[\"*\"]', NULL, NULL, '2026-02-19 01:05:46', '2026-02-19 01:05:46'),
(22, 'App\\Models\\User', 13, 'abc', '94d3af8f2d53dc34feebb00d01639593e605bfdb428271764236c66b82f84fa6', '[\"*\"]', NULL, NULL, '2026-02-19 01:05:47', '2026-02-19 01:05:47'),
(23, 'App\\Models\\User', 13, 'abc', 'bc23fab3602c90c82591ca4ad758f02a91cdfc8a4c3cba0457bc98864c4cb9b3', '[\"*\"]', NULL, NULL, '2026-02-19 01:36:22', '2026-02-19 01:36:22'),
(24, 'App\\Models\\User', 13, 'abc', '480638313efdc0db69779853ee2a3cb1fb7701263e4f9a1ffa9c03b9dd6f38d6', '[\"*\"]', NULL, NULL, '2026-02-19 01:38:34', '2026-02-19 01:38:34'),
(25, 'App\\Models\\User', 13, 'abc', 'd8706984710b924668751487f3783e234d3777da8c04eb1697723cf9ae59d4fc', '[\"*\"]', NULL, NULL, '2026-02-19 01:38:36', '2026-02-19 01:38:36'),
(26, 'App\\Models\\User', 13, 'abc', '77d520165e373777ec72409e24a0929847eaf765084ff6dc6f2d6d7f885b68c9', '[\"*\"]', NULL, NULL, '2026-02-19 01:53:38', '2026-02-19 01:53:38'),
(27, 'App\\Models\\User', 13, 'abc', '863db0c33df89c4981bb485f5c7547ce9a4ef263fcfda75fd75dbb39e34b71eb', '[\"*\"]', NULL, NULL, '2026-02-19 01:57:34', '2026-02-19 01:57:34'),
(28, 'App\\Models\\User', 13, 'abc', 'cce1bf8c7b00a10afc05086f1a0c08817c7b25b59fd3770e9bd96930a1309b3d', '[\"*\"]', NULL, NULL, '2026-02-19 01:59:08', '2026-02-19 01:59:08'),
(29, 'App\\Models\\User', 13, 'abc', 'dc623b8a7bb27fe83bc69ce32744809d36ee3638ccf0a2169edeeccdaeaa4553', '[\"*\"]', NULL, NULL, '2026-02-19 02:01:24', '2026-02-19 02:01:24'),
(30, 'App\\Models\\User', 13, 'abc', 'dd370e15252cf0f34e8f602dbb35dc5b461e324b12ac4a7d7a2032fa6bf883ed', '[\"*\"]', NULL, NULL, '2026-02-19 02:01:54', '2026-02-19 02:01:54'),
(31, 'App\\Models\\User', 20, 'abc', 'e12bd8e8cfce4dfd5eb54085a779d25bb1025a44a601c29e4c0005ce2a9f4989', '[\"*\"]', NULL, NULL, '2026-02-19 02:32:45', '2026-02-19 02:32:45'),
(32, 'App\\Models\\User', 21, 'abc', '56c935ae3736171520790b7975eafe26064924199453c635d0d1477a694b2b00', '[\"*\"]', NULL, NULL, '2026-02-19 02:35:47', '2026-02-19 02:35:47');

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

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('7S8jaK7hzMbwmH1vn8aPvGSlnAqat2fB7ntRV2N4', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiamdiN01ic0pTT2RMaElSWE5FeG1GRGtvMjlxRVNKaXRxTld0WU85ZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1764307949),
('cT7emFUGBBkFitrQmalDxurDfLmhSGDXtjAIXCxD', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVjFpU1FDTDdkTzBaTVhuVEswcGZUUklDQWRoajlZWEkzaGxXZGRjaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1764570099),
('gQOLAQwn1yFJ2eFrS3IudIIcfIEt3LaUj1VSkUNs', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTHJUaHF3eTFZTlZUZkxZUUZ3ZktyZ0c2RlBQdEo1bjRwRE1heFhyVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1764397168),
('hm7MUz35hzXQg4hplMpHfDU54uBp6SRaLuERZwhk', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaThCQkZSdWU5NFI0THgwUldCMHM4VHpCVjJudHNaNFlGYkFQNDlVUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9yZWdpc3RlciI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1765371085),
('SP3oGgLghtfLW1AjUhfYrVteUHPpxRGNVYvyNg5S', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWER4YlhhUm1lZlBiM2ZjekY0Nm50UHpYeDFNUTFSYVI1ZWdaZFB3NCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjY6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC92aWV3IjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1764315280),
('vBLrePHN7WXEcXGQyC3zSV9cr892UUKMVtG7YWIh', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU3NNSDI1VTRja1lLY1BFSkExcjdoR3RCa2tKQzlZckRwV3BsUHBkSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1764675174);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(21, 'mohit', 'mohit@gmail.com', NULL, '$2y$12$kidliW1s1e/tq3RdUehQj.UJ73AyCKkQyKkQN7T8JhU0mNLcrZ1re', NULL, '2026-02-19 02:35:47', '2026-02-19 02:35:47');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `abouts`
--
ALTER TABLE `abouts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `contents`
--
ALTER TABLE `contents`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `pcourses`
--
ALTER TABLE `pcourses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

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
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `abouts`
--
ALTER TABLE `abouts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `contents`
--
ALTER TABLE `contents`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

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
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `pcourses`
--
ALTER TABLE `pcourses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
