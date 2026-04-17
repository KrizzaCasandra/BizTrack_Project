-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 12, 2026 at 01:30 PM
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
-- Database: `service_monitoring_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `admin_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(50) NOT NULL DEFAULT 'Admin',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`admin_id`, `name`, `email`, `password`, `role`, `created_at`) VALUES
(1, 'Dood', 'dood@gmail.com', '$2y$10$/VojpcVBwxQ/.JVus0OZ/u//.y2rwxw7JVGY60a6snpjcNbkJ9e92', 'Admin', '2026-04-01 16:30:34');

-- --------------------------------------------------------

--
-- Table structure for table `clients`
--

CREATE TABLE `clients` (
  `client_id` int(11) NOT NULL,
  `client_code` varchar(30) DEFAULT NULL,
  `business_type` varchar(30) NOT NULL DEFAULT 'laundry',
  `company_name` varchar(150) NOT NULL,
  `contact_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `clients`
--

INSERT INTO `clients` (`client_id`, `client_code`, `business_type`, `company_name`, `contact_name`, `email`, `phone`, `password`, `status`, `created_at`, `updated_at`) VALUES
(1, 'CL-LAUNDRY-0001', 'laundry', 'MyAsher', 'Marc', 'laundry.demo@biztrack.local', '0917-111-1111', '$2y$10$rzAkeZRuXo34daKmj6Y4KepCDLmLKo9YCptdDKsN8XOQcTMIlte3O', 'active', '2026-04-06 07:13:56', '2026-04-12 07:14:20'),
(2, 'CL-MILKTEA-0001', 'milktea', 'Bebang Milktea', 'KC', 'milktea.demo@biztrack.local', '0917-222-2222', '$2y$10$rzAkeZRuXo34daKmj6Y4KepCDLmLKo9YCptdDKsN8XOQcTMIlte3O', 'active', '2026-04-06 07:13:56', '2026-04-06 07:40:15'),
(3, NULL, 'laundry', 'Derfie\'s Business', 'Derfie', 'dumapiasalfredo@gmail.com', NULL, '', 'active', '2026-04-10 12:34:41', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `client_logos`
--

CREATE TABLE `client_logos` (
  `client_id` int(11) NOT NULL,
  `logo_path` varchar(255) NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `client_logos`
--

INSERT INTO `client_logos` (`client_id`, `logo_path`, `updated_at`) VALUES
(1, 'uploads/client-logos/client_1_1775978046.png', '2026-04-12 07:14:06');

-- --------------------------------------------------------

--
-- Stand-in structure for view `customers`
-- (See below for the actual view)
--
CREATE TABLE `customers` (
`id` int(11)
,`name` varchar(100)
,`email` varchar(100)
,`phone` varchar(20)
,`contact_number` varchar(20)
,`status` varchar(20)
);

-- --------------------------------------------------------

--
-- Table structure for table `customers_table`
--

CREATE TABLE `customers_table` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customers_table`
--

INSERT INTO `customers_table` (`id`, `name`, `username`, `password`, `phone`, `email`, `address`, `status`, `created_at`) VALUES
(13, 'Derfie', 'derfie207', '', NULL, 'dumapiasalfredo@gmail.com', NULL, 'active', '2026-04-05 09:16:39'),
(14, 'Juan', 'juan', '$2y$10$fG3Dr.J1Duxz8RavdoQCeeQpXzjR5lkMAX1yrTaX4Zc4mBS.nlT/2', '09367175432', 'juan@gmail.com', NULL, 'active', '2026-04-10 12:06:21'),
(15, 'Alfred', 'alfredrestidumapias', '$2y$10$3tMNAalir6on9.gl1hLyi./qmlvE1skxe12GTbVn2nQCeiSAtGWyW', '09092382121', 'alfred.resti.dumapias@gmail.com', NULL, 'active', '2026-04-12 06:54:05');

-- --------------------------------------------------------

--
-- Table structure for table `customer_profile_images`
--

CREATE TABLE `customer_profile_images` (
  `customer_id` int(11) NOT NULL,
  `image_path` varchar(255) NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer_profile_images`
--

INSERT INTO `customer_profile_images` (`customer_id`, `image_path`, `updated_at`) VALUES
(13, 'uploads/customer-profiles/customer_13_1775977909.png', '2026-04-12 07:11:49'),
(14, 'uploads/customer-profiles/customer_14_1775836356.jpg', '2026-04-10 15:52:36');

-- --------------------------------------------------------

--
-- Table structure for table `logs`
--

CREATE TABLE `logs` (
  `log_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `action` text NOT NULL,
  `log_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `notification_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'unread',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`notification_id`, `message`, `status`, `created_at`) VALUES
(1, 'New service request received from Derfie.', 'unread', '2026-04-01 02:20:00'),
(2, 'Tire Rotation request updated to In Progress.', 'read', '2026-03-30 07:00:00'),
(3, 'Staff supervisor approved the schedule change.', 'read', '2026-03-29 00:45:00'),
(4, 'Customer Miguel Santos cancelled a Laundry Wash request.', 'unread', '2026-03-26 09:00:00'),
(5, 'Inventory report is ready for review.', 'read', '2026-03-24 01:10:00');

-- --------------------------------------------------------

--
-- Stand-in structure for view `services`
-- (See below for the actual view)
--
CREATE TABLE `services` (
`id` int(11)
,`client_id` int(11)
,`service_name` varchar(100)
,`category` varchar(50)
,`price` decimal(10,2)
,`status` varchar(20)
,`created_at` timestamp
);

-- --------------------------------------------------------

--
-- Table structure for table `services_table`
--

CREATE TABLE `services_table` (
  `id` int(11) NOT NULL,
  `client_id` int(11) DEFAULT NULL,
  `service_name` varchar(100) NOT NULL,
  `category` varchar(50) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `services_table`
--

INSERT INTO `services_table` (`id`, `client_id`, `service_name`, `category`, `price`, `status`, `created_at`) VALUES
(6, 1, 'Express Wash', 'Laundry', 25.00, 'washing', '2026-04-06 07:32:03'),
(7, 1, 'Iron & Fold', 'Laundry', 35.00, 'drying', '2026-04-06 07:32:03'),
(8, 1, 'Dry Clean', 'Laundry', 45.00, 'folding', '2026-04-06 07:32:03'),
(9, 2, 'Milk Tea Classic', 'Beverage', 5.50, 'folding', '2026-04-06 07:32:03'),
(10, 2, 'Boba Milk Tea', 'Beverage', 6.50, 'ready', '2026-04-06 07:32:03'),
(11, 2, 'Brown Sugar Boba', 'Beverage', 7.00, 'drying', '2026-04-06 07:32:03'),
(12, 1, 'Dry Clean', 'Laundry', 45.00, 'ready', '2026-04-06 07:32:03'),
(13, 1, 'Dry Clean', 'Laundry', 45.00, 'ready', '2026-04-06 07:32:03');

-- --------------------------------------------------------

--
-- Table structure for table `service_requests`
--

CREATE TABLE `service_requests` (
  `id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  `assigned_staff_id` int(11) DEFAULT NULL,
  `staff_id` int(11) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Pending',
  `request_date` datetime NOT NULL DEFAULT current_timestamp(),
  `completion_date` datetime DEFAULT NULL,
  `progress_notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `id` int(11) NOT NULL,
  `client_id` int(11) NOT NULL,
  `full_name` varchar(120) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `job_title` varchar(80) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `last_login_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`id`, `client_id`, `full_name`, `email`, `password`, `job_title`, `status`, `last_login_at`, `created_at`, `updated_at`) VALUES
(8, 1, 'Buknoy', 'laundry.staff@biztrack.local', '$2y$10$rzAkeZRuXo34daKmj6Y4KepCDLmLKo9YCptdDKsN8XOQcTMIlte3O', 'Manager', 'active', NULL, '2026-04-06 07:22:06', '2026-04-12 07:02:44'),
(9, 2, 'Hubert', 'milktea.staff@biztrack.local', '$2y$10$rzAkeZRuXo34daKmj6Y4KepCDLmLKo9YCptdDKsN8XOQcTMIlte3O', 'Staff Member', 'active', NULL, '2026-04-06 07:22:06', '2026-04-06 08:05:18'),
(10, 1, 'Alfred', 'test@gmail.com', '$2y$10$R8L1tlJS.wCrkIKIXGA//OAze/VNr.NTbGAwKbn6meILp7s.8F.4i', 'Staff Member', 'active', NULL, '2026-04-06 07:58:56', '2026-04-10 07:47:59');

-- --------------------------------------------------------

--
-- Stand-in structure for view `staff_view`
-- (See below for the actual view)
--
CREATE TABLE `staff_view` (
);

-- --------------------------------------------------------

--
-- Structure for view `customers`
--
DROP TABLE IF EXISTS `customers`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `customers`  AS SELECT `customers_table`.`id` AS `id`, `customers_table`.`name` AS `name`, `customers_table`.`email` AS `email`, `customers_table`.`phone` AS `phone`, `customers_table`.`phone` AS `contact_number`, `customers_table`.`status` AS `status` FROM `customers_table` ;

-- --------------------------------------------------------

--
-- Structure for view `services`
--
DROP TABLE IF EXISTS `services`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `services`  AS SELECT `services_table`.`id` AS `id`, `services_table`.`client_id` AS `client_id`, `services_table`.`service_name` AS `service_name`, `services_table`.`category` AS `category`, `services_table`.`price` AS `price`, `services_table`.`status` AS `status`, `services_table`.`created_at` AS `created_at` FROM `services_table` ;

-- --------------------------------------------------------

--
-- Structure for view `staff_view`
--
DROP TABLE IF EXISTS `staff_view`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `staff_view`  AS SELECT `staff`.`id` AS `id`, `staff`.`username` AS `name`, `staff`.`email` AS `email`, `staff`.`role` AS `role`, `staff`.`status` AS `status`, `staff`.`password` AS `password` FROM `staff` ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`admin_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`client_id`),
  ADD UNIQUE KEY `uq_clients_email` (`email`),
  ADD UNIQUE KEY `uq_clients_client_code` (`client_code`),
  ADD KEY `idx_clients_status` (`status`);

--
-- Indexes for table `client_logos`
--
ALTER TABLE `client_logos`
  ADD PRIMARY KEY (`client_id`);

--
-- Indexes for table `customers_table`
--
ALTER TABLE `customers_table`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `customer_profile_images`
--
ALTER TABLE `customer_profile_images`
  ADD PRIMARY KEY (`customer_id`);

--
-- Indexes for table `logs`
--
ALTER TABLE `logs`
  ADD PRIMARY KEY (`log_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`notification_id`);

--
-- Indexes for table `services_table`
--
ALTER TABLE `services_table`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_services_table_client_id` (`client_id`);

--
-- Indexes for table `service_requests`
--
ALTER TABLE `service_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `service_id` (`service_id`),
  ADD KEY `assigned_staff_id` (`assigned_staff_id`),
  ADD KEY `staff_id` (`staff_id`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_staff_email` (`email`),
  ADD KEY `idx_staff_client_id` (`client_id`),
  ADD KEY `idx_staff_status` (`status`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `clients`
--
ALTER TABLE `clients`
  MODIFY `client_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `customers_table`
--
ALTER TABLE `customers_table`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `logs`
--
ALTER TABLE `logs`
  MODIFY `log_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `notification_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `services_table`
--
ALTER TABLE `services_table`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `service_requests`
--
ALTER TABLE `service_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `staff`
--
ALTER TABLE `staff`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `logs`
--
ALTER TABLE `logs`
  ADD CONSTRAINT `logs_user_fk` FOREIGN KEY (`user_id`) REFERENCES `staff` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `services_table`
--
ALTER TABLE `services_table`
  ADD CONSTRAINT `services_table_client_fk` FOREIGN KEY (`client_id`) REFERENCES `clients` (`client_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `service_requests`
--
ALTER TABLE `service_requests`
  ADD CONSTRAINT `service_requests_assigned_staff_fk` FOREIGN KEY (`assigned_staff_id`) REFERENCES `staff` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `service_requests_customer_fk` FOREIGN KEY (`customer_id`) REFERENCES `customers_table` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `service_requests_service_fk` FOREIGN KEY (`service_id`) REFERENCES `services_table` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `service_requests_staff_fk` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `staff`
--
ALTER TABLE `staff`
  ADD CONSTRAINT `staff_client_fk` FOREIGN KEY (`client_id`) REFERENCES `clients` (`client_id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
