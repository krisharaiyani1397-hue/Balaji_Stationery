CREATE DATABASE IF NOT EXISTS balaji_stationery CHARACTER SET utf8mb4;
USE balaji_stationery;
-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 15, 2026 at 06:45 AM
-- Server version: 10.11.19-MariaDB
-- PHP Version: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `balaji_stationery`
--

-- --------------------------------------------------------

--
-- Table structure for table `addresses`
--

CREATE TABLE `addresses` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `address` text NOT NULL,
  `city` varchar(60) NOT NULL,
  `state` varchar(60) NOT NULL,
  `pin_code` char(6) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `username`, `password_hash`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'pbkdf2:sha256:600000$49ccb37dc0d1e76e$148f3b282f962709566b131a25071443a0101080573e84d4db8aa1b8bf7d198c', '2026-12-11 05:49:39', '2026-12-11 05:49:39');

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`id`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 11, '2026-12-11 05:52:49', '2026-12-11 05:52:49');

-- --------------------------------------------------------

--
-- Table structure for table `cart_items`
--

CREATE TABLE `cart_items` (
  `cart_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart_items`
--

INSERT INTO `cart_items` (`cart_id`, `product_id`, `quantity`, `created_at`, `updated_at`) VALUES
(1, 59, 1, '2026-12-14 05:56:53', '2026-12-14 05:56:53');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(80) NOT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `description`, `image`, `created_at`, `updated_at`) VALUES
(1, 'Pens & Writing', 'Explore our Pens & Writing collection.', 'c1.jpg', '2026-12-11 05:49:39', '2026-12-11 06:12:47'),
(2, 'Notebooks & Diaries', 'Explore our Notebooks & Diaries collection.', 'c2.jpg', '2026-12-11 05:49:39', '2026-12-11 06:12:49'),
(3, 'Art & Craft', 'Explore our Art & Craft collection.', 'c3.jpg', '2026-12-11 05:49:39', '2026-12-11 06:12:52'),
(4, 'School Stationery', 'Explore our School Stationery collection.', 'c4.jpg', '2026-12-11 05:49:39', '2026-12-11 06:12:54'),
(5, 'Office Supplies', 'Explore our Office Supplies collection.', 'c5.jpg', '2026-12-11 05:49:39', '2026-12-11 06:12:57'),
(6, 'Paper Products', 'Explore our Paper Products collection.', 'c6.jpg', '2026-12-11 05:49:39', '2026-12-11 06:13:00'),
(7, 'Files & Folders', 'Explore our Files & Folders collection.', 'c7.jpg', '2026-12-11 05:49:39', '2026-12-11 06:13:07'),
(8, 'Geometry Instruments', 'Explore our Geometry Instruments collection.', 'c8.jpg', '2026-12-11 05:49:39', '2026-12-11 06:13:11'),
(9, 'Colors & Painting', 'Explore our Colors & Painting collection.', 'c9.jpg', '2026-12-11 05:49:39', '2026-12-11 06:13:18'),
(10, 'Other Stationery', 'Explore our Other Stationery collection.', 'c10.png', '2026-12-11 05:49:39', '2026-12-11 06:13:21');

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(120) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `subject` varchar(150) NOT NULL,
  `message` text NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact_messages`
--

INSERT INTO `contact_messages` (`id`, `name`, `email`, `phone`, `subject`, `message`, `is_read`, `created_at`, `updated_at`) VALUES
(1, 'Aarav', 'aarav@example.com', '9000000000', 'Bulk order', 'Demo message about bulk order.', 0, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(2, 'Priya', 'priya@example.com', '9000000000', 'Delivery time', 'Demo message about delivery time.', 0, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(3, 'Rohan', 'rohan@example.com', '9000000000', 'School kit', 'Demo message about school kit.', 0, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(4, 'Sneha', 'sneha@example.com', '9000000000', 'Return help', 'Demo message about return help.', 0, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(5, 'Kabir', 'kabir@example.com', '9000000000', 'Stock enquiry', 'Demo message about stock enquiry.', 0, '2026-12-11 05:49:40', '2026-12-11 05:49:40');

-- --------------------------------------------------------

--
-- Table structure for table `newsletter_subscribers`
--

CREATE TABLE `newsletter_subscribers` (
  `id` int(11) NOT NULL,
  `email` varchar(120) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `newsletter_subscribers`
--

INSERT INTO `newsletter_subscribers` (`id`, `email`, `created_at`, `updated_at`) VALUES
(1, 'aarav@example.com', '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(2, 'priya@example.com', '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(3, 'rohan@example.com', '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(4, 'sneha@example.com', '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(5, 'kabir@example.com', '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(6, 'isha@example.com', '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(7, 'dev@example.com', '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(8, 'meera@example.com', '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(9, 'arjun@example.com', '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(10, 'nisha@example.com', '2026-12-11 05:49:40', '2026-12-11 05:49:40');

-- --------------------------------------------------------

--
-- Table structure for table `offers`
--

CREATE TABLE `offers` (
  `id` int(11) NOT NULL,
  `title` varchar(120) NOT NULL,
  `discount_percent` int(11) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `offers`
--

INSERT INTO `offers` (`id`, `title`, `discount_percent`, `start_date`, `end_date`, `created_at`, `updated_at`) VALUES
(1, 'Writing Week', 10, '2026-12-01', '2027-03-31', '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(2, 'Notebook Fest', 15, '2026-12-01', '2027-03-31', '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(3, 'Craft Carnival', 20, '2026-12-01', '2027-03-31', '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(4, 'Geometry Deals', 10, '2026-12-01', '2027-03-31', '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(5, 'Colour Splash', 25, '2026-12-01', '2027-03-31', '2026-12-11 05:49:40', '2026-12-11 05:49:40');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `customer_name` varchar(100) NOT NULL,
  `email` varchar(120) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `address` text NOT NULL,
  `city` varchar(60) NOT NULL,
  `state` varchar(60) NOT NULL,
  `pin_code` char(6) NOT NULL,
  `payment_method` varchar(30) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `status` enum('Pending','Confirmed','Processing','Shipped','Delivered','Cancelled') NOT NULL DEFAULT 'Pending',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `customer_name`, `email`, `phone`, `address`, `city`, `state`, `pin_code`, `payment_method`, `total_amount`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 'Aarav Demo', 'aarav@example.com', '9000000001', '1 Sample Street', 'Rajkot', 'Gujarat', '360001', 'COD', 594.00, 'Confirmed', '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(2, 2, 'Priya Demo', 'priya@example.com', '9000000002', '2 Sample Street', 'Rajkot', 'Gujarat', '360001', 'COD', 176.00, 'Processing', '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(3, 3, 'Rohan Demo', 'rohan@example.com', '9000000003', '3 Sample Street', 'Rajkot', 'Gujarat', '360001', 'COD', 69.00, 'Shipped', '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(4, 4, 'Sneha Demo', 'sneha@example.com', '9000000004', '4 Sample Street', 'Rajkot', 'Gujarat', '360001', 'COD', 174.00, 'Delivered', '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(5, 5, 'Kabir Demo', 'kabir@example.com', '9000000005', '5 Sample Street', 'Rajkot', 'Gujarat', '360001', 'COD', 222.00, 'Pending', '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(6, 6, 'Isha Demo', 'isha@example.com', '9000000006', '6 Sample Street', 'Rajkot', 'Gujarat', '360001', 'COD', 234.50, 'Confirmed', '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(7, 7, 'Dev Demo', 'dev@example.com', '9000000007', '7 Sample Street', 'Rajkot', 'Gujarat', '360001', 'COD', 419.00, 'Processing', '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(8, 8, 'Meera Demo', 'meera@example.com', '9000000008', '8 Sample Street', 'Rajkot', 'Gujarat', '360001', 'COD', 534.00, 'Shipped', '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(9, 9, 'Arjun Demo', 'arjun@example.com', '9000000009', '9 Sample Street', 'Rajkot', 'Gujarat', '360001', 'COD', 348.00, 'Delivered', '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(10, 10, 'Nisha Demo', 'nisha@example.com', '9000000010', '10 Sample Street', 'Rajkot', 'Gujarat', '360001', 'COD', 301.00, 'Pending', '2026-12-11 05:49:40', '2026-12-11 05:49:40');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) DEFAULT NULL,
  `product_name` varchar(120) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `quantity` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `product_name`, `price`, `quantity`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'Reynolds Ball Pen', 9.00, 2, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(2, 1, 21, 'A4 Paper Ream', 288.00, 2, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(4, 2, NULL, 'Cello Gel Pen', 18.00, 2, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(5, 2, 22, 'Sticky Notes', 50.00, 2, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(7, 3, 3, 'Nataraj Pencil', 4.50, 2, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(8, 3, 23, 'Chart Paper', 10.00, 2, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(10, 4, 4, 'Highlighter', 27.00, 2, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(11, 4, 24, 'Envelope Pack', 40.00, 2, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(13, 5, 5, 'Classmate Notebook', 51.00, 2, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(14, 5, 25, 'Office File', 40.00, 2, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(16, 6, 6, 'Classmate Long Book', 72.25, 2, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(17, 6, 26, 'Clear Folder', 25.00, 2, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(19, 7, 7, 'Pocket Diary', 59.50, 2, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(20, 7, 27, 'Box File', 130.00, 2, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(22, 8, NULL, 'Daily Planner', 187.00, 2, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(23, 8, 28, 'Document Bag', 60.00, 2, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(25, 9, NULL, 'Glue Stick', 28.00, 2, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(26, 9, 29, 'Geometry Box', 126.00, 2, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(28, 10, 10, 'Craft Paper Set', 72.00, 2, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(29, 10, 30, 'Compass', 58.50, 2, '2026-12-11 05:49:40', '2026-12-11 05:49:40');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `name` varchar(120) NOT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `discount_price` decimal(10,2) DEFAULT NULL,
  `stock` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `brand` varchar(60) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `name`, `description`, `image`, `price`, `discount_price`, `stock`, `brand`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, 'Reynolds Ball Pen', 'Reynolds Ball Pen from our Pens & Writing range, for school, office and home use.', 'b466e4a9b15848f1834f3adbac36fae5.webp', 10.00, 9.00, 50, 'Reynolds', 1, '2026-12-11 05:49:39', '2026-12-14 05:46:19'),
(3, 1, 'Nataraj Pencil', 'Nataraj Pencil from our Pens & Writing range, for school, office and home use.', '75360de59b85424985ba07b395b26bf9.webp', 5.00, 4.50, 50, 'Nataraj', 1, '2026-12-11 05:49:39', '2026-12-14 05:46:04'),
(4, 1, 'Highlighter', 'Highlighter from our Pens & Writing range, for school, office and home use.', 'p4.jpg', 30.00, 27.00, 50, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-11 06:13:32'),
(5, 2, 'Classmate Notebook', 'Classmate Notebook from our Notebooks & Diaries range, for school, office and home use.', 'b42830f3b503448ab8d83e561f43e958.webp', 60.00, 51.00, 50, 'Classmate', 1, '2026-12-11 05:49:39', '2026-12-14 05:44:24'),
(6, 2, 'Classmate Long Book', 'Classmate Long Book from our Notebooks & Diaries range, for school, office and home use.', 'b0db7451be3c497284dfa4d4aba31b79.jpg', 85.00, 72.25, 50, 'Classmate', 1, '2026-12-11 05:49:39', '2026-12-14 05:43:41'),
(7, 2, 'Pocket Diary', 'Pocket Diary from our Notebooks & Diaries range, for school, office and home use.', '2c26e6f66a374b98a510a4a88e8a936f.webp', 70.00, 59.50, 50, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-14 05:42:50'),
(10, 3, 'Craft Paper Set', 'Craft Paper Set from our Art & Craft range, for school, office and home use.', '421bdc2b36e2480590e97668f2ec1161.jpg', 90.00, 72.00, 50, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-11 17:02:29'),
(13, 4, 'Apsara Eraser', 'Apsara Eraser from our School Stationery range, for school, office and home use.', '671d2075a94e4d84a2ab1982248a602c.webp', 5.00, 4.00, 50, 'Apsara', 1, '2026-12-11 05:49:39', '2026-12-11 16:59:51'),
(14, 4, 'Sharpener', 'Sharpener from our School Stationery range, for school, office and home use.', 'e873982772ba469e9508c38b2eab7f33.webp', 8.00, NULL, 50, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-11 16:59:14'),
(16, 4, 'Ruler 30cm', 'Ruler 30cm from our School Stationery range, for school, office and home use.', '65eef20e2c554376accd9e8cba525eef.jpg', 20.00, NULL, 50, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-11 16:58:03'),
(18, 5, 'Paper Clips', 'Paper Clips from our Office Supplies range, for school, office and home use.', '01e96c1bced84a22834e46191a1745ad.jpg', 25.00, NULL, 50, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-11 16:56:25'),
(21, 6, 'A4 Paper Ream', 'A4 Paper Ream from our Paper Products range, for school, office and home use.', 'da23dff6afca47f98ad18d32dfe58795.png', 320.00, 288.00, 50, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-14 05:41:57'),
(22, 6, 'Sticky Notes', 'Sticky Notes from our Paper Products range, for school, office and home use.', '48432b8b0e564586a638ad21cc462ad4.jpg', 50.00, NULL, 50, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-14 05:40:51'),
(23, 6, 'Chart Paper', 'Chart Paper from our Paper Products range, for school, office and home use.', 'ed5ced707f9541f3aca3fe016df890e0.jpg', 10.00, NULL, 50, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-14 05:39:49'),
(24, 6, 'Envelope Pack', 'Envelope Pack from our Paper Products range, for school, office and home use.', '94487a1e8b3944f5a6f666416eced565.webp', 40.00, NULL, 50, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-14 05:38:39'),
(25, 7, 'Office File', 'Office File from our Files & Folders range, for school, office and home use.', '5098c40f516f42df90774fa147dc519d.jpg', 45.00, 40.00, 50, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-14 05:37:12'),
(26, 7, 'Clear Folder', 'Clear Folder from our Files & Folders range, for school, office and home use.', 'fcb3b74cf55c408e861da0faad0e72a4.webp', 25.00, NULL, 50, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-14 05:36:18'),
(27, 7, 'Box File', 'Box File from our Files & Folders range, for school, office and home use.', '55e4c8c66bd541b0b51a9d48af7a92d3.jpg', 130.00, NULL, 50, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-14 05:35:32'),
(28, 7, 'Document Bag', 'Document Bag from our Files & Folders range, for school, office and home use.', '4b0226425e9a47ee88c5367846560f16.webp', 60.00, NULL, 50, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-14 05:33:57'),
(29, 8, 'Geometry Box', 'Geometry Box from our Geometry Instruments range, for school, office and home use.', 'b8f5d1edabaa4a959dbaa98cde8796cd.jpg', 140.00, 126.00, 50, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-14 05:32:59'),
(30, 8, 'Compass', 'Compass from our Geometry Instruments range, for school, office and home use.', '7f8a08137e71464097bf4fa55c3f81ec.webp', 65.00, 58.50, 50, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-14 05:32:14'),
(31, 8, 'Protractor', 'Protractor from our Geometry Instruments range, for school, office and home use.', '85669d8f5db940198406b447aa0eaf5b.jpg', 15.00, 13.50, 50, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-11 16:51:46'),
(34, 9, 'Sketch Pens', 'Sketch Pens from our Colors & Painting range, for school, office and home use.', '91bf60e546f64299aa8f3e4358e26747.webp', 80.00, 60.00, 50, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-11 16:42:48'),
(35, 9, 'Wax Crayons', 'Wax Crayons from our Colors & Painting range, for school, office and home use.', '0559092d02b943008e370144de7bf2db.webp', 50.00, 37.50, 50, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-11 16:42:16'),
(36, 9, 'Drawing Book', 'Drawing Book from our Colors & Painting range, for school, office and home use.', '43800b5a51f444778398c7fef9a6374c.webp', 55.00, 41.25, 50, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-11 16:41:31'),
(37, 10, 'Calculator', 'Calculator from our Other Stationery range, for school, office and home use.', '04f3d11bc2d84017bc622529ea58f326.jpg', 350.00, 315.00, 50, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-11 16:40:40'),
(38, 10, 'Tape Dispenser', 'Tape Dispenser from our Other Stationery range, for school, office and home use.', 'p38.png', 85.00, NULL, 50, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-11 06:15:44'),
(39, 10, 'Correction Pen', 'Correction Pen from our Other Stationery range, for school, office and home use.', 'p39.jpg', 30.00, NULL, 50, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-11 06:15:51'),
(40, 10, 'ID Card Holder', 'ID Card Holder from our Other Stationery range, for school, office and home use.', 'p40.jpg', 20.00, NULL, 50, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-11 06:15:56'),
(41, 1, 'Fountain Pen', 'Fountain Pen from our Pens & Writing range, for school, office and home use.', 'p41.jpg', 180.00, 162.00, 30, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-11 06:15:58'),
(42, 1, 'Mechanical Pencil', 'Mechanical Pencil from our Pens & Writing range, for school, office and home use.', 'a22446ac10374344b18c3a1891b7ee5d.jpg', 45.00, 40.50, 30, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-14 05:31:05'),
(43, 2, 'Spiral Notebook', 'Spiral Notebook from our Notebooks & Diaries range, for school, office and home use.', 'c9f43fc0226a4f3ebd483dca080cc575.jpg', 90.00, 76.50, 30, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-14 05:30:04'),
(44, 2, 'Graph Book', 'Graph Book from our Notebooks & Diaries range, for school, office and home use.', '49c46e0f22e6471599106cd374dd09d6.jpg', 40.00, 34.00, 30, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-14 05:28:46'),
(45, 3, 'Origami Paper', 'Origami Paper from our Art & Craft range, for school, office and home use.', 'c1932ad21ef74de5a16252556cdf7da6.jpg', 60.00, 48.00, 30, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-14 05:25:10'),
(46, 3, 'Craft Glue', 'Craft Glue from our Art & Craft range, for school, office and home use.', 'ee448c070b424e239cbb58bdf2af0375.jpg', 45.00, 36.00, 30, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-14 05:27:16'),
(47, 4, 'School Bag', 'School Bag from our School Stationery range, for school, office and home use.', '903748a602bb49309b83209892e38b47.jpg', 650.00, NULL, 30, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-14 05:23:13'),
(48, 4, 'Lunch Box', 'Lunch Box from our School Stationery range, for school, office and home use.', '3e8c8686d595481b9a7a8a6a21163971.jpg', 240.00, NULL, 30, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-14 05:20:43'),
(49, 5, 'Desk Organizer', 'Desk Organizer from our Office Supplies range, for school, office and home use.', '8e5d93d7495743e4ac9aa78023964b23.jpg', 299.00, NULL, 30, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-14 05:16:56'),
(50, 5, 'Rubber Stamp', 'Rubber Stamp from our Office Supplies range, for school, office and home use.', 'cd6ab35375f04204ac065022d08d712c.jpg', 80.00, NULL, 30, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-14 05:51:04'),
(52, 6, 'Index Cards', 'Index Cards from our Paper Products range, for school, office and home use.', '6dfbf5c15c3540469462cab900d63782.jpg', 35.00, NULL, 30, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-14 05:48:05'),
(53, 7, 'Ring Binder', 'Ring Binder from our Files & Folders range, for school, office and home use.', 'd075bb8ef24e47c8855aa49b2a9a9b8a.jpg', 140.00, NULL, 30, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-14 05:12:33'),
(54, 7, 'Magazine Holder', 'Magazine Holder from our Files & Folders range, for school, office and home use.', '807301c5c29341f6b1247bb8342ef2db.jpg', 175.00, NULL, 30, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-14 05:10:26'),
(55, 8, 'Drawing Board', 'Drawing Board from our Geometry Instruments range, for school, office and home use.', 'ff81e71d7865456588a7d0abcc723187.jpg', 380.00, 342.00, 30, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-14 05:08:29'),
(56, 8, 'Scale Set', 'Scale Set from our Geometry Instruments range, for school, office and home use.', '32527ca509624ca2aedde9bf4fba0ad3.jpg', 60.00, 54.00, 30, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-14 05:05:02'),
(57, 9, 'Acrylic Paint', 'Acrylic Paint from our Colors & Painting range, for school, office and home use.', 'd6ce18da2335411b827c3a56ba6b712f.webp', 260.00, 195.00, 30, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-14 05:52:32'),
(58, 9, 'Paint Brush', 'Paint Brush from our Colors & Painting range, for school, office and home use.', 'bc2c6dc6451945c79a8dc5fcbcd2e82d.jpg', 120.00, 90.00, 30, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-14 05:02:38'),
(59, 10, 'Whiteboard', 'Whiteboard from our Other Stationery range, for school, office and home use.', '5304bed08dd54de68111a5f937d52f8e.jpg', 550.00, NULL, 30, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-14 04:55:54'),
(60, 10, 'Globe', 'Globe from our Other Stationery range, for school, office and home use.', 'cc21869458e94a7c8d5a9c07a87c2bf1.webp', 480.00, NULL, 30, 'Generic', 1, '2026-12-11 05:49:39', '2026-12-14 05:51:50');

-- --------------------------------------------------------

--
-- Table structure for table `product_offers`
--

CREATE TABLE `product_offers` (
  `product_id` int(11) NOT NULL,
  `offer_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product_offers`
--

INSERT INTO `product_offers` (`product_id`, `offer_id`, `created_at`, `updated_at`) VALUES
(1, 1, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(3, 1, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(4, 1, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(5, 2, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(6, 2, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(7, 2, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(10, 3, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(29, 4, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(30, 4, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(31, 4, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(34, 5, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(35, 5, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(36, 5, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(41, 1, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(42, 1, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(43, 2, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(44, 2, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(45, 3, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(46, 3, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(55, 4, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(56, 4, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(57, 5, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(58, 5, '2026-12-11 05:49:40', '2026-12-11 05:49:40');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(120) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `first_name`, `last_name`, `email`, `phone`, `password_hash`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Aarav', 'Demo', 'aarav@example.com', '9000000001', 'pbkdf2:sha256:600000$demosalt$77bb160223ffdaeba412b9b12ff2c0684ed0e59214300702dc7d6ec2443f8658', 1, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(2, 'Priya', 'Demo', 'priya@example.com', '9000000002', 'pbkdf2:sha256:600000$demosalt$77bb160223ffdaeba412b9b12ff2c0684ed0e59214300702dc7d6ec2443f8658', 1, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(3, 'Rohan', 'Demo', 'rohan@example.com', '9000000003', 'pbkdf2:sha256:600000$demosalt$77bb160223ffdaeba412b9b12ff2c0684ed0e59214300702dc7d6ec2443f8658', 1, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(4, 'Sneha', 'Demo', 'sneha@example.com', '9000000004', 'pbkdf2:sha256:600000$demosalt$77bb160223ffdaeba412b9b12ff2c0684ed0e59214300702dc7d6ec2443f8658', 1, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(5, 'Kabir', 'Demo', 'kabir@example.com', '9000000005', 'pbkdf2:sha256:600000$demosalt$77bb160223ffdaeba412b9b12ff2c0684ed0e59214300702dc7d6ec2443f8658', 1, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(6, 'Isha', 'Demo', 'isha@example.com', '9000000006', 'pbkdf2:sha256:600000$demosalt$77bb160223ffdaeba412b9b12ff2c0684ed0e59214300702dc7d6ec2443f8658', 1, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(7, 'Dev', 'Demo', 'dev@example.com', '9000000007', 'pbkdf2:sha256:600000$demosalt$77bb160223ffdaeba412b9b12ff2c0684ed0e59214300702dc7d6ec2443f8658', 1, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(8, 'Meera', 'Demo', 'meera@example.com', '9000000008', 'pbkdf2:sha256:600000$demosalt$77bb160223ffdaeba412b9b12ff2c0684ed0e59214300702dc7d6ec2443f8658', 1, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(9, 'Arjun', 'Demo', 'arjun@example.com', '9000000009', 'pbkdf2:sha256:600000$demosalt$77bb160223ffdaeba412b9b12ff2c0684ed0e59214300702dc7d6ec2443f8658', 1, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(10, 'Nisha', 'Demo', 'nisha@example.com', '9000000010', 'pbkdf2:sha256:600000$demosalt$77bb160223ffdaeba412b9b12ff2c0684ed0e59214300702dc7d6ec2443f8658', 1, '2026-12-11 05:49:40', '2026-12-11 05:49:40'),
(11, 'Devang', 'Maru', 'devangahir1195@gmail.com', '7096665521', 'scrypt:32768:8:1$5vFiTvxK5IJKs6PA$9dda17c585b7747b2075ee01bce8bc06e23e6a29ccb438d89cef98efb12b5340309e98e08993fae471ad3f9aec26be5cc8c9b9a765305c836a70fac5208830ff', 1, '2026-12-11 05:51:36', '2026-12-11 05:51:36');

-- --------------------------------------------------------

--
-- Table structure for table `wishlist`
--

CREATE TABLE `wishlist` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `wishlist`
--

INSERT INTO `wishlist` (`id`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 11, '2026-12-11 05:52:47', '2026-12-11 05:52:47');

-- --------------------------------------------------------

--
-- Table structure for table `wishlist_items`
--

CREATE TABLE `wishlist_items` (
  `wishlist_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `addresses`
