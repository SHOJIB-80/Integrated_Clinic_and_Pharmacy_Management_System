-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 08, 2026 at 06:40 PM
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
-- Database: `clinic_pharmacy_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

CREATE TABLE `appointments` (
  `id` int(10) UNSIGNED NOT NULL,
  `patient_id` int(10) UNSIGNED NOT NULL,
  `doctor_id` int(10) UNSIGNED NOT NULL,
  `visit_date` date NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `reason` varchar(500) NOT NULL,
  `fee` decimal(10,2) NOT NULL,
  `status` enum('pending','confirmed','checked_in','in_consultation','completed','cancelled','no_show') NOT NULL DEFAULT 'pending',
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointments`
--

INSERT INTO `appointments` (`id`, `patient_id`, `doctor_id`, `visit_date`, `start_time`, `end_time`, `reason`, `fee`, `status`, `created_at`) VALUES
(1, 1, 1, '2026-11-30', '09:00:00', '09:15:00', 'V6 Demo visit 01', 800.00, 'completed', '2026-11-29 00:00:00'),
(2, 3, 1, '2026-11-23', '09:00:00', '09:15:00', 'V6 Demo visit 02', 800.00, 'no_show', '2026-11-22 00:00:00'),
(3, 5, 1, '2026-12-14', '09:00:00', '09:15:00', 'V6 Demo visit 03', 800.00, 'pending', '2026-12-08 22:57:56'),
(4, 7, 1, '2026-12-21', '09:00:00', '09:15:00', 'V6 Demo visit 04', 800.00, 'confirmed', '2026-12-08 22:57:56'),
(5, 9, 1, '2026-12-28', '09:00:00', '09:15:00', 'V6 Demo visit 05', 800.00, 'cancelled', '2026-12-08 22:57:56'),
(6, 2, 2, '2026-11-30', '15:00:00', '15:20:00', 'V6 Demo visit 06', 1200.00, 'completed', '2026-11-29 00:00:00'),
(7, 4, 2, '2026-11-23', '15:00:00', '15:20:00', 'V6 Demo visit 07', 1200.00, 'no_show', '2026-11-22 00:00:00'),
(8, 6, 2, '2026-12-14', '15:00:00', '15:20:00', 'V6 Demo visit 08', 1200.00, 'pending', '2026-12-08 22:57:56'),
(9, 8, 2, '2026-12-21', '15:00:00', '15:20:00', 'V6 Demo visit 09', 1200.00, 'confirmed', '2026-12-08 22:57:56'),
(10, 10, 2, '2026-12-28', '15:00:00', '15:20:00', 'V6 Demo visit 10', 1200.00, 'cancelled', '2026-12-08 22:57:56'),
(11, 3, 3, '2026-11-30', '09:00:00', '09:15:00', 'V6 Demo visit 11', 900.00, 'completed', '2026-11-29 00:00:00'),
(12, 5, 3, '2026-11-23', '09:00:00', '09:15:00', 'V6 Demo visit 12', 900.00, 'no_show', '2026-11-22 00:00:00'),
(13, 7, 3, '2026-12-14', '09:00:00', '09:15:00', 'V6 Demo visit 13', 900.00, 'pending', '2026-12-08 22:57:56'),
(14, 9, 3, '2026-12-21', '09:00:00', '09:15:00', 'V6 Demo visit 14', 900.00, 'confirmed', '2026-12-08 22:57:56'),
(15, 1, 3, '2026-12-28', '09:00:00', '09:15:00', 'V6 Demo visit 15', 900.00, 'cancelled', '2026-12-08 22:57:56'),
(16, 4, 4, '2026-11-30', '15:00:00', '15:20:00', 'V6 Demo visit 16', 1000.00, 'completed', '2026-11-29 00:00:00'),
(17, 6, 4, '2026-11-23', '15:00:00', '15:20:00', 'V6 Demo visit 17', 1000.00, 'no_show', '2026-11-22 00:00:00'),
(18, 8, 4, '2026-12-14', '15:00:00', '15:20:00', 'V6 Demo visit 18', 1000.00, 'pending', '2026-12-08 22:57:56'),
(19, 10, 4, '2026-12-21', '15:00:00', '15:20:00', 'V6 Demo visit 19', 1000.00, 'confirmed', '2026-12-08 22:57:56'),
(20, 2, 4, '2026-12-28', '15:00:00', '15:20:00', 'V6 Demo visit 20', 1000.00, 'cancelled', '2026-12-08 22:57:56'),
(21, 5, 5, '2026-11-30', '09:00:00', '09:20:00', 'V6 Demo visit 21', 1200.00, 'completed', '2026-11-29 00:00:00'),
(22, 7, 5, '2026-11-23', '09:00:00', '09:20:00', 'V6 Demo visit 22', 1200.00, 'no_show', '2026-11-22 00:00:00'),
(23, 9, 5, '2026-12-14', '09:00:00', '09:20:00', 'V6 Demo visit 23', 1200.00, 'pending', '2026-12-08 22:57:56'),
(24, 1, 5, '2026-12-21', '09:00:00', '09:20:00', 'V6 Demo visit 24', 1200.00, 'confirmed', '2026-12-08 22:57:56'),
(25, 3, 5, '2026-12-28', '09:00:00', '09:20:00', 'V6 Demo visit 25', 1200.00, 'cancelled', '2026-12-08 22:57:56'),
(26, 6, 6, '2026-11-30', '15:00:00', '15:20:00', 'V6 Demo visit 26', 1100.00, 'completed', '2026-11-29 00:00:00'),
(27, 8, 6, '2026-11-23', '15:00:00', '15:20:00', 'V6 Demo visit 27', 1100.00, 'no_show', '2026-11-22 00:00:00'),
(28, 10, 6, '2026-12-14', '15:00:00', '15:20:00', 'V6 Demo visit 28', 1100.00, 'pending', '2026-12-08 22:57:56'),
(29, 2, 6, '2026-12-21', '15:00:00', '15:20:00', 'V6 Demo visit 29', 1100.00, 'confirmed', '2026-12-08 22:57:56'),
(30, 4, 6, '2026-12-28', '15:00:00', '15:20:00', 'V6 Demo visit 30', 1100.00, 'cancelled', '2026-12-08 22:57:56'),
(31, 31, 1, '2026-12-09', '09:00:00', '09:15:00', 'pet betha', 800.00, 'confirmed', '2026-12-08 23:13:45'),
(32, 31, 1, '2026-12-08', '23:29:00', '23:44:00', 'pet betha', 800.00, 'completed', '2026-12-08 23:27:03');

-- --------------------------------------------------------

--
-- Table structure for table `appointment_status_history`
--

CREATE TABLE `appointment_status_history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `appointment_id` int(10) UNSIGNED NOT NULL,
  `status` varchar(30) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointment_status_history`
--

INSERT INTO `appointment_status_history` (`id`, `appointment_id`, `status`, `created_at`) VALUES
(1, 1, 'completed', '2026-11-30 13:00:00'),
(2, 2, 'no_show', '2026-11-23 13:00:00'),
(3, 3, 'pending', '2026-12-08 22:57:56'),
(4, 4, 'confirmed', '2026-12-08 22:57:56'),
(5, 5, 'cancelled', '2026-12-08 22:57:56'),
(6, 6, 'completed', '2026-11-30 13:00:00'),
(7, 7, 'no_show', '2026-11-23 13:00:00'),
(8, 8, 'pending', '2026-12-08 22:57:56'),
(9, 9, 'confirmed', '2026-12-08 22:57:56'),
(10, 10, 'cancelled', '2026-12-08 22:57:56'),
(11, 11, 'completed', '2026-11-30 13:00:00'),
(12, 12, 'no_show', '2026-11-23 13:00:00'),
(13, 13, 'pending', '2026-12-08 22:57:56'),
(14, 14, 'confirmed', '2026-12-08 22:57:56'),
(15, 15, 'cancelled', '2026-12-08 22:57:56'),
(16, 16, 'completed', '2026-11-30 13:00:00'),
(17, 17, 'no_show', '2026-11-23 13:00:00'),
(18, 18, 'pending', '2026-12-08 22:57:56'),
(19, 19, 'confirmed', '2026-12-08 22:57:56'),
(20, 20, 'cancelled', '2026-12-08 22:57:56'),
(21, 21, 'completed', '2026-11-30 13:00:00'),
(22, 22, 'no_show', '2026-11-23 13:00:00'),
(23, 23, 'pending', '2026-12-08 22:57:56'),
(24, 24, 'confirmed', '2026-12-08 22:57:56'),
(25, 25, 'cancelled', '2026-12-08 22:57:56'),
(26, 26, 'completed', '2026-11-30 13:00:00'),
(27, 27, 'no_show', '2026-11-23 13:00:00'),
(28, 28, 'pending', '2026-12-08 22:57:56'),
(29, 29, 'confirmed', '2026-12-08 22:57:56'),
(30, 30, 'cancelled', '2026-12-08 22:57:56'),
(31, 31, 'pending', '2026-12-08 23:13:45'),
(32, 31, 'confirmed', '2026-12-08 23:17:08'),
(33, 32, 'pending', '2026-12-08 23:27:03'),
(34, 32, 'confirmed', '2026-12-08 23:28:08'),
(35, 32, 'checked_in', '2026-12-08 23:28:22'),
(36, 32, 'in_consultation', '2026-12-08 23:29:41'),
(37, 32, 'completed', '2026-12-08 23:30:26');

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `log_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `entity_type` varchar(50) DEFAULT NULL,
  `entity_id` int(10) UNSIGNED DEFAULT NULL,
  `description` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`log_id`, `user_id`, `action`, `entity_type`, `entity_id`, `description`, `ip_address`, `created_at`) VALUES
(1, NULL, 'LOGIN_FAILED', 'authentication', NULL, 'Failed login attempt for username: shojib@gmail.com', '::1', '2026-12-06 00:24:35'),
(2, NULL, 'LOGIN_FAILED', 'authentication', 1, 'Failed login attempt for username: admin', '::1', '2026-12-06 00:26:31'),
(3, 1, 'LOGIN_SUCCESS', 'authentication', 1, 'Successful login by admin with role admin.', '::1', '2026-12-06 00:29:28'),
(4, 1, 'LOGOUT', 'authentication', 1, 'User admin logged out successfully.', '::1', '2026-12-06 00:32:34'),
(5, 1, 'LOGIN_SUCCESS', 'authentication', 1, 'Successful login by admin with role admin.', '::1', '2026-12-08 19:59:35'),
(6, 3, 'PATIENT_UPDATED', 'patient', 1, 'Synthetic demo history entry; no actual patient update performed.', NULL, '2026-12-08 21:47:13'),
(7, 3, 'PATIENT_UPDATED', 'patient', 2, 'Synthetic demo history entry; no actual patient update performed.', NULL, '2026-12-08 21:47:13'),
(8, 3, 'PATIENT_UPDATED', 'patient', 3, 'Synthetic demo history entry; no actual patient update performed.', NULL, '2026-12-08 21:47:13'),
(9, 3, 'PATIENT_UPDATED', 'patient', 4, 'Synthetic demo history entry; no actual patient update performed.', NULL, '2026-12-08 21:47:13'),
(10, 3, 'PATIENT_UPDATED', 'patient', 5, 'Synthetic demo history entry; no actual patient update performed.', NULL, '2026-12-08 21:47:13'),
(11, 3, 'PATIENT_UPDATED', 'patient', 6, 'Synthetic demo history entry; no actual patient update performed.', NULL, '2026-12-08 21:47:13'),
(12, 3, 'PATIENT_UPDATED', 'patient', 7, 'Synthetic demo history entry; no actual patient update performed.', NULL, '2026-12-08 21:47:13'),
(13, 3, 'PATIENT_UPDATED', 'patient', 8, 'Synthetic demo history entry; no actual patient update performed.', NULL, '2026-12-08 21:47:13'),
(14, 1, 'DEMO_DATA_IMPORTED', 'system', NULL, 'Synthetic demonstration data imported via SQL; not real clinical records.', NULL, '2026-12-08 21:47:13'),
(15, 1, 'LOGOUT', 'authentication', 1, 'User admin logged out successfully.', '::1', '2026-12-08 22:06:23'),
(16, 3, 'LOGIN_SUCCESS', 'authentication', 3, 'Successful login by demo_reception with role receptionist.', '::1', '2026-12-08 22:07:21'),
(17, 3, 'LOGOUT', 'authentication', 3, 'User demo_reception logged out successfully.', '::1', '2026-12-08 22:07:46'),
(18, 4, 'LOGIN_SUCCESS', 'authentication', 4, 'Successful login by demo_pharmacy with role pharmacist.', '::1', '2026-12-08 22:08:09'),
(19, 4, 'LOGOUT', 'authentication', 4, 'User demo_pharmacy logged out successfully.', '::1', '2026-12-08 22:10:18'),
(20, 6, 'LOGIN_SUCCESS', 'authentication', 6, 'Successful login by demo_dr_arif with role doctor.', '::1', '2026-12-08 22:10:48'),
(21, 6, 'LOGOUT', 'authentication', 6, 'User demo_dr_arif logged out successfully.', '::1', '2026-12-08 22:51:13'),
(22, 4, 'LOGIN_SUCCESS', 'authentication', 4, 'Successful login by demo_pharmacy with role pharmacist.', '::1', '2026-12-08 22:51:20'),
(23, 4, 'V6_MEDICINE_CREATED', 'v6', 40, 'V6 workflow event', '::1', '2026-12-08 22:59:24'),
(24, 4, 'V6_SUPPLIER_CREATED', 'v6', 3, 'V6 workflow event', '::1', '2026-12-08 23:00:33'),
(25, 4, 'V6_PURCHASE_CREATED', 'v6', 2, 'V6 workflow event', '::1', '2026-12-08 23:01:58'),
(26, 4, 'V6_PURCHASE_RECEIVED', 'v6', 2, 'V6 workflow event', '::1', '2026-12-08 23:02:07'),
(27, 4, 'V6_STOCK_RECEIVED', 'v6', 40, 'V6 workflow event', '::1', '2026-12-08 23:03:02'),
(28, 4, 'LOGOUT', 'authentication', 4, 'User demo_pharmacy logged out successfully.', '::1', '2026-12-08 23:08:18'),
(29, NULL, 'LOGIN_FAILED', 'authentication', NULL, 'Failed login attempt for username: demo.patient09', '::1', '2026-12-08 23:09:13'),
(30, NULL, 'LOGIN_FAILED', 'authentication', NULL, 'Failed login attempt for username: demo_patient09', '::1', '2026-12-08 23:09:25'),
(31, NULL, 'LOGIN_FAILED', 'authentication', NULL, 'Failed login attempt for username: demo.patient01@example.test', '::1', '2026-12-08 23:10:24'),
(32, NULL, 'LOGIN_FAILED', 'authentication', NULL, 'Failed login attempt for username: demo patient 01', '::1', '2026-12-08 23:10:35'),
(33, NULL, 'LOGIN_FAILED', 'authentication', NULL, 'Failed login attempt for username: demo.patient01@example.test', '::1', '2026-12-08 23:11:03'),
(34, NULL, 'V6_PATIENT_REGISTERED', 'v6', 31, 'V6 workflow event', '::1', '2026-12-08 23:13:04'),
(35, NULL, 'V6_APPOINTMENT_BOOKED', 'v6', 31, 'V6 workflow event', '::1', '2026-12-08 23:13:45'),
(36, 6, 'LOGIN_SUCCESS', 'authentication', 6, 'Successful login by demo_dr_arif with role doctor.', '::1', '2026-12-08 23:15:21'),
(37, 6, 'LOGOUT', 'authentication', 6, 'User demo_dr_arif logged out successfully.', '::1', '2026-12-08 23:16:05'),
(38, NULL, 'LOGIN_FAILED', 'authentication', 1, 'Failed login attempt for username: Admin', '::1', '2026-12-08 23:16:15'),
(39, 1, 'LOGIN_SUCCESS', 'authentication', 1, 'Successful login by admin with role admin.', '::1', '2026-12-08 23:16:25'),
(40, 1, 'V6_APPOINTMENT_CONFIRMED', 'v6', 31, 'V6 workflow event', '::1', '2026-12-08 23:17:08'),
(41, 1, 'LOGOUT', 'authentication', 1, 'User admin logged out successfully.', '::1', '2026-12-08 23:17:23'),
(42, 6, 'LOGIN_SUCCESS', 'authentication', 6, 'Successful login by demo_dr_arif with role doctor.', '::1', '2026-12-08 23:17:28'),
(43, 6, 'LOGOUT', 'authentication', 6, 'User demo_dr_arif logged out successfully.', '::1', '2026-12-08 23:18:33'),
(44, 1, 'LOGIN_SUCCESS', 'authentication', 1, 'Successful login by admin with role admin.', '::1', '2026-12-08 23:20:43'),
(45, 1, 'V6_INVOICE_CREATED', 'v6', 14, 'V6 workflow event', '::1', '2026-12-08 23:22:15'),
(46, 1, 'V6_PAYMENT_RECORDED', 'v6', 14, 'V6 workflow event', '::1', '2026-12-08 23:22:34'),
(47, 1, 'LOGOUT', 'authentication', 1, 'User admin logged out successfully.', '::1', '2026-12-08 23:23:31'),
(48, 1, 'LOGIN_SUCCESS', 'authentication', 1, 'Successful login by admin with role admin.', '::1', '2026-12-08 23:25:07'),
(49, 1, 'SCHEDULE_CREATED', 'doctor_schedule', 25, 'Schedule created for Dr. Arif Hasan (Demo): Tuesday 20:29-23:59, breaks: 0, active', '::1', '2026-12-08 23:26:20'),
(50, 1, 'LOGOUT', 'authentication', 1, 'User admin logged out successfully.', '::1', '2026-12-08 23:26:24'),
(51, NULL, 'V6_APPOINTMENT_BOOKED', 'v6', 32, 'V6 workflow event', '::1', '2026-12-08 23:27:03'),
(52, 1, 'LOGIN_SUCCESS', 'authentication', 1, 'Successful login by admin with role admin.', '::1', '2026-12-08 23:27:25'),
(53, 1, 'V6_APPOINTMENT_CONFIRMED', 'v6', 32, 'V6 workflow event', '::1', '2026-12-08 23:28:08'),
(54, 1, 'V6_APPOINTMENT_CHECKED_IN', 'v6', 32, 'V6 workflow event', '::1', '2026-12-08 23:28:22'),
(55, 1, 'LOGOUT', 'authentication', 1, 'User admin logged out successfully.', '::1', '2026-12-08 23:28:47'),
(56, 6, 'LOGIN_SUCCESS', 'authentication', 6, 'Successful login by demo_dr_arif with role doctor.', '::1', '2026-12-08 23:28:53'),
(57, 6, 'V6_APPOINTMENT_IN_CONSULTATION', 'v6', 32, 'V6 workflow event', '::1', '2026-12-08 23:29:41'),
(58, 6, 'V6_CONSULTATION_COMPLETED', 'v6', 7, 'V6 workflow event', '::1', '2026-12-08 23:30:26'),
(59, 6, 'LOGOUT', 'authentication', 6, 'User demo_dr_arif logged out successfully.', '::1', '2026-12-08 23:30:52'),
(60, NULL, 'V6_ORDER_CREATED', 'v6', 4, 'V6 workflow event', '::1', '2026-12-08 23:34:55'),
(61, 4, 'LOGIN_SUCCESS', 'authentication', 4, 'Successful login by demo_pharmacy with role pharmacist.', '::1', '2026-12-08 23:35:32'),
(62, 4, 'V6_ORDER_APPROVED', 'v6', 4, 'V6 workflow event', '::1', '2026-12-08 23:35:45'),
(63, 4, 'LOGOUT', 'authentication', 4, 'User demo_pharmacy logged out successfully.', '::1', '2026-12-08 23:36:27'),
(64, 4, 'LOGIN_SUCCESS', 'authentication', 4, 'Successful login by demo_pharmacy with role pharmacist.', '::1', '2026-12-08 23:38:47'),
(65, 4, 'V6_ORDER_COMPLETED', 'v6', 4, 'V6 workflow event', '::1', '2026-12-08 23:39:03'),
(66, 4, 'LOGOUT', 'authentication', 4, 'User demo_pharmacy logged out successfully.', '::1', '2026-12-08 23:39:23'),
(67, NULL, 'V6_PAYMENT_RECORDED', 'v6', 15, 'V6 workflow event', '::1', '2026-12-08 23:39:44');

-- --------------------------------------------------------

--
-- Table structure for table `consultations`
--

CREATE TABLE `consultations` (
  `id` int(10) UNSIGNED NOT NULL,
  `appointment_id` int(10) UNSIGNED NOT NULL,
  `symptoms` text NOT NULL,
  `diagnosis` text NOT NULL,
  `notes` text NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `consultations`
--

INSERT INTO `consultations` (`id`, `appointment_id`, `symptoms`, `diagnosis`, `notes`, `created_at`) VALUES
(1, 1, 'Fictional symptom example', 'Fictional clinical record', 'Academic demonstration only; no medical recommendation.', '2026-11-30 09:15:00'),
(2, 6, 'Fictional symptom example', 'Fictional clinical record', 'Academic demonstration only; no medical recommendation.', '2026-11-30 15:20:00'),
(3, 11, 'Fictional symptom example', 'Fictional clinical record', 'Academic demonstration only; no medical recommendation.', '2026-11-30 09:15:00'),
(4, 16, 'Fictional symptom example', 'Fictional clinical record', 'Academic demonstration only; no medical recommendation.', '2026-11-30 15:20:00'),
(5, 21, 'Fictional symptom example', 'Fictional clinical record', 'Academic demonstration only; no medical recommendation.', '2026-11-30 09:20:00'),
(6, 26, 'Fictional symptom example', 'Fictional clinical record', 'Academic demonstration only; no medical recommendation.', '2026-11-30 15:20:00'),
(7, 32, 'pet betha', 'no food for 1 hour', 'eat less', '2026-12-08 23:30:26');

-- --------------------------------------------------------

--
-- Table structure for table `doctors`
--

CREATE TABLE `doctors` (
  `doctor_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `specialization` varchar(150) NOT NULL,
  `qualification` varchar(255) NOT NULL,
  `experience_years` smallint(5) UNSIGNED DEFAULT NULL,
  `consultation_fee` decimal(10,2) NOT NULL DEFAULT 0.00,
  `default_consultation_minutes` smallint(5) UNSIGNED NOT NULL DEFAULT 15,
  `daily_appointment_limit` smallint(5) UNSIGNED NOT NULL DEFAULT 30,
  `professional_bio` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `doctors`