--
ALTER TABLE `addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indexes for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`cart_id`,`product_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `newsletter_subscribers`
--
ALTER TABLE `newsletter_subscribers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `offers`
--
ALTER TABLE `offers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `product_offers`
--
ALTER TABLE `product_offers`
  ADD PRIMARY KEY (`product_id`,`offer_id`),
  ADD KEY `offer_id` (`offer_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `wishlist`
--
ALTER TABLE `wishlist`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indexes for table `wishlist_items`
--
ALTER TABLE `wishlist_items`
  ADD PRIMARY KEY (`wishlist_id`,`product_id`),
  ADD KEY `product_id` (`product_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `addresses`
--
ALTER TABLE `addresses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `newsletter_subscribers`
--
ALTER TABLE `newsletter_subscribers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `offers`
--
ALTER TABLE `offers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `wishlist`
--
ALTER TABLE `wishlist`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `addresses`
--
ALTER TABLE `addresses`
  ADD CONSTRAINT `addresses_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD CONSTRAINT `cart_items_ibfk_1` FOREIGN KEY (`cart_id`) REFERENCES `cart` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);

--
-- Constraints for table `product_offers`
--
ALTER TABLE `product_offers`
  ADD CONSTRAINT `product_offers_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_offers_ibfk_2` FOREIGN KEY (`offer_id`) REFERENCES `offers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `wishlist`
--
ALTER TABLE `wishlist`
  ADD CONSTRAINT `wishlist_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `wishlist_items`
--
ALTER TABLE `wishlist_items`
  ADD CONSTRAINT `wishlist_items_ibfk_1` FOREIGN KEY (`wishlist_id`) REFERENCES `wishlist` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `wishlist_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