--

INSERT INTO `doctors` (`doctor_id`, `user_id`, `full_name`, `specialization`, `qualification`, `experience_years`, `consultation_fee`, `default_consultation_minutes`, `daily_appointment_limit`, `professional_bio`, `created_at`, `updated_at`) VALUES
(1, 6, 'Dr. Arif Hasan (Demo)', 'General Medicine', 'MBBS, FCPS (Medicine)', 12, 800.00, 15, 16, 'Fictional demonstration profile. Not a real medical professional.', '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(2, 7, 'Dr. Nusrat Jahan (Demo)', 'Cardiology', 'MBBS, MD (Cardiology)', 10, 1200.00, 20, 12, 'Fictional demonstration profile. Not a real medical professional.', '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(3, 8, 'Dr. Farhan Ahmed (Demo)', 'Dermatology', 'MBBS, DDV', 8, 900.00, 15, 16, 'Fictional demonstration profile. Not a real medical professional.', '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(4, 9, 'Dr. Sadia Rahman (Demo)', 'Pediatrics', 'MBBS, FCPS (Pediatrics)', 9, 1000.00, 20, 12, 'Fictional demonstration profile. Not a real medical professional.', '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(5, 10, 'Dr. Tanvir Islam (Demo)', 'Orthopedics', 'MBBS, MS (Orthopedics)', 14, 1200.00, 20, 12, 'Fictional demonstration profile. Not a real medical professional.', '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(6, 11, 'Dr. Maliha Chowdhury (Demo)', 'Gynecology', 'MBBS, FCPS (Obstetrics & Gynecology)', 11, 1100.00, 20, 12, 'Fictional demonstration profile. Not a real medical professional.', '2026-12-08 21:47:13', '2026-12-08 21:47:13');

-- --------------------------------------------------------

--
-- Table structure for table `doctor_daily_limits`
--

CREATE TABLE `doctor_daily_limits` (
  `limit_id` int(10) UNSIGNED NOT NULL,
  `doctor_id` int(10) UNSIGNED NOT NULL,
  `limit_date` date NOT NULL,
  `max_appointments` smallint(5) UNSIGNED NOT NULL,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ;

--
-- Dumping data for table `doctor_daily_limits`
--

INSERT INTO `doctor_daily_limits` (`limit_id`, `doctor_id`, `limit_date`, `max_appointments`, `created_by`, `created_at`) VALUES
(1, 1, '2026-12-12', 6, 1, '2026-12-08 21:47:13'),
(2, 2, '2026-12-12', 6, 1, '2026-12-08 21:47:13'),
(3, 3, '2026-12-12', 6, 1, '2026-12-08 21:47:13'),
(4, 4, '2026-12-12', 6, 1, '2026-12-08 21:47:13'),
(5, 5, '2026-12-12', 6, 1, '2026-12-08 21:47:13'),
(6, 6, '2026-12-12', 6, 1, '2026-12-08 21:47:13');

-- --------------------------------------------------------

--
-- Table structure for table `doctor_schedules`
--

CREATE TABLE `doctor_schedules` (
  `schedule_id` int(10) UNSIGNED NOT NULL,
  `doctor_id` int(10) UNSIGNED NOT NULL,
  `day_of_week` tinyint(3) UNSIGNED NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `daily_appointment_limit` smallint(5) UNSIGNED DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Dumping data for table `doctor_schedules`
--

INSERT INTO `doctor_schedules` (`schedule_id`, `doctor_id`, `day_of_week`, `start_time`, `end_time`, `daily_appointment_limit`, `is_active`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 1, 1, '09:00:00', '13:00:00', 12, 1, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(2, 1, 3, '09:00:00', '13:00:00', 12, 1, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(3, 1, 5, '09:00:00', '13:00:00', 12, 1, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(4, 1, 7, '09:00:00', '13:00:00', 12, 1, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(5, 2, 1, '15:00:00', '19:00:00', 10, 1, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(6, 2, 2, '15:00:00', '19:00:00', 10, 1, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(7, 2, 4, '15:00:00', '19:00:00', 10, 1, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(8, 2, 6, '15:00:00', '19:00:00', 10, 1, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(9, 3, 1, '09:00:00', '13:00:00', 12, 1, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(10, 3, 3, '09:00:00', '13:00:00', 12, 1, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(11, 3, 5, '09:00:00', '13:00:00', 12, 1, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(12, 3, 7, '09:00:00', '13:00:00', 12, 1, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(13, 4, 1, '15:00:00', '19:00:00', 10, 1, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(14, 4, 2, '15:00:00', '19:00:00', 10, 1, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(15, 4, 4, '15:00:00', '19:00:00', 10, 1, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(16, 4, 6, '15:00:00', '19:00:00', 10, 1, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(17, 5, 1, '09:00:00', '13:00:00', 10, 1, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(18, 5, 3, '09:00:00', '13:00:00', 10, 1, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(19, 5, 5, '09:00:00', '13:00:00', 10, 1, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(20, 5, 7, '09:00:00', '13:00:00', 10, 1, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(21, 6, 1, '15:00:00', '19:00:00', 10, 1, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(22, 6, 2, '15:00:00', '19:00:00', 10, 1, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(23, 6, 4, '15:00:00', '19:00:00', 10, 1, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(24, 6, 6, '15:00:00', '19:00:00', 10, 1, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(25, 1, 2, '20:29:00', '23:59:00', 1, 1, 1, '2026-12-08 23:26:20', '2026-12-08 23:26:20');

-- --------------------------------------------------------

--
-- Table structure for table `doctor_schedule_breaks`
--

CREATE TABLE `doctor_schedule_breaks` (
  `break_id` int(10) UNSIGNED NOT NULL,
  `schedule_id` int(10) UNSIGNED NOT NULL,
  `break_start` time NOT NULL,
  `break_end` time NOT NULL
) ;

--
-- Dumping data for table `doctor_schedule_breaks`
--

INSERT INTO `doctor_schedule_breaks` (`break_id`, `schedule_id`, `break_start`, `break_end`) VALUES
(1, 1, '11:00:00', '11:20:00'),
(2, 2, '11:00:00', '11:20:00'),
(3, 3, '11:00:00', '11:20:00'),
(4, 4, '11:00:00', '11:20:00'),
(5, 5, '17:00:00', '17:20:00'),
(6, 6, '17:00:00', '17:20:00'),
(7, 7, '17:00:00', '17:20:00'),
(8, 8, '17:00:00', '17:20:00'),
(9, 9, '11:00:00', '11:20:00'),
(10, 10, '11:00:00', '11:20:00'),
(11, 11, '11:00:00', '11:20:00'),
(12, 12, '11:00:00', '11:20:00'),
(13, 13, '17:00:00', '17:20:00'),
(14, 14, '17:00:00', '17:20:00'),
(15, 15, '17:00:00', '17:20:00'),
(16, 16, '17:00:00', '17:20:00'),
(17, 17, '11:00:00', '11:20:00'),
(18, 18, '11:00:00', '11:20:00'),
(19, 19, '11:00:00', '11:20:00'),
(20, 20, '11:00:00', '11:20:00'),
(21, 21, '17:00:00', '17:20:00'),
(22, 22, '17:00:00', '17:20:00'),
(23, 23, '17:00:00', '17:20:00'),
(24, 24, '17:00:00', '17:20:00');

-- --------------------------------------------------------

--
-- Table structure for table `doctor_schedule_exceptions`
--

CREATE TABLE `doctor_schedule_exceptions` (
  `exception_id` int(10) UNSIGNED NOT NULL,
  `doctor_id` int(10) UNSIGNED NOT NULL,
  `exception_type` enum('leave','special_hours') NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ;

--
-- Dumping data for table `doctor_schedule_exceptions`
--

INSERT INTO `doctor_schedule_exceptions` (`exception_id`, `doctor_id`, `exception_type`, `start_date`, `end_date`, `start_time`, `end_time`, `reason`, `created_by`, `created_at`) VALUES
(1, 1, 'leave', '2026-12-10', '2026-12-10', NULL, NULL, 'Demo leave', 1, '2026-12-08 21:47:13'),
(2, 2, 'leave', '2026-12-10', '2026-12-10', NULL, NULL, 'Demo leave', 1, '2026-12-08 21:47:13'),
(3, 3, 'leave', '2026-12-10', '2026-12-10', NULL, NULL, 'Demo leave', 1, '2026-12-08 21:47:13'),
(4, 4, 'special_hours', '2026-12-11', '2026-12-11', '10:00:00', '12:00:00', 'Demo special hours', 1, '2026-12-08 21:47:13'),
(5, 5, 'special_hours', '2026-12-11', '2026-12-11', '10:00:00', '12:00:00', 'Demo special hours', 1, '2026-12-08 21:47:13'),
(6, 6, 'special_hours', '2026-12-11', '2026-12-11', '10:00:00', '12:00:00', 'Demo special hours', 1, '2026-12-08 21:47:13');

-- --------------------------------------------------------

--
-- Table structure for table `invoices`
--

CREATE TABLE `invoices` (
  `id` int(10) UNSIGNED NOT NULL,
  `patient_id` int(10) UNSIGNED DEFAULT NULL,
  `appointment_id` int(10) UNSIGNED DEFAULT NULL,
  `order_id` int(10) UNSIGNED DEFAULT NULL,
  `kind` enum('consultation','pharmacy') NOT NULL,
  `total` decimal(12,2) NOT NULL,
  `staff_id` int(10) UNSIGNED NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `invoices`
--

INSERT INTO `invoices` (`id`, `patient_id`, `appointment_id`, `order_id`, `kind`, `total`, `staff_id`, `created_at`) VALUES
(1, 1, 1, NULL, 'consultation', 800.00, 3, '2026-11-30 13:00:00'),
(2, 7, 4, NULL, 'consultation', 800.00, 3, '2026-12-08 22:57:56'),
(3, 2, 6, NULL, 'consultation', 1200.00, 3, '2026-11-30 13:00:00'),
(4, 8, 9, NULL, 'consultation', 1200.00, 3, '2026-12-08 22:57:56'),
(5, 3, 11, NULL, 'consultation', 900.00, 3, '2026-11-30 13:00:00'),
(6, 9, 14, NULL, 'consultation', 900.00, 3, '2026-12-08 22:57:56'),
(7, 4, 16, NULL, 'consultation', 1000.00, 3, '2026-11-30 13:00:00'),
(8, 10, 19, NULL, 'consultation', 1000.00, 3, '2026-12-08 22:57:56'),
(9, 5, 21, NULL, 'consultation', 1200.00, 3, '2026-11-30 13:00:00'),
(10, 1, 24, NULL, 'consultation', 1200.00, 3, '2026-12-08 22:57:56'),
(11, 6, 26, NULL, 'consultation', 1100.00, 3, '2026-11-30 13:00:00'),
(12, 2, 29, NULL, 'consultation', 1100.00, 3, '2026-12-08 22:57:56'),
(13, 1, NULL, 1, 'pharmacy', 19.00, 4, '2026-12-08 22:57:56'),
(14, 31, 31, NULL, 'consultation', 800.00, 1, '2026-12-08 23:22:15'),
(15, 31, NULL, 4, 'pharmacy', 12.00, 4, '2026-12-08 23:39:03');

-- --------------------------------------------------------

--
-- Table structure for table `invoice_items`
--

CREATE TABLE `invoice_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `invoice_id` int(10) UNSIGNED NOT NULL,
  `description` varchar(200) NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `invoice_items`
--

INSERT INTO `invoice_items` (`id`, `invoice_id`, `description`, `quantity`, `price`) VALUES
(1, 1, 'Consultation', 1, 800.00),
(2, 2, 'Consultation', 1, 800.00),
(3, 3, 'Consultation', 1, 1200.00),
(4, 4, 'Consultation', 1, 1200.00),
(5, 5, 'Consultation', 1, 900.00),
(6, 6, 'Consultation', 1, 900.00),
(7, 7, 'Consultation', 1, 1000.00),
(8, 8, 'Consultation', 1, 1000.00),
(9, 9, 'Consultation', 1, 1200.00),
(10, 10, 'Consultation', 1, 1200.00),
(11, 11, 'Consultation', 1, 1100.00),
(12, 12, 'Consultation', 1, 1100.00),
(13, 13, 'V6 Demo Medicine 03', 1, 19.00),
(14, 14, 'Consultation', 1, 800.00),
(15, 15, 'Napa', 1, 12.00);

-- --------------------------------------------------------

--
-- Table structure for table `login_attempts`
--

CREATE TABLE `login_attempts` (
  `attempt_id` int(10) UNSIGNED NOT NULL,
  `username` varchar(50) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `failed_attempts` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `window_started_at` datetime NOT NULL DEFAULT current_timestamp(),
  `locked_until` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `login_attempts`
--

INSERT INTO `login_attempts` (`attempt_id`, `username`, `ip_address`, `failed_attempts`, `window_started_at`, `locked_until`) VALUES
(1, 'shojib@gmail.com', '::1', 1, '2026-12-05 18:24:35', NULL),
(3, 'demo.patient09', '::1', 1, '2026-12-08 17:09:13', NULL),
(4, 'demo_patient09', '::1', 1, '2026-12-08 17:09:25', NULL),
(5, 'demo.patient01@example.test', '::1', 2, '2026-12-08 17:10:24', NULL),
(6, 'demo patient 01', '::1', 1, '2026-12-08 17:10:35', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `medicines`
--

CREATE TABLE `medicines` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `generic_name` varchar(150) NOT NULL,
  `category` varchar(100) NOT NULL,
  `strength` varchar(80) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `rx_required` tinyint(4) NOT NULL DEFAULT 0,
  `reorder_level` int(10) UNSIGNED NOT NULL DEFAULT 10,
  `active` tinyint(4) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `medicines`
--

INSERT INTO `medicines` (`id`, `name`, `generic_name`, `category`, `strength`, `price`, `rx_required`, `reorder_level`, `active`) VALUES
(10, 'V6 Demo Medicine 01', 'Fictional product', 'Demonstration liquids', 'Demo strength', 13.00, 0, 10, 1),
(11, 'V6 Demo Medicine 02', 'Fictional product', 'Demonstration topical', 'Demo strength', 16.00, 0, 10, 1),
(12, 'V6 Demo Medicine 03', 'Fictional product', 'Demonstration tablets', 'Demo strength', 19.00, 1, 10, 1),
(13, 'V6 Demo Medicine 04', 'Fictional product', 'Demonstration liquids', 'Demo strength', 22.00, 0, 10, 1),
(14, 'V6 Demo Medicine 05', 'Fictional product', 'Demonstration topical', 'Demo strength', 25.00, 0, 10, 1),
(15, 'V6 Demo Medicine 06', 'Fictional product', 'Demonstration tablets', 'Demo strength', 28.00, 1, 10, 1),
(16, 'V6 Demo Medicine 07', 'Fictional product', 'Demonstration liquids', 'Demo strength', 31.00, 0, 10, 1),
(17, 'V6 Demo Medicine 08', 'Fictional product', 'Demonstration topical', 'Demo strength', 34.00, 0, 10, 1),
(18, 'V6 Demo Medicine 09', 'Fictional product', 'Demonstration tablets', 'Demo strength', 37.00, 1, 10, 1),
(19, 'V6 Demo Medicine 10', 'Fictional product', 'Demonstration liquids', 'Demo strength', 40.00, 0, 10, 1),
(20, 'V6 Demo Medicine 11', 'Fictional product', 'Demonstration topical', 'Demo strength', 43.00, 0, 10, 1),
(21, 'V6 Demo Medicine 12', 'Fictional product', 'Demonstration tablets', 'Demo strength', 46.00, 1, 10, 1),
(22, 'V6 Demo Medicine 13', 'Fictional product', 'Demonstration liquids', 'Demo strength', 49.00, 0, 10, 1),
(23, 'V6 Demo Medicine 14', 'Fictional product', 'Demonstration topical', 'Demo strength', 52.00, 0, 10, 1),
(24, 'V6 Demo Medicine 15', 'Fictional product', 'Demonstration tablets', 'Demo strength', 55.00, 1, 10, 1),
(25, 'V6 Demo Medicine 16', 'Fictional product', 'Demonstration liquids', 'Demo strength', 58.00, 0, 10, 1),
(26, 'V6 Demo Medicine 17', 'Fictional product', 'Demonstration topical', 'Demo strength', 61.00, 0, 10, 1),
(27, 'V6 Demo Medicine 18', 'Fictional product', 'Demonstration tablets', 'Demo strength', 64.00, 1, 10, 1),
(28, 'V6 Demo Medicine 19', 'Fictional product', 'Demonstration liquids', 'Demo strength', 67.00, 0, 10, 1),
(29, 'V6 Demo Medicine 20', 'Fictional product', 'Demonstration topical', 'Demo strength', 70.00, 0, 10, 1),
(30, 'V6 Demo Medicine 21', 'Fictional product', 'Demonstration tablets', 'Demo strength', 73.00, 1, 10, 1),
(31, 'V6 Demo Medicine 22', 'Fictional product', 'Demonstration liquids', 'Demo strength', 76.00, 0, 10, 1),
(32, 'V6 Demo Medicine 23', 'Fictional product', 'Demonstration topical', 'Demo strength', 79.00, 0, 10, 1),
(33, 'V6 Demo Medicine 24', 'Fictional product', 'Demonstration tablets', 'Demo strength', 82.00, 1, 10, 1),
(34, 'V6 Demo Medicine 25', 'Fictional product', 'Demonstration liquids', 'Demo strength', 85.00, 0, 10, 1),
(35, 'V6 Demo Medicine 26', 'Fictional product', 'Demonstration topical', 'Demo strength', 88.00, 0, 10, 1),
(36, 'V6 Demo Medicine 27', 'Fictional product', 'Demonstration tablets', 'Demo strength', 91.00, 1, 10, 1),
(37, 'V6 Demo Medicine 28', 'Fictional product', 'Demonstration liquids', 'Demo strength', 94.00, 0, 10, 1),
(38, 'V6 Demo Medicine 29', 'Fictional product', 'Demonstration topical', 'Demo strength', 97.00, 0, 10, 1),
(39, 'V6 Demo Medicine 30', 'Fictional product', 'Demonstration tablets', 'Demo strength', 100.00, 1, 10, 1),
(40, 'Napa', 'Napa', 'Headache', '500', 12.00, 0, 10, 1);

-- --------------------------------------------------------

--
-- Table structure for table `medicine_batches`
--

CREATE TABLE `medicine_batches` (
  `id` int(10) UNSIGNED NOT NULL,
  `medicine_id` int(10) UNSIGNED NOT NULL,
  `supplier_id` int(10) UNSIGNED NOT NULL,
  `batch_no` varchar(80) NOT NULL,
  `expiry` date NOT NULL,
  `cost` decimal(10,2) NOT NULL,
  `received` int(10) UNSIGNED NOT NULL,
  `available` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `medicine_batches`
--

INSERT INTO `medicine_batches` (`id`, `medicine_id`, `supplier_id`, `batch_no`, `expiry`, `cost`, `received`, `available`) VALUES
(9, 10, 2, 'DEMO-01', '2027-06-07', 5.00, 81, 81),
(10, 11, 2, 'DEMO-02', '2027-06-08', 5.00, 82, 82),
(11, 12, 2, 'DEMO-03', '2027-06-09', 5.00, 83, 82),
(12, 13, 2, 'DEMO-04', '2027-06-10', 5.00, 84, 84),
(13, 14, 2, 'DEMO-05', '2027-06-11', 5.00, 85, 85),
(14, 15, 2, 'DEMO-06', '2026-12-23', 5.00, 86, 86),
(15, 16, 2, 'DEMO-07', '2027-06-13', 5.00, 4, 4),
(16, 17, 2, 'DEMO-08', '2027-06-14', 5.00, 88, 88),
(17, 18, 2, 'DEMO-09', '2027-06-15', 5.00, 89, 89),
(18, 19, 2, 'DEMO-10', '2027-06-16', 5.00, 0, 0),
(19, 20, 2, 'DEMO-11', '2026-12-03', 5.00, 91, 91),
(20, 21, 2, 'DEMO-12', '2026-12-23', 5.00, 92, 92),
(21, 22, 2, 'DEMO-13', '2027-06-19', 5.00, 93, 93),
(22, 23, 2, 'DEMO-14', '2027-06-20', 5.00, 4, 4),
(23, 24, 2, 'DEMO-15', '2027-06-21', 5.00, 95, 95),
(24, 25, 2, 'DEMO-16', '2027-06-22', 5.00, 96, 96),
(25, 26, 2, 'DEMO-17', '2027-06-23', 5.00, 97, 97),
(26, 27, 2, 'DEMO-18', '2026-12-23', 5.00, 98, 98),
(27, 28, 2, 'DEMO-19', '2027-06-25', 5.00, 99, 99),
(28, 29, 2, 'DEMO-20', '2027-06-26', 5.00, 0, 0),
(29, 30, 2, 'DEMO-21', '2027-06-27', 5.00, 4, 4),
(30, 31, 2, 'DEMO-22', '2026-12-03', 5.00, 102, 102),
(31, 32, 2, 'DEMO-23', '2027-06-29', 5.00, 103, 103),
(32, 33, 2, 'DEMO-24', '2026-12-23', 5.00, 104, 104),
(33, 34, 2, 'DEMO-25', '2027-07-01', 5.00, 105, 105),
(34, 35, 2, 'DEMO-26', '2027-07-02', 5.00, 106, 106),
(35, 36, 2, 'DEMO-27', '2027-07-03', 5.00, 107, 107),
(36, 37, 2, 'DEMO-28', '2027-07-04', 5.00, 4, 4),
(37, 38, 2, 'DEMO-29', '2027-07-05', 5.00, 109, 109),
(38, 39, 2, 'DEMO-30', '2026-12-23', 5.00, 0, 0),
(39, 40, 3, 'Test-RESTOCK-07', '2026-12-31', 12.00, 1, 0),
(40, 40, 3, 'TEST-1', '2026-12-31', 12.00, 10, 10);

-- --------------------------------------------------------

--
-- Table structure for table `medicine_orders`
--

CREATE TABLE `medicine_orders` (
  `id` int(10) UNSIGNED NOT NULL,
  `patient_id` int(10) UNSIGNED DEFAULT NULL,
  `status` enum('pending','approved','completed','cancelled','rejected') NOT NULL DEFAULT 'pending',
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `medicine_orders`
--

INSERT INTO `medicine_orders` (`id`, `patient_id`, `status`, `created_at`) VALUES
(1, 1, 'completed', '2026-12-08 22:57:56'),
(2, 1, 'pending', '2026-12-08 22:57:56'),
(3, NULL, 'pending', '2026-12-08 22:57:56'),
(4, 31, 'completed', '2026-12-08 23:34:55');

-- --------------------------------------------------------

--
-- Table structure for table `medicine_order_items`
--

CREATE TABLE `medicine_order_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_id` int(10) UNSIGNED NOT NULL,
  `medicine_id` int(10) UNSIGNED NOT NULL,
  `prescription_item_id` int(10) UNSIGNED DEFAULT NULL,
  `quantity` int(10) UNSIGNED NOT NULL,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `medicine_order_items`
--

INSERT INTO `medicine_order_items` (`id`, `order_id`, `medicine_id`, `prescription_item_id`, `quantity`, `price`) VALUES
(1, 1, 12, 1, 1, 19.00),
(2, 2, 10, NULL, 2, 13.00),
(3, 3, 11, NULL, 2, 16.00),
(4, 4, 40, 7, 1, 12.00);

-- --------------------------------------------------------

--
-- Table structure for table `medicine_order_status_history`
--

CREATE TABLE `medicine_order_status_history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` int(10) UNSIGNED NOT NULL,
  `status` varchar(30) NOT NULL,
  `staff_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `medicine_order_status_history`
--

INSERT INTO `medicine_order_status_history` (`id`, `order_id`, `status`, `staff_id`, `created_at`) VALUES
(1, 1, 'completed', 4, '2026-12-08 22:57:56'),
(2, 2, 'pending', 4, '2026-12-08 22:57:56'),
(3, 3, 'pending', 4, '2026-12-08 22:57:56'),
(4, 4, 'pending', NULL, '2026-12-08 23:34:55'),
(5, 4, 'approved', 4, '2026-12-08 23:35:45'),
(6, 4, 'completed', 4, '2026-12-08 23:39:03');

-- --------------------------------------------------------

--
-- Table structure for table `patients`
--

CREATE TABLE `patients` (
  `patient_id` int(10) UNSIGNED NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `date_of_birth` date NOT NULL,
  `gender` enum('male','female','other','prefer_not_to_say') NOT NULL,
  `phone_number` varchar(20) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `registration_source` varchar(30) NOT NULL DEFAULT 'receptionist',
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `updated_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `patients`
--

INSERT INTO `patients` (`patient_id`, `full_name`, `date_of_birth`, `gender`, `phone_number`, `email`, `address`, `status`, `registration_source`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 'Ayesha Rahman (Demo 01)', '1960-01-01', 'female', '01000000001', 'demo.patient01@example.test', 'Fictional demo address 01, Dhaka', 'active', 'receptionist', 3, 3, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(2, 'Mahmud Hasan (Demo 02)', '1967-02-02', 'male', '01000000002', 'demo.patient02@example.test', 'Fictional demo address 02, Dhaka', 'active', 'receptionist', 3, 3, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(3, 'Rima Ahmed (Demo 03)', '1974-03-03', 'female', '01000000003', 'demo.patient03@example.test', 'Fictional demo address 03, Dhaka', 'active', 'receptionist', 3, 3, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(4, 'Rafi Islam (Demo 04)', '1981-04-04', 'male', '01000000004', 'demo.patient04@example.test', 'Fictional demo address 04, Dhaka', 'active', 'receptionist', 3, 3, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(5, 'Samira Chowdhury (Demo 05)', '1988-05-05', 'female', '01000000005', 'demo.patient05@example.test', 'Fictional demo address 05, Dhaka', 'active', 'receptionist', 3, 3, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(6, 'Imran Rahman (Demo 06)', '1995-06-06', 'male', '01000000006', 'demo.patient06@example.test', 'Fictional demo address 06, Dhaka', 'active', 'receptionist', 3, 3, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(7, 'Nabila Hasan (Demo 07)', '2002-07-07', 'female', '01000000007', 'demo.patient07@example.test', 'Fictional demo address 07, Dhaka', 'active', 'receptionist', 3, 3, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(8, 'Hasib Ahmed (Demo 08)', '2009-08-08', 'male', '01000000008', 'demo.patient08@example.test', 'Fictional demo address 08, Dhaka', 'active', 'receptionist', 3, 3, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(9, 'Tania Islam (Demo 09)', '2016-09-09', 'female', '01000000009', 'demo.patient09@example.test', 'Fictional demo address 09, Dhaka', 'active', 'receptionist', 3, 3, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(10, 'Fahim Chowdhury (Demo 10)', '1961-10-10', 'male', '01000000010', 'demo.patient10@example.test', 'Fictional demo address 10, Dhaka', 'active', 'receptionist', 3, 3, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(11, 'Mitu Rahman (Demo 11)', '1968-11-11', 'female', '01000000011', 'demo.patient11@example.test', 'Fictional demo address 11, Dhaka', 'active', 'receptionist', 3, 3, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(12, 'Sajid Hasan (Demo 12)', '1975-12-12', 'male', '01000000012', 'demo.patient12@example.test', 'Fictional demo address 12, Dhaka', 'active', 'receptionist', 3, 3, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(13, 'Farzana Ahmed (Demo 13)', '1982-01-13', 'female', '01000000013', 'demo.patient13@example.test', 'Fictional demo address 13, Dhaka', 'active', 'receptionist', 3, 3, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(14, 'Nayeem Islam (Demo 14)', '1989-02-14', 'male', '01000000014', 'demo.patient14@example.test', 'Fictional demo address 14, Dhaka', 'active', 'receptionist', 3, 3, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(15, 'Rupa Chowdhury (Demo 15)', '1996-03-15', 'female', '01000000015', 'demo.patient15@example.test', 'Fictional demo address 15, Dhaka', 'active', 'receptionist', 3, 3, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(16, 'Rashed Rahman (Demo 16)', '2003-04-16', 'male', '01000000016', 'demo.patient16@example.test', 'Fictional demo address 16, Dhaka', 'active', 'receptionist', 3, 3, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(17, 'Jannat Hasan (Demo 17)', '2010-05-17', 'female', '01000000017', 'demo.patient17@example.test', 'Fictional demo address 17, Dhaka', 'active', 'receptionist', 3, 3, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(18, 'Siam Ahmed (Demo 18)', '2017-06-18', 'male', '01000000018', 'demo.patient18@example.test', 'Fictional demo address 18, Dhaka', 'active', 'receptionist', 3, 3, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(19, 'Lamia Islam (Demo 19)', '1962-07-19', 'female', '01000000019', 'demo.patient19@example.test', 'Fictional demo address 19, Dhaka', 'active', 'receptionist', 3, 3, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(20, 'Omar Chowdhury (Demo 20)', '1969-08-20', 'male', '01000000020', 'demo.patient20@example.test', 'Fictional demo address 20, Dhaka', 'active', 'receptionist', 3, 3, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(21, 'Ayesha Rahman (Demo 21)', '1976-09-21', 'female', '01000000021', 'demo.patient21@example.test', 'Fictional demo address 21, Dhaka', 'active', 'receptionist', 3, 3, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(22, 'Mahmud Hasan (Demo 22)', '1983-10-22', 'male', '01000000022', 'demo.patient22@example.test', 'Fictional demo address 22, Dhaka', 'active', 'receptionist', 3, 3, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(23, 'Rima Ahmed (Demo 23)', '1990-11-23', 'female', '01000000023', 'demo.patient23@example.test', 'Fictional demo address 23, Dhaka', 'active', 'receptionist', 3, 3, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(24, 'Rafi Islam (Demo 24)', '1997-12-24', 'male', '01000000024', 'demo.patient24@example.test', 'Fictional demo address 24, Dhaka', 'active', 'receptionist', 3, 3, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(25, 'Samira Chowdhury (Demo 25)', '2004-01-25', 'female', '01000000025', 'demo.patient25@example.test', 'Fictional demo address 25, Dhaka', 'active', 'receptionist', 3, 3, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(26, 'Imran Rahman (Demo 26)', '2011-02-26', 'male', '01000000026', 'demo.patient26@example.test', 'Fictional demo address 26, Dhaka', 'active', 'receptionist', 3, 3, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(27, 'Nabila Hasan (Demo 27)', '2018-03-27', 'female', '01000000027', 'demo.patient27@example.test', 'Fictional demo address 27, Dhaka', 'active', 'receptionist', 3, 3, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(28, 'Hasib Ahmed (Demo 28)', '1963-04-01', 'male', '01000000028', 'demo.patient28@example.test', 'Fictional demo address 28, Dhaka', 'active', 'receptionist', 3, 3, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(29, 'Tania Islam (Demo 29)', '1970-05-02', 'female', '01000000029', 'demo.patient29@example.test', 'Fictional demo address 29, Dhaka', 'active', 'receptionist', 3, 3, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(30, 'Fahim Chowdhury (Demo 30)', '1977-06-03', 'male', '01000000030', 'demo.patient30@example.test', 'Fictional demo address 30, Dhaka', 'active', 'receptionist', 3, 3, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(31, 'Siraj', '2006-04-10', 'male', '01745632814', 'siraj@gmail.com', '345', 'active', 'portal', NULL, NULL, '2026-12-08 23:13:03', '2026-12-08 23:13:03');

-- --------------------------------------------------------

--
-- Table structure for table `patient_accounts`
--

CREATE TABLE `patient_accounts` (
  `id` int(10) UNSIGNED NOT NULL,
  `patient_id` int(10) UNSIGNED NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `active` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patient_accounts`
--

INSERT INTO `patient_accounts` (`id`, `patient_id`, `email`, `password_hash`, `active`, `created_at`) VALUES
(1, 1, 'demo.patient01@example.test', '$2y$12$OXbOziE3UpAG2E5fi7BCLOGgzHrinuIP0DPs42wj3z1x0mERCXE36', 1, '2026-12-08 22:57:56'),
(2, 2, 'demo.patient02@example.test', '$2y$12$OXbOziE3UpAG2E5fi7BCLOGgzHrinuIP0DPs42wj3z1x0mERCXE36', 1, '2026-12-08 22:57:56'),
(3, 3, 'demo.patient03@example.test', '$2y$12$OXbOziE3UpAG2E5fi7BCLOGgzHrinuIP0DPs42wj3z1x0mERCXE36', 1, '2026-12-08 22:57:56'),
(4, 4, 'demo.patient04@example.test', '$2y$12$OXbOziE3UpAG2E5fi7BCLOGgzHrinuIP0DPs42wj3z1x0mERCXE36', 1, '2026-12-08 22:57:56'),
(5, 5, 'demo.patient05@example.test', '$2y$12$OXbOziE3UpAG2E5fi7BCLOGgzHrinuIP0DPs42wj3z1x0mERCXE36', 1, '2026-12-08 22:57:56'),
(6, 6, 'demo.patient06@example.test', '$2y$12$OXbOziE3UpAG2E5fi7BCLOGgzHrinuIP0DPs42wj3z1x0mERCXE36', 1, '2026-12-08 22:57:56'),
(7, 7, 'demo.patient07@example.test', '$2y$12$OXbOziE3UpAG2E5fi7BCLOGgzHrinuIP0DPs42wj3z1x0mERCXE36', 1, '2026-12-08 22:57:56'),
(8, 8, 'demo.patient08@example.test', '$2y$12$OXbOziE3UpAG2E5fi7BCLOGgzHrinuIP0DPs42wj3z1x0mERCXE36', 1, '2026-12-08 22:57:56'),
(9, 9, 'demo.patient09@example.test', '$2y$12$OXbOziE3UpAG2E5fi7BCLOGgzHrinuIP0DPs42wj3z1x0mERCXE36', 1, '2026-12-08 22:57:56'),
(10, 10, 'demo.patient10@example.test', '$2y$12$OXbOziE3UpAG2E5fi7BCLOGgzHrinuIP0DPs42wj3z1x0mERCXE36', 1, '2026-12-08 22:57:56'),
(11, 31, 'siraj@gmail.com', '$2y$10$EfMnizLEcf0LMme/vbl.POHmeGFA4Fq04S8PQavz/TGtfoNtttFMm', 1, '2026-12-08 23:13:04');

-- --------------------------------------------------------

--
-- Table structure for table `patient_change_history`
--

CREATE TABLE `patient_change_history` (
  `history_id` bigint(20) UNSIGNED NOT NULL,
  `patient_id` int(10) UNSIGNED NOT NULL,
  `changed_by` int(10) UNSIGNED DEFAULT NULL,
  `field_name` varchar(50) NOT NULL,
  `changed_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `patient_change_history`
--

INSERT INTO `patient_change_history` (`history_id`, `patient_id`, `changed_by`, `field_name`, `changed_at`) VALUES
(1, 1, 3, 'address', '2026-12-08 21:47:13'),
(2, 2, 3, 'phone_number', '2026-12-08 21:47:13'),
(3, 3, 3, 'address', '2026-12-08 21:47:13'),
(4, 4, 3, 'phone_number', '2026-12-08 21:47:13'),
(5, 5, 3, 'address', '2026-12-08 21:47:13'),
(6, 6, 3, 'phone_number', '2026-12-08 21:47:13'),
(7, 7, 3, 'address', '2026-12-08 21:47:13'),
(8, 8, 3, 'phone_number', '2026-12-08 21:47:13');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(10) UNSIGNED NOT NULL,
  `invoice_id` int(10) UNSIGNED NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `method` enum('cash','card_recorded','mobile_recorded','demo_online') NOT NULL,
  `staff_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `invoice_id`, `amount`, `method`, `staff_id`, `created_at`) VALUES
(1, 1, 800.00, 'cash', 3, '2026-11-30 13:00:00'),
(2, 3, 600.00, 'cash', 3, '2026-11-30 13:00:00'),
(3, 7, 1000.00, 'cash', 3, '2026-11-30 13:00:00'),
(4, 9, 600.00, 'cash', 3, '2026-11-30 13:00:00'),
(5, 13, 19.00, 'cash', 4, '2026-12-08 22:57:56'),
(6, 14, 800.00, 'cash', 1, '2026-12-08 23:22:34'),
(7, 15, 12.00, 'demo_online', NULL, '2026-12-08 23:39:44');

-- --------------------------------------------------------

--
-- Table structure for table `prescriptions`
--

CREATE TABLE `prescriptions` (
  `id` int(10) UNSIGNED NOT NULL,
  `consultation_id` int(10) UNSIGNED NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `prescriptions`
--

INSERT INTO `prescriptions` (`id`, `consultation_id`, `created_at`) VALUES
(1, 1, '2026-11-30 09:15:00'),
(2, 2, '2026-11-30 15:20:00'),
(3, 3, '2026-11-30 09:15:00'),
(4, 4, '2026-11-30 15:20:00'),
(5, 5, '2026-11-30 09:20:00'),
(6, 6, '2026-11-30 15:20:00'),
(7, 7, '2026-12-08 23:30:26');

-- --------------------------------------------------------

--
-- Table structure for table `prescription_dispensing_records`
--

CREATE TABLE `prescription_dispensing_records` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `prescription_item_id` int(10) UNSIGNED NOT NULL,
  `order_id` int(10) UNSIGNED NOT NULL,
  `batch_id` int(10) UNSIGNED NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL,
  `staff_id` int(10) UNSIGNED NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `prescription_dispensing_records`
--

INSERT INTO `prescription_dispensing_records` (`id`, `prescription_item_id`, `order_id`, `batch_id`, `quantity`, `staff_id`, `created_at`) VALUES
(1, 1, 1, 11, 1, 4, '2026-12-08 22:57:56'),
(2, 7, 4, 39, 1, 4, '2026-12-08 23:39:03');

-- --------------------------------------------------------

--
-- Table structure for table `prescription_items`
--

CREATE TABLE `prescription_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `prescription_id` int(10) UNSIGNED NOT NULL,
  `medicine_id` int(10) UNSIGNED NOT NULL,
  `instructions` varchar(500) NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL,
  `dispensed` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `prescription_items`
--

INSERT INTO `prescription_items` (`id`, `prescription_id`, `medicine_id`, `instructions`, `quantity`, `dispensed`) VALUES
(1, 1, 12, 'Fictional product and instructions for academic testing only', 2, 1),
(2, 2, 12, 'Fictional product and instructions for academic testing only', 2, 0),
(3, 3, 12, 'Fictional product and instructions for academic testing only', 2, 0),
(4, 4, 12, 'Fictional product and instructions for academic testing only', 2, 0),
(5, 5, 12, 'Fictional product and instructions for academic testing only', 2, 0),
(6, 6, 12, 'Fictional product and instructions for academic testing only', 2, 0),
(7, 7, 40, '3 per day', 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `purchases`
--

CREATE TABLE `purchases` (
  `id` int(10) UNSIGNED NOT NULL,
  `supplier_id` int(10) UNSIGNED NOT NULL,
  `staff_id` int(10) UNSIGNED NOT NULL,
  `status` enum('pending','received','cancelled') NOT NULL DEFAULT 'pending',
  `created_at` datetime DEFAULT current_timestamp(),
  `received_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `purchases`
--

INSERT INTO `purchases` (`id`, `supplier_id`, `staff_id`, `status`, `created_at`, `received_at`) VALUES
(1, 2, 4, 'pending', '2026-12-08 22:57:56', NULL),
(2, 3, 4, 'received', '2026-12-08 23:01:58', '2026-12-08 23:02:07');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_items`
--

CREATE TABLE `purchase_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `purchase_id` int(10) UNSIGNED NOT NULL,
  `medicine_id` int(10) UNSIGNED NOT NULL,
  `batch_no` varchar(80) NOT NULL,
  `expiry` date NOT NULL,
  `cost` decimal(10,2) NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `purchase_items`
--

INSERT INTO `purchase_items` (`id`, `purchase_id`, `medicine_id`, `batch_no`, `expiry`, `cost`, `quantity`) VALUES
(1, 1, 16, 'DEMO-RESTOCK-07', '2027-06-06', 5.00, 50),
(2, 2, 40, 'Test-RESTOCK-07', '2026-12-31', 12.00, 1);

-- --------------------------------------------------------

--
-- Table structure for table `queue_tokens`
--

CREATE TABLE `queue_tokens` (
  `id` int(10) UNSIGNED NOT NULL,
  `appointment_id` int(10) UNSIGNED NOT NULL,
  `doctor_id` int(10) UNSIGNED NOT NULL,
  `visit_date` date NOT NULL,
  `token` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `queue_tokens`
--

INSERT INTO `queue_tokens` (`id`, `appointment_id`, `doctor_id`, `visit_date`, `token`) VALUES
(1, 1, 1, '2026-11-30', 1),
(2, 6, 2, '2026-11-30', 1),
(3, 11, 3, '2026-11-30', 1),
(4, 16, 4, '2026-11-30', 1),
(5, 21, 5, '2026-11-30', 1),
(6, 26, 6, '2026-11-30', 1),
(7, 32, 1, '2026-12-08', 1);

-- --------------------------------------------------------

--
-- Table structure for table `stock_movements`
--

CREATE TABLE `stock_movements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `batch_id` int(10) UNSIGNED NOT NULL,
  `delta` int(11) NOT NULL,
  `reason` varchar(100) NOT NULL,
  `staff_id` int(10) UNSIGNED NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stock_movements`
--

INSERT INTO `stock_movements` (`id`, `batch_id`, `delta`, `reason`, `staff_id`, `created_at`) VALUES
(9, 9, 81, 'demo opening balance', 4, '2026-12-08 22:57:56'),
(10, 10, 82, 'demo opening balance', 4, '2026-12-08 22:57:56'),
(11, 11, 83, 'demo opening balance', 4, '2026-12-08 22:57:56'),
(12, 12, 84, 'demo opening balance', 4, '2026-12-08 22:57:56'),
(13, 13, 85, 'demo opening balance', 4, '2026-12-08 22:57:56'),
(14, 14, 86, 'demo opening balance', 4, '2026-12-08 22:57:56'),
(15, 15, 4, 'demo opening balance', 4, '2026-12-08 22:57:56'),
(16, 16, 88, 'demo opening balance', 4, '2026-12-08 22:57:56'),
(17, 17, 89, 'demo opening balance', 4, '2026-12-08 22:57:56'),
(18, 18, 0, 'demo opening balance', 4, '2026-12-08 22:57:56'),
(19, 19, 91, 'demo opening balance', 4, '2026-12-08 22:57:56'),
(20, 20, 92, 'demo opening balance', 4, '2026-12-08 22:57:56'),
(21, 21, 93, 'demo opening balance', 4, '2026-12-08 22:57:56'),
(22, 22, 4, 'demo opening balance', 4, '2026-12-08 22:57:56'),
(23, 23, 95, 'demo opening balance', 4, '2026-12-08 22:57:56'),
(24, 24, 96, 'demo opening balance', 4, '2026-12-08 22:57:56'),
(25, 25, 97, 'demo opening balance', 4, '2026-12-08 22:57:56'),
(26, 26, 98, 'demo opening balance', 4, '2026-12-08 22:57:56'),
(27, 27, 99, 'demo opening balance', 4, '2026-12-08 22:57:56'),
(28, 28, 0, 'demo opening balance', 4, '2026-12-08 22:57:56'),
(29, 29, 4, 'demo opening balance', 4, '2026-12-08 22:57:56'),
(30, 30, 102, 'demo opening balance', 4, '2026-12-08 22:57:56'),
(31, 31, 103, 'demo opening balance', 4, '2026-12-08 22:57:56'),
(32, 32, 104, 'demo opening balance', 4, '2026-12-08 22:57:56'),
(33, 33, 105, 'demo opening balance', 4, '2026-12-08 22:57:56'),
(34, 34, 106, 'demo opening balance', 4, '2026-12-08 22:57:56'),
(35, 35, 107, 'demo opening balance', 4, '2026-12-08 22:57:56'),
(36, 36, 4, 'demo opening balance', 4, '2026-12-08 22:57:56'),
(37, 37, 109, 'demo opening balance', 4, '2026-12-08 22:57:56'),
(38, 38, 0, 'demo opening balance', 4, '2026-12-08 22:57:56'),
(39, 11, -1, 'order 1', 4, '2026-12-08 22:57:56'),
(40, 39, 1, 'purchase 2', 4, '2026-12-08 23:02:07'),
(41, 40, 10, 'receipt', 4, '2026-12-08 23:03:02'),
(42, 39, -1, 'order 4', 4, '2026-12-08 23:39:03');

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `contact` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `suppliers`
--

INSERT INTO `suppliers` (`id`, `name`, `contact`) VALUES
(2, 'V6 Demo Supplier', 'Fictional supplier — example.test'),
(3, 'Siraj', '01234567891');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('admin','receptionist','doctor','pharmacist') NOT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `last_login_at` datetime DEFAULT NULL,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `username`, `email`, `password_hash`, `role`, `status`, `last_login_at`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'admin@clinic.local', '$2y$10$ObZHyD1LzzFwmAyOjYrN9.uqo9RM1l2BdpOhdeRdQ6W.E25WoD7AS', 'admin', 'active', '2026-12-08 23:27:25', NULL, '2026-12-06 00:05:18', '2026-12-08 23:27:25'),
(2, 'demo_admin', 'demo_admin@example.test', '$2y$12$QWljuyfxMqab/pMdbsRLOuknb3ifCMrX4FGtVkSAn7gQphO9.w3/q', 'admin', 'active', NULL, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(3, 'demo_reception', 'demo_reception@example.test', '$2y$12$lkJKJQ4I0Ivv8ndXcRHctOkF2NP5QzGp3N0GKtmk5HWriyF2nekgq', 'receptionist', 'active', '2026-12-08 22:07:21', 1, '2026-12-08 21:47:13', '2026-12-08 22:07:21'),
(4, 'demo_pharmacy', 'demo_pharmacy@example.test', '$2y$12$3zINt8JazEbY5i.XPF9raOv7IwZx0brig54iZ7/kLJIn4rlnxxUty', 'pharmacist', 'active', '2026-12-08 23:38:47', 1, '2026-12-08 21:47:13', '2026-12-08 23:38:47'),
(5, 'demo_inactive', 'demo_inactive@example.test', '$2y$12$jsgoqeQcC4Eceg82QP4C3uII7/vlDeVo4lOL4unJG6SenG9Iligt2', 'receptionist', 'inactive', NULL, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(6, 'demo_dr_arif', 'demo_dr_arif@example.test', '$2y$12$fDHEeLr9XPvT6wR00aWM9e1Gg8HN3J1R4v8h99/tvrzT2aF8sZhui', 'doctor', 'active', '2026-12-08 23:28:53', 1, '2026-12-08 21:47:13', '2026-12-08 23:28:53'),
(7, 'demo_dr_nusrat', 'demo_dr_nusrat@example.test', '$2y$12$rJTTY1B1bcoC/QTo8BcVLeYNAWmf7QrmVMJUslWiUcMiHxPN6CFzy', 'doctor', 'active', NULL, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(8, 'demo_dr_farhan', 'demo_dr_farhan@example.test', '$2y$12$0zwPl0n5NGv.tra4A31cc.ZeNwB7dDIqtVMB0hsVmE9t06q8NBc62', 'doctor', 'active', NULL, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(9, 'demo_dr_sadia', 'demo_dr_sadia@example.test', '$2y$12$E3lWOLPxNrYmK9OmktIKtOi097HAWRhhihSPNqtJHr4gHQ44o6z4q', 'doctor', 'active', NULL, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(10, 'demo_dr_tanvir', 'demo_dr_tanvir@example.test', '$2y$12$7FlUBDx4xX1DP08DuOT8IOHqRchep1ehbnIpvVN.FMc76YfQnEVN2', 'doctor', 'active', NULL, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(11, 'demo_dr_maliha', 'demo_dr_maliha@example.test', '$2y$12$rxylJ/XLflC8BM1B6kiRaukR6JjOhRfN4L1nNa2zlLzZ/BqvvcyFC', 'doctor', 'active', NULL, 1, '2026-12-08 21:47:13', '2026-12-08 21:47:13'),
(12, 'demo_v6_reception', 'demo_v6_reception@example.test', '$2y$12$OXbOziE3UpAG2E5fi7BCLOGgzHrinuIP0DPs42wj3z1x0mERCXE36', 'receptionist', 'active', NULL, NULL, '2026-12-08 22:57:56', '2026-12-08 22:57:56'),
(13, 'demo_v6_pharmacy', 'demo_v6_pharmacy@example.test', '$2y$12$OXbOziE3UpAG2E5fi7BCLOGgzHrinuIP0DPs42wj3z1x0mERCXE36', 'pharmacist', 'active', NULL, NULL, '2026-12-08 22:57:56', '2026-12-08 22:57:56');

-- --------------------------------------------------------

--
-- Table structure for table `v6_audit`
--

CREATE TABLE `v6_audit` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `staff_id` int(10) UNSIGNED DEFAULT NULL,
  `patient_id` int(10) UNSIGNED DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `entity_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `v6_audit`
--

INSERT INTO `v6_audit` (`id`, `staff_id`, `patient_id`, `action`, `entity_id`, `created_at`) VALUES
(1, 4, 1, 'demo_order_completed', 1, '2026-12-08 22:57:56'),
(2, 4, NULL, 'medicine_created', 40, '2026-12-08 22:59:24'),
(3, 4, NULL, 'supplier_created', 3, '2026-12-08 23:00:33'),
(4, 4, NULL, 'purchase_created', 2, '2026-12-08 23:01:58'),
(5, 4, NULL, 'purchase_received', 2, '2026-12-08 23:02:07'),
(6, 4, NULL, 'stock_received', 40, '2026-12-08 23:03:02'),
(7, NULL, NULL, 'patient_registered', 31, '2026-12-08 23:13:04'),
(8, NULL, 31, 'appointment_booked', 31, '2026-12-08 23:13:45'),
(9, 1, NULL, 'appointment_confirmed', 31, '2026-12-08 23:17:08'),
(10, 1, NULL, 'invoice_created', 14, '2026-12-08 23:22:15'),
(11, 1, NULL, 'payment_recorded', 14, '2026-12-08 23:22:34'),
(12, NULL, 31, 'appointment_booked', 32, '2026-12-08 23:27:03'),
(13, 1, NULL, 'appointment_confirmed', 32, '2026-12-08 23:28:08'),
(14, 1, NULL, 'appointment_checked_in', 32, '2026-12-08 23:28:22'),
(15, 6, NULL, 'appointment_in_consultation', 32, '2026-12-08 23:29:41'),
(16, 6, NULL, 'consultation_completed', 7, '2026-12-08 23:30:26'),
(17, NULL, 31, 'order_created', 4, '2026-12-08 23:34:55'),
(18, 4, NULL, 'order_approved', 4, '2026-12-08 23:35:45'),
(19, 4, NULL, 'order_completed', 4, '2026-12-08 23:39:03'),
(20, NULL, 31, 'payment_recorded', 15, '2026-12-08 23:39:44');

-- --------------------------------------------------------

--
-- Table structure for table `v6_rate_limits`
--

CREATE TABLE `v6_rate_limits` (
  `bucket` char(64) NOT NULL,
  `attempts` int(11) NOT NULL,
  `expires_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `v6_rate_limits`
--

INSERT INTO `v6_rate_limits` (`bucket`, `attempts`, `expires_at`) VALUES
('00245cd2e4ea146923f033a88e8bffe41afda773652b24e49238cfe9666704c6', 3, '2026-12-08 23:46:01'),
('bc72b9d40d196ab801988b0ff199144920156c714a4a6ccc5cacad4e056d3ada', 2, '2026-12-08 23:27:20');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `doctor_id` (`doctor_id`,`visit_date`,`status`),
  ADD KEY `patient_id` (`patient_id`,`visit_date`);

--
-- Indexes for table `appointment_status_history`
--
ALTER TABLE `appointment_status_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `appointment_id` (`appointment_id`);

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`log_id`),
  ADD KEY `idx_audit_user` (`user_id`),
  ADD KEY `idx_audit_action` (`action`),
  ADD KEY `idx_audit_created` (`created_at`),
  ADD KEY `idx_audit_entity` (`entity_type`,`entity_id`);

--
-- Indexes for table `consultations`
--
ALTER TABLE `consultations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `appointment_id` (`appointment_id`);

--
-- Indexes for table `doctors`
--
ALTER TABLE `doctors`
  ADD PRIMARY KEY (`doctor_id`),
  ADD UNIQUE KEY `uq_doctors_user` (`user_id`),
  ADD KEY `idx_doctors_name` (`full_name`),
  ADD KEY `idx_doctors_specialization` (`specialization`);

--
-- Indexes for table `doctor_daily_limits`
--
ALTER TABLE `doctor_daily_limits`
  ADD PRIMARY KEY (`limit_id`),
  ADD UNIQUE KEY `uq_ddl_doctor_date` (`doctor_id`,`limit_date`),
  ADD KEY `idx_ddl_created_by` (`created_by`);

--
-- Indexes for table `doctor_schedules`
--
ALTER TABLE `doctor_schedules`
  ADD PRIMARY KEY (`schedule_id`),
  ADD KEY `idx_ds_doctor_day` (`doctor_id`,`day_of_week`,`is_active`),
  ADD KEY `idx_ds_created_by` (`created_by`);

--
-- Indexes for table `doctor_schedule_breaks`
--
ALTER TABLE `doctor_schedule_breaks`
  ADD PRIMARY KEY (`break_id`),
  ADD KEY `idx_dsb_schedule` (`schedule_id`);

--
-- Indexes for table `doctor_schedule_exceptions`
--
ALTER TABLE `doctor_schedule_exceptions`
  ADD PRIMARY KEY (`exception_id`),
  ADD KEY `idx_dse_doctor_dates` (`doctor_id`,`start_date`,`end_date`),
  ADD KEY `idx_dse_created_by` (`created_by`);

--
-- Indexes for table `invoices`
--
ALTER TABLE `invoices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `appointment_id` (`appointment_id`),
  ADD UNIQUE KEY `order_id` (`order_id`),
  ADD KEY `patient_id` (`patient_id`),
  ADD KEY `staff_id` (`staff_id`);

--
-- Indexes for table `invoice_items`
--
ALTER TABLE `invoice_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `invoice_id` (`invoice_id`);

--
-- Indexes for table `login_attempts`
--
ALTER TABLE `login_attempts`
  ADD PRIMARY KEY (`attempt_id`),
  ADD UNIQUE KEY `uq_login_attempts_user_ip` (`username`,`ip_address`);

--
-- Indexes for table `medicines`
--
ALTER TABLE `medicines`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `medicine_batches`
--
ALTER TABLE `medicine_batches`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `medicine_id` (`medicine_id`,`batch_no`),
  ADD KEY `supplier_id` (`supplier_id`);

--
-- Indexes for table `medicine_orders`
--
ALTER TABLE `medicine_orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `patient_id` (`patient_id`);

--
-- Indexes for table `medicine_order_items`
--
ALTER TABLE `medicine_order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `medicine_id` (`medicine_id`),
  ADD KEY `prescription_item_id` (`prescription_item_id`);

--
-- Indexes for table `medicine_order_status_history`
--
ALTER TABLE `medicine_order_status_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `staff_id` (`staff_id`);

--
-- Indexes for table `patients`
--
ALTER TABLE `patients`
  ADD PRIMARY KEY (`patient_id`),
  ADD KEY `idx_patients_phone` (`phone_number`),
  ADD KEY `idx_patients_name` (`full_name`),
  ADD KEY `idx_patients_created_by` (`created_by`),
  ADD KEY `idx_patients_updated_by` (`updated_by`);

--
-- Indexes for table `patient_accounts`
--
ALTER TABLE `patient_accounts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `patient_id` (`patient_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `patient_change_history`
--
ALTER TABLE `patient_change_history`
  ADD PRIMARY KEY (`history_id`),
  ADD KEY `idx_pch_patient` (`patient_id`,`changed_at`),
  ADD KEY `idx_pch_changed_by` (`changed_by`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `invoice_id` (`invoice_id`),
  ADD KEY `staff_id` (`staff_id`);

--
-- Indexes for table `prescriptions`
--
ALTER TABLE `prescriptions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `consultation_id` (`consultation_id`);

--
-- Indexes for table `prescription_dispensing_records`
--
ALTER TABLE `prescription_dispensing_records`
  ADD PRIMARY KEY (`id`),
  ADD KEY `prescription_item_id` (`prescription_item_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `batch_id` (`batch_id`),
  ADD KEY `staff_id` (`staff_id`);

--
-- Indexes for table `prescription_items`
--
ALTER TABLE `prescription_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `prescription_id` (`prescription_id`),
  ADD KEY `medicine_id` (`medicine_id`);

--
-- Indexes for table `purchases`
--
ALTER TABLE `purchases`
  ADD PRIMARY KEY (`id`),
  ADD KEY `supplier_id` (`supplier_id`),
  ADD KEY `staff_id` (`staff_id`);

--
-- Indexes for table `purchase_items`
--
ALTER TABLE `purchase_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchase_id` (`purchase_id`),
  ADD KEY `medicine_id` (`medicine_id`);

--
-- Indexes for table `queue_tokens`
--
ALTER TABLE `queue_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `appointment_id` (`appointment_id`),
  ADD UNIQUE KEY `doctor_id` (`doctor_id`,`visit_date`,`token`);

--
-- Indexes for table `stock_movements`
--
ALTER TABLE `stock_movements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `batch_id` (`batch_id`),
  ADD KEY `staff_id` (`staff_id`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `uq_users_username` (`username`),
  ADD UNIQUE KEY `uq_users_email` (`email`),
  ADD KEY `idx_users_role_status` (`role`,`status`),
  ADD KEY `idx_users_created_by` (`created_by`);

--
-- Indexes for table `v6_audit`
--
ALTER TABLE `v6_audit`
  ADD PRIMARY KEY (`id`),
  ADD KEY `staff_id` (`staff_id`),
  ADD KEY `patient_id` (`patient_id`);

--
-- Indexes for table `v6_rate_limits`
--
ALTER TABLE `v6_rate_limits`
  ADD PRIMARY KEY (`bucket`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `appointments`
--
ALTER TABLE `appointments`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `appointment_status_history`
--
ALTER TABLE `appointment_status_history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `log_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=68;

--
-- AUTO_INCREMENT for table `consultations`
--
ALTER TABLE `consultations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `doctors`
--
ALTER TABLE `doctors`
  MODIFY `doctor_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `doctor_daily_limits`
--
ALTER TABLE `doctor_daily_limits`
  MODIFY `limit_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `doctor_schedules`
--
ALTER TABLE `doctor_schedules`
  MODIFY `schedule_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `doctor_schedule_breaks`
--
ALTER TABLE `doctor_schedule_breaks`
  MODIFY `break_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `doctor_schedule_exceptions`
--
ALTER TABLE `doctor_schedule_exceptions`
  MODIFY `exception_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `invoices`
--
ALTER TABLE `invoices`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `invoice_items`
--
ALTER TABLE `invoice_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `login_attempts`
--
ALTER TABLE `login_attempts`
  MODIFY `attempt_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `medicines`
--
ALTER TABLE `medicines`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `medicine_batches`
--
ALTER TABLE `medicine_batches`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `medicine_orders`
--
ALTER TABLE `medicine_orders`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `medicine_order_items`
--
ALTER TABLE `medicine_order_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `medicine_order_status_history`
--
ALTER TABLE `medicine_order_status_history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `patients`
--
ALTER TABLE `patients`
  MODIFY `patient_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `patient_accounts`
--
ALTER TABLE `patient_accounts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `patient_change_history`
--
ALTER TABLE `patient_change_history`
  MODIFY `history_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `prescriptions`
--
ALTER TABLE `prescriptions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `prescription_dispensing_records`
--
ALTER TABLE `prescription_dispensing_records`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `prescription_items`
--
ALTER TABLE `prescription_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `purchases`
--
ALTER TABLE `purchases`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `purchase_items`
--
ALTER TABLE `purchase_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `queue_tokens`
--
ALTER TABLE `queue_tokens`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `stock_movements`
--
ALTER TABLE `stock_movements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `v6_audit`
--
ALTER TABLE `v6_audit`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `appointments`
--
ALTER TABLE `appointments`
  ADD CONSTRAINT `appointments_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`),
  ADD CONSTRAINT `appointments_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`doctor_id`);

--
-- Constraints for table `appointment_status_history`
--
ALTER TABLE `appointment_status_history`
  ADD CONSTRAINT `appointment_status_history_ibfk_1` FOREIGN KEY (`appointment_id`) REFERENCES `appointments` (`id`);

--
-- Constraints for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD CONSTRAINT `fk_audit_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `consultations`
--
ALTER TABLE `consultations`
  ADD CONSTRAINT `consultations_ibfk_1` FOREIGN KEY (`appointment_id`) REFERENCES `appointments` (`id`);

--
-- Constraints for table `doctors`
--
ALTER TABLE `doctors`
  ADD CONSTRAINT `fk_doctors_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON UPDATE CASCADE;

--
-- Constraints for table `doctor_daily_limits`
--
ALTER TABLE `doctor_daily_limits`
  ADD CONSTRAINT `fk_ddl_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_ddl_doctor` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`doctor_id`) ON UPDATE CASCADE;

--
-- Constraints for table `doctor_schedules`
--
ALTER TABLE `doctor_schedules`
  ADD CONSTRAINT `fk_ds_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_ds_doctor` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`doctor_id`) ON UPDATE CASCADE;

--
-- Constraints for table `doctor_schedule_breaks`
--
ALTER TABLE `doctor_schedule_breaks`
  ADD CONSTRAINT `fk_dsb_schedule` FOREIGN KEY (`schedule_id`) REFERENCES `doctor_schedules` (`schedule_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `doctor_schedule_exceptions`
--
ALTER TABLE `doctor_schedule_exceptions`
  ADD CONSTRAINT `fk_dse_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_dse_doctor` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`doctor_id`) ON UPDATE CASCADE;

--
-- Constraints for table `invoices`
--
ALTER TABLE `invoices`
  ADD CONSTRAINT `invoices_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`),
  ADD CONSTRAINT `invoices_ibfk_2` FOREIGN KEY (`appointment_id`) REFERENCES `appointments` (`id`),
  ADD CONSTRAINT `invoices_ibfk_3` FOREIGN KEY (`order_id`) REFERENCES `medicine_orders` (`id`),
  ADD CONSTRAINT `invoices_ibfk_4` FOREIGN KEY (`staff_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `invoice_items`
--
ALTER TABLE `invoice_items`
  ADD CONSTRAINT `invoice_items_ibfk_1` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`);

--
-- Constraints for table `medicine_batches`
--
ALTER TABLE `medicine_batches`
  ADD CONSTRAINT `medicine_batches_ibfk_1` FOREIGN KEY (`medicine_id`) REFERENCES `medicines` (`id`),
  ADD CONSTRAINT `medicine_batches_ibfk_2` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`);

--
-- Constraints for table `medicine_orders`
--
ALTER TABLE `medicine_orders`
  ADD CONSTRAINT `medicine_orders_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`);

--
-- Constraints for table `medicine_order_items`
--
ALTER TABLE `medicine_order_items`
  ADD CONSTRAINT `medicine_order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `medicine_orders` (`id`),
  ADD CONSTRAINT `medicine_order_items_ibfk_2` FOREIGN KEY (`medicine_id`) REFERENCES `medicines` (`id`),
  ADD CONSTRAINT `medicine_order_items_ibfk_3` FOREIGN KEY (`prescription_item_id`) REFERENCES `prescription_items` (`id`);

--
-- Constraints for table `medicine_order_status_history`
--
ALTER TABLE `medicine_order_status_history`
  ADD CONSTRAINT `medicine_order_status_history_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `medicine_orders` (`id`),
  ADD CONSTRAINT `medicine_order_status_history_ibfk_2` FOREIGN KEY (`staff_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `patients`
--
ALTER TABLE `patients`
  ADD CONSTRAINT `fk_patients_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_patients_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `patient_accounts`
--
ALTER TABLE `patient_accounts`
  ADD CONSTRAINT `patient_accounts_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`);

--
-- Constraints for table `patient_change_history`
--
ALTER TABLE `patient_change_history`
  ADD CONSTRAINT `fk_pch_patient` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pch_user` FOREIGN KEY (`changed_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`),
  ADD CONSTRAINT `payments_ibfk_2` FOREIGN KEY (`staff_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `prescriptions`
--
ALTER TABLE `prescriptions`
  ADD CONSTRAINT `prescriptions_ibfk_1` FOREIGN KEY (`consultation_id`) REFERENCES `consultations` (`id`);

--
-- Constraints for table `prescription_dispensing_records`
--
ALTER TABLE `prescription_dispensing_records`
  ADD CONSTRAINT `prescription_dispensing_records_ibfk_1` FOREIGN KEY (`prescription_item_id`) REFERENCES `prescription_items` (`id`),
  ADD CONSTRAINT `prescription_dispensing_records_ibfk_2` FOREIGN KEY (`order_id`) REFERENCES `medicine_orders` (`id`),
  ADD CONSTRAINT `prescription_dispensing_records_ibfk_3` FOREIGN KEY (`batch_id`) REFERENCES `medicine_batches` (`id`),
  ADD CONSTRAINT `prescription_dispensing_records_ibfk_4` FOREIGN KEY (`staff_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `prescription_items`
--
ALTER TABLE `prescription_items`
  ADD CONSTRAINT `prescription_items_ibfk_1` FOREIGN KEY (`prescription_id`) REFERENCES `prescriptions` (`id`),
  ADD CONSTRAINT `prescription_items_ibfk_2` FOREIGN KEY (`medicine_id`) REFERENCES `medicines` (`id`);

--
-- Constraints for table `purchases`
--
ALTER TABLE `purchases`
  ADD CONSTRAINT `purchases_ibfk_1` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`),
  ADD CONSTRAINT `purchases_ibfk_2` FOREIGN KEY (`staff_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `purchase_items`
--
ALTER TABLE `purchase_items`
  ADD CONSTRAINT `purchase_items_ibfk_1` FOREIGN KEY (`purchase_id`) REFERENCES `purchases` (`id`),
  ADD CONSTRAINT `purchase_items_ibfk_2` FOREIGN KEY (`medicine_id`) REFERENCES `medicines` (`id`);

--
-- Constraints for table `queue_tokens`
--
ALTER TABLE `queue_tokens`
  ADD CONSTRAINT `queue_tokens_ibfk_1` FOREIGN KEY (`appointment_id`) REFERENCES `appointments` (`id`),
  ADD CONSTRAINT `queue_tokens_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`doctor_id`);

--
-- Constraints for table `stock_movements`
--
ALTER TABLE `stock_movements`
  ADD CONSTRAINT `stock_movements_ibfk_1` FOREIGN KEY (`batch_id`) REFERENCES `medicine_batches` (`id`),
  ADD CONSTRAINT `stock_movements_ibfk_2` FOREIGN KEY (`staff_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_users_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `v6_audit`
--
ALTER TABLE `v6_audit`
  ADD CONSTRAINT `v6_audit_ibfk_1` FOREIGN KEY (`staff_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `v6_audit_ibfk_2` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
