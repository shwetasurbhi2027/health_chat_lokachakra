-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 23, 2025 at 05:58 PM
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
-- Database: `loka_chat`
--

-- --------------------------------------------------------

--
-- Table structure for table `ai_metric`
--

CREATE TABLE `ai_metric` (
  `metric_id` char(36) NOT NULL,
  `chat_session_id` char(36) NOT NULL,
  `intent_accuracy` decimal(5,4) DEFAULT NULL,
  `response_latency_ms` int(11) DEFAULT NULL,
  `sql_success` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ai_metric`
--

INSERT INTO `ai_metric` (`metric_id`, `chat_session_id`, `intent_accuracy`, `response_latency_ms`, `sql_success`) VALUES
('am001', 'cs001', 0.9600, 210, 1),
('am002', 'cs002', 0.9500, 190, 1),
('am003', 'cs003', 0.9700, 180, 1),
('am004', 'cs004', 0.9400, 240, 0),
('am005', 'cs005', 0.9600, 200, 1),
('am006', 'cs006', 0.9500, 220, 1),
('am007', 'cs007', 0.9600, 210, 1),
('am008', 'cs008', 0.9300, 260, 0),
('am009', 'cs009', 0.9800, 170, 1),
('am010', 'cs010', 0.9200, 300, 0),
('am011', 'cs011', 0.9500, 215, 1),
('am012', 'cs012', 0.9700, 185, 1),
('am013', 'cs013', 0.9600, 195, 1),
('am014', 'cs014', 0.9400, 225, 1),
('am015', 'cs015', 0.9300, 280, 0),
('am016', 'cs016', 0.9600, 205, 1),
('am017', 'cs017', 0.9500, 210, 1),
('am018', 'cs018', 0.9700, 180, 1),
('am019', 'cs019', 0.9400, 240, 1),
('am020', 'cs020', 0.8900, 310, 0),
('am021', 'cs021', 0.9700, 185, 1),
('am022', 'cs022', 0.9500, 215, 1),
('am023', 'cs023', 0.9600, 200, 1),
('am024', 'cs024', 0.9300, 250, 0),
('am025', 'cs025', 0.9200, 295, 0),
('am026', 'cs026', 0.9500, 220, 1),
('am027', 'cs027', 0.9600, 205, 1),
('am028', 'cs028', 0.9300, 260, 0),
('am029', 'cs029', 0.9800, 175, 1),
('am030', 'cs030', 0.9700, 185, 1),
('am031', 'cs031', 0.9400, 240, 0),
('am032', 'cs032', 0.8900, 320, 0),
('am033', 'cs033', 0.9600, 200, 1),
('am034', 'cs034', 0.9500, 210, 1),
('am035', 'cs035', 0.9400, 235, 1),
('am036', 'cs036', 0.9800, 170, 1),
('am037', 'cs037', 0.9500, 215, 1),
('am038', 'cs038', 0.9400, 225, 1),
('am039', 'cs039', 0.9200, 290, 0),
('am040', 'cs040', 0.9000, 300, 0);

-- --------------------------------------------------------

--
-- Table structure for table `ai_model`
--

CREATE TABLE `ai_model` (
  `model_id` char(36) NOT NULL,
  `model_name` varchar(100) DEFAULT NULL,
  `model_version` varchar(50) DEFAULT NULL,
  `deployed_date` date DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ai_routing`
--

CREATE TABLE `ai_routing` (
  `routing_id` char(36) NOT NULL,
  `intent_id` char(36) NOT NULL,
  `data_source` enum('SQL','RAG','HUMAN') DEFAULT NULL,
  `routing_confidence` decimal(5,4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `amc`
--

CREATE TABLE `amc` (
  `amc_contract_id` char(36) NOT NULL,
  `equipment_serial_number` varchar(100) NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `amc`
--

INSERT INTO `amc` (`amc_contract_id`, `equipment_serial_number`, `start_date`, `end_date`) VALUES
('AMC001', 'MED001', '2025-01-01', '2030-01-01'),
('AMC002', 'MED002', '2025-01-01', '2030-01-01'),
('AMC003', 'MED003', '2025-01-01', '2029-01-01'),
('AMC004', 'MED004', '2025-01-01', '2029-01-01'),
('AMC005', 'MED005', '2025-01-01', '2028-01-01'),
('AMC006', 'MED006', '2025-01-01', '2030-01-01'),
('AMC007', 'MED007', '2025-01-01', '2029-01-01'),
('AMC008', 'MED008', '2025-01-01', '2030-01-01'),
('AMC009', 'MED009', '2025-01-01', '2029-01-01'),
('AMC010', 'MED010', '2025-01-01', '2028-01-01'),
('AMC011', 'MED011', '2025-01-01', '2030-01-01'),
('AMC012', 'MED012', '2025-01-01', '2030-01-01'),
('AMC013', 'MED013', '2025-01-01', '2029-01-01'),
('AMC014', 'MED014', '2025-01-01', '2029-01-01'),
('AMC015', 'MED015', '2025-01-01', '2028-01-01'),
('AMC016', 'MED016', '2025-01-01', '2030-01-01'),
('AMC017', 'MED017', '2025-01-01', '2029-01-01'),
('AMC018', 'MED018', '2025-01-01', '2030-01-01'),
('AMC019', 'MED019', '2025-01-01', '2029-01-01'),
('AMC020', 'MED020', '2025-01-01', '2028-01-01'),
('AMC021', 'MED021', '2025-01-01', '2030-01-01'),
('AMC022', 'MED022', '2025-01-01', '2030-01-01'),
('AMC023', 'MED023', '2025-01-01', '2029-01-01'),
('AMC024', 'MED024', '2025-01-01', '2029-01-01'),
('AMC025', 'MED025', '2025-01-01', '2028-01-01'),
('AMC026', 'MED026', '2025-01-01', '2030-01-01'),
('AMC027', 'MED027', '2025-01-01', '2029-01-01'),
('AMC028', 'MED028', '2025-01-01', '2030-01-01'),
('AMC029', 'MED029', '2025-01-01', '2029-01-01'),
('AMC030', 'MED030', '2025-01-01', '2028-01-01'),
('AMC031', 'MED031', '2025-01-01', '2030-01-01'),
('AMC032', 'MED032', '2025-01-01', '2030-01-01'),
('AMC033', 'MED033', '2025-01-01', '2029-01-01'),
('AMC034', 'MED034', '2025-01-01', '2029-01-01'),
('AMC035', 'MED035', '2025-01-01', '2028-01-01'),
('AMC036', 'MED036', '2025-01-01', '2030-01-01'),
('AMC037', 'MED037', '2025-01-01', '2029-01-01'),
('AMC038', 'MED038', '2025-01-01', '2030-01-01'),
('AMC039', 'MED039', '2025-01-01', '2029-01-01'),
('AMC040', 'MED040', '2025-01-01', '2028-01-01');

-- --------------------------------------------------------

--
-- Table structure for table `auth_session`
--

CREATE TABLE `auth_session` (
  `session_id` char(36) NOT NULL,
  `user_id` char(36) NOT NULL,
  `auth_method` varchar(50) DEFAULT NULL,
  `verified_at` datetime DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_session`
--

INSERT INTO `auth_session` (`session_id`, `user_id`, `auth_method`, `verified_at`, `expires_at`) VALUES
('as001', 'u001', 'PASSWORD', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as002', 'u002', 'OTP', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as003', 'u003', 'PASSWORD', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as004', 'u004', 'OTP', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as005', 'u005', 'PASSWORD', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as006', 'u006', 'OTP', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as007', 'u007', 'PASSWORD', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as008', 'u008', 'OTP', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as009', 'u009', 'PASSWORD', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as010', 'u010', 'OTP', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as011', 'u011', 'PASSWORD', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as012', 'u012', 'OTP', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as013', 'u013', 'PASSWORD', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as014', 'u014', 'OTP', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as015', 'u015', 'PASSWORD', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as016', 'u016', 'OTP', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as017', 'u017', 'PASSWORD', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as018', 'u018', 'OTP', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as019', 'u019', 'PASSWORD', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as020', 'u020', 'OTP', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as021', 'u021', 'PASSWORD', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as022', 'u022', 'OTP', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as023', 'u023', 'PASSWORD', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as024', 'u024', 'OTP', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as025', 'u025', 'PASSWORD', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as026', 'u026', 'OTP', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as027', 'u027', 'PASSWORD', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as028', 'u028', 'OTP', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as029', 'u029', 'PASSWORD', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as030', 'u030', 'OTP', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as031', 'u031', 'PASSWORD', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as032', 'u032', 'OTP', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as033', 'u033', 'PASSWORD', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as034', 'u034', 'OTP', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as035', 'u035', 'PASSWORD', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as036', 'u036', 'OTP', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as037', 'u037', 'PASSWORD', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as038', 'u038', 'OTP', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as039', 'u039', 'PASSWORD', '2025-12-22 22:32:56', '2025-12-29 22:32:56'),
('as040', 'u040', 'OTP', '2025-12-22 22:32:56', '2025-12-29 22:32:56');

-- --------------------------------------------------------

--
-- Table structure for table `chat_message`
--

CREATE TABLE `chat_message` (
  `message_id` char(36) NOT NULL,
  `chat_session_id` char(36) NOT NULL,
  `sender_type` varchar(50) DEFAULT NULL,
  `message_text` text DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chat_message`
--

INSERT INTO `chat_message` (`message_id`, `chat_session_id`, `sender_type`, `message_text`, `created_at`) VALUES
('m001', 'cs001', 'USER', 'How do I raise a service request?', '2025-12-22 22:36:00'),
('m002', 'cs002', 'USER', 'Invoice details for last month', '2025-12-22 22:36:00'),
('m003', 'cs003', 'USER', 'Track my order status', '2025-12-22 22:36:00'),
('m004', 'cs004', 'USER', 'Warranty period for my device?', '2025-12-22 22:36:00'),
('m005', 'cs005', 'USER', 'Need help with installation', '2025-12-22 22:36:00'),
('m006', 'cs006', 'USER', 'Service request pending', '2025-12-22 22:36:00'),
('m007', 'cs007', 'USER', 'Refund status inquiry', '2025-12-22 22:36:00'),
('m008', 'cs008', 'USER', 'Order delivery delay', '2025-12-22 22:36:00'),
('m009', 'cs009', 'USER', 'Reset my password', '2025-12-22 22:36:00'),
('m010', 'cs010', 'USER', 'Chat not working properly', '2025-12-22 22:36:00'),
('m011', 'cs011', 'USER', 'Request AMC details', '2025-12-22 22:36:00'),
('m012', 'cs012', 'USER', 'Download API documentation', '2025-12-22 22:36:00'),
('m013', 'cs013', 'USER', 'Raise complaint ticket', '2025-12-22 22:36:00'),
('m014', 'cs014', 'USER', 'Payment failed', '2025-12-22 22:36:00'),
('m015', 'cs015', 'USER', 'Need escalation support', '2025-12-22 22:36:00'),
('m016', 'cs016', 'USER', 'Equipment not responding', '2025-12-22 22:36:00'),
('m017', 'cs017', 'USER', 'Billing discrepancy', '2025-12-22 22:36:00'),
('m018', 'cs018', 'USER', 'Change registered email', '2025-12-22 22:36:00'),
('m019', 'cs019', 'USER', 'Cancel service request', '2025-12-22 22:36:00'),
('m020', 'cs020', 'USER', 'AI chatbot fallback issue', '2025-12-22 22:36:00'),
('m021', 'cs021', 'USER', 'Download user guide', '2025-12-22 22:36:00'),
('m022', 'cs022', 'USER', 'Order not delivered yet', '2025-12-22 22:36:00'),
('m023', 'cs023', 'USER', 'Invoice refund request', '2025-12-22 22:36:00'),
('m024', 'cs024', 'USER', 'Chat history missing', '2025-12-22 22:36:00'),
('m025', 'cs025', 'USER', 'System downtime issue', '2025-12-22 22:36:00'),
('m026', 'cs026', 'USER', 'Service SLA details', '2025-12-22 22:36:00'),
('m027', 'cs027', 'USER', 'Replace faulty equipment', '2025-12-22 22:36:00'),
('m028', 'cs028', 'USER', 'Access denied error', '2025-12-22 22:36:00'),
('m029', 'cs029', 'USER', 'Feedback submission', '2025-12-22 22:36:00'),
('m030', 'cs030', 'USER', 'Update account details', '2025-12-22 22:36:00'),
('m031', 'cs031', 'USER', 'Document access error', '2025-12-22 22:36:00'),
('m032', 'cs032', 'USER', 'Delayed response from AI', '2025-12-22 22:36:00'),
('m033', 'cs033', 'USER', 'Order cancellation request', '2025-12-22 22:36:00'),
('m034', 'cs034', 'USER', 'Raise warranty claim', '2025-12-22 22:36:00'),
('m035', 'cs035', 'USER', 'Refund not processed', '2025-12-22 22:36:00'),
('m036', 'cs036', 'USER', 'Unable to login', '2025-12-22 22:36:00'),
('m037', 'cs037', 'USER', 'Service engineer visit', '2025-12-22 22:36:00'),
('m038', 'cs038', 'USER', 'Billing cycle clarification', '2025-12-22 22:36:00'),
('m039', 'cs039', 'USER', 'Chat session timeout', '2025-12-22 22:36:00'),
('m040', 'cs040', 'USER', 'Need human support', '2025-12-22 22:36:00');

-- --------------------------------------------------------

--
-- Table structure for table `chat_session`
--

CREATE TABLE `chat_session` (
  `chat_session_id` char(36) NOT NULL,
  `user_id` char(36) NOT NULL,
  `channel` varchar(50) DEFAULT NULL,
  `started_at` datetime DEFAULT NULL,
  `ended_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chat_session`
--

INSERT INTO `chat_session` (`chat_session_id`, `user_id`, `channel`, `started_at`, `ended_at`) VALUES
('cs001', 'u001', 'WEB', '2025-12-22 22:33:29', '2025-12-22 22:43:29'),
('cs002', 'u002', 'MOBILE', '2025-12-22 22:33:29', '2025-12-22 22:45:29'),
('cs003', 'u003', 'WEB', '2025-12-22 22:33:29', '2025-12-22 22:48:29'),
('cs004', 'u004', 'MOBILE', '2025-12-22 22:33:29', '2025-12-22 22:42:29'),
('cs005', 'u005', 'WEB', '2025-12-22 22:33:29', '2025-12-22 22:44:29'),
('cs006', 'u006', 'MOBILE', '2025-12-22 22:33:29', '2025-12-22 22:47:29'),
('cs007', 'u007', 'WEB', '2025-12-22 22:33:29', '2025-12-22 22:46:29'),
('cs008', 'u008', 'MOBILE', '2025-12-22 22:33:29', '2025-12-22 22:43:29'),
('cs009', 'u009', 'WEB', '2025-12-22 22:33:29', '2025-12-22 22:49:29'),
('cs010', 'u010', 'MOBILE', '2025-12-22 22:33:29', '2025-12-22 22:45:29'),
('cs011', 'u011', 'WEB', '2025-12-22 22:33:29', '2025-12-22 22:47:29'),
('cs012', 'u012', 'MOBILE', '2025-12-22 22:33:29', '2025-12-22 22:42:29'),
('cs013', 'u013', 'WEB', '2025-12-22 22:33:29', '2025-12-22 22:48:29'),
('cs014', 'u014', 'MOBILE', '2025-12-22 22:33:29', '2025-12-22 22:43:29'),
('cs015', 'u015', 'WEB', '2025-12-22 22:33:29', '2025-12-22 22:46:29'),
('cs016', 'u016', 'MOBILE', '2025-12-22 22:33:29', '2025-12-22 22:44:29'),
('cs017', 'u017', 'WEB', '2025-12-22 22:33:29', '2025-12-22 22:47:29'),
('cs018', 'u018', 'MOBILE', '2025-12-22 22:33:29', '2025-12-22 22:45:29'),
('cs019', 'u019', 'WEB', '2025-12-22 22:33:29', '2025-12-22 22:49:29'),
('cs020', 'u020', 'MOBILE', '2025-12-22 22:33:29', '2025-12-22 22:43:29'),
('cs021', 'u021', 'WEB', '2025-12-22 22:33:29', '2025-12-22 22:48:29'),
('cs022', 'u022', 'MOBILE', '2025-12-22 22:33:29', '2025-12-22 22:44:29'),
('cs023', 'u023', 'WEB', '2025-12-22 22:33:29', '2025-12-22 22:47:29'),
('cs024', 'u024', 'MOBILE', '2025-12-22 22:33:29', '2025-12-22 22:45:29'),
('cs025', 'u025', 'WEB', '2025-12-22 22:33:29', '2025-12-22 22:46:29'),
('cs026', 'u026', 'MOBILE', '2025-12-22 22:33:29', '2025-12-22 22:43:29'),
('cs027', 'u027', 'WEB', '2025-12-22 22:33:29', '2025-12-22 22:48:29'),
('cs028', 'u028', 'MOBILE', '2025-12-22 22:33:29', '2025-12-22 22:44:29'),
('cs029', 'u029', 'WEB', '2025-12-22 22:33:29', '2025-12-22 22:47:29'),
('cs030', 'u030', 'MOBILE', '2025-12-22 22:33:29', '2025-12-22 22:45:29'),
('cs031', 'u031', 'WEB', '2025-12-22 22:33:29', '2025-12-22 22:46:29'),
('cs032', 'u032', 'MOBILE', '2025-12-22 22:33:29', '2025-12-22 22:43:29'),
('cs033', 'u033', 'WEB', '2025-12-22 22:33:29', '2025-12-22 22:48:29'),
('cs034', 'u034', 'MOBILE', '2025-12-22 22:33:29', '2025-12-22 22:44:29'),
('cs035', 'u035', 'WEB', '2025-12-22 22:33:29', '2025-12-22 22:47:29'),
('cs036', 'u036', 'MOBILE', '2025-12-22 22:33:29', '2025-12-22 22:45:29'),
('cs037', 'u037', 'WEB', '2025-12-22 22:33:29', '2025-12-22 22:49:29'),
('cs038', 'u038', 'MOBILE', '2025-12-22 22:33:29', '2025-12-22 22:43:29'),
('cs039', 'u039', 'WEB', '2025-12-22 22:33:29', '2025-12-22 22:48:29'),
('cs040', 'u040', 'MOBILE', '2025-12-22 22:33:29', '2025-12-22 22:44:29');

-- --------------------------------------------------------

--
-- Table structure for table `client`
--

CREATE TABLE `client` (
  `client_id` char(36) NOT NULL,
  `organization_name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `region_code` varchar(50) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `client`
--

INSERT INTO `client` (`client_id`, `organization_name`, `email`, `region_code`, `status`) VALUES
('c001', 'Acme Corp', 'contact@acme.com', 'IN-S', 'ACTIVE'),
('c002', 'Beta Systems', 'info@beta.com', 'IN-N', 'ACTIVE'),
('c003', 'CloudNova', 'support@cloudnova.com', 'US-E', 'ACTIVE'),
('c004', 'DataForge', 'admin@dataforge.com', 'US-W', 'INACTIVE'),
('c005', 'EdgeWorks', 'hello@edgeworks.com', 'EU-W', 'ACTIVE'),
('c006', 'FinPulse', 'ops@finpulse.com', 'IN-W', 'ACTIVE'),
('c007', 'GridX', 'it@gridx.com', 'US-C', 'ACTIVE'),
('c008', 'Hexaware', 'contact@hexaware.com', 'IN-S', 'ACTIVE'),
('c009', 'InfiniTech', 'info@infini.com', 'EU-E', 'ACTIVE'),
('c010', 'JetStream', 'support@jetstream.com', 'US-E', 'ACTIVE'),
('c011', 'KubeSoft', 'admin@kubesoft.com', 'US-W', 'ACTIVE'),
('c012', 'LogicBay', 'hello@logicbay.com', 'IN-N', 'ACTIVE'),
('c013', 'MetaStack', 'info@metastack.com', 'EU-W', 'ACTIVE'),
('c014', 'NeoCloud', 'ops@neocloud.com', 'US-C', 'ACTIVE'),
('c015', 'OptiCore', 'contact@opticore.com', 'IN-S', 'ACTIVE'),
('c016', 'PrimeAI', 'ai@primeai.com', 'US-E', 'ACTIVE'),
('c017', 'QuantumOps', 'support@quantum.com', 'EU-N', 'ACTIVE'),
('c018', 'RapidTech', 'admin@rapidtech.com', 'IN-W', 'ACTIVE'),
('c019', 'SkyNetics', 'info@skynetics.com', 'US-W', 'ACTIVE'),
('c020', 'TechHive', 'contact@techhive.com', 'EU-S', 'ACTIVE'),
('c021', 'UltraSoft', 'support@ultrasoft.com', 'US-C', 'ACTIVE'),
('c022', 'VectorSys', 'admin@vectorsys.com', 'IN-N', 'ACTIVE'),
('c023', 'WaveLogic', 'hello@wavelogic.com', 'EU-W', 'ACTIVE'),
('c024', 'XenoLabs', 'info@xenolabs.com', 'US-E', 'ACTIVE'),
('c025', 'YieldTech', 'support@yieldtech.com', 'IN-S', 'ACTIVE'),
('c026', 'ZenCore', 'admin@zencore.com', 'EU-N', 'ACTIVE'),
('c027', 'AlphaOne', 'info@alphaone.com', 'US-W', 'ACTIVE'),
('c028', 'BrightAI', 'contact@brightai.com', 'IN-W', 'ACTIVE'),
('c029', 'CoreNet', 'support@corenet.com', 'EU-E', 'ACTIVE'),
('c030', 'DeepStack', 'admin@deepstack.com', 'US-C', 'ACTIVE'),
('c031', 'EvoTech', 'info@evotech.com', 'IN-N', 'ACTIVE'),
('c032', 'FluxAI', 'support@fluxai.com', 'US-E', 'ACTIVE'),
('c033', 'GigaSoft', 'admin@gigasoft.com', 'EU-W', 'ACTIVE'),
('c034', 'HyperLoop', 'contact@hyperloop.com', 'US-W', 'ACTIVE'),
('c035', 'Innova', 'info@innova.com', 'IN-S', 'ACTIVE'),
('c036', 'JouleSys', 'support@joulesys.com', 'EU-S', 'ACTIVE'),
('c037', 'KappaAI', 'admin@kappaai.com', 'US-C', 'ACTIVE'),
('c038', 'LambdaTech', 'info@lambdatech.com', 'IN-W', 'ACTIVE'),
('c039', 'MatrixOps', 'support@matrixops.com', 'EU-E', 'ACTIVE'),
('c040', 'NovaGen', 'admin@novagen.com', 'US-E', 'ACTIVE');

-- --------------------------------------------------------

--
-- Table structure for table `compliance`
--

CREATE TABLE `compliance` (
  `compliance_id` char(36) NOT NULL,
  `compliance_type` varchar(100) DEFAULT NULL,
  `issuing_authority` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `credit_refund`
--

CREATE TABLE `credit_refund` (
  `credit_id` char(36) NOT NULL,
  `invoice_id` char(36) NOT NULL,
  `type` varchar(50) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `credit_refund`
--

INSERT INTO `credit_refund` (`credit_id`, `invoice_id`, `type`, `status`) VALUES
('cr001', 'i001', 'REFUND', 'COMPLETED'),
('cr002', 'i002', 'CREDIT', 'ISSUED'),
('cr003', 'i003', 'REFUND', 'COMPLETED'),
('cr004', 'i004', 'CREDIT', 'PENDING'),
('cr005', 'i005', 'REFUND', 'COMPLETED'),
('cr006', 'i006', 'CREDIT', 'ISSUED'),
('cr007', 'i007', 'REFUND', 'COMPLETED'),
('cr008', 'i008', 'CREDIT', 'PENDING'),
('cr009', 'i009', 'REFUND', 'COMPLETED'),
('cr010', 'i010', 'CREDIT', 'ISSUED'),
('cr011', 'i011', 'REFUND', 'COMPLETED'),
('cr012', 'i012', 'CREDIT', 'ISSUED'),
('cr013', 'i013', 'REFUND', 'COMPLETED'),
('cr014', 'i014', 'CREDIT', 'PENDING'),
('cr015', 'i015', 'REFUND', 'COMPLETED'),
('cr016', 'i016', 'CREDIT', 'ISSUED'),
('cr017', 'i017', 'REFUND', 'COMPLETED'),
('cr018', 'i018', 'CREDIT', 'ISSUED'),
('cr019', 'i019', 'REFUND', 'COMPLETED'),
('cr020', 'i020', 'CREDIT', 'ISSUED'),
('cr021', 'i021', 'REFUND', 'COMPLETED'),
('cr022', 'i022', 'CREDIT', 'PENDING'),
('cr023', 'i023', 'REFUND', 'COMPLETED'),
('cr024', 'i024', 'CREDIT', 'ISSUED'),
('cr025', 'i025', 'REFUND', 'COMPLETED'),
('cr026', 'i026', 'CREDIT', 'ISSUED'),
('cr027', 'i027', 'REFUND', 'COMPLETED'),
('cr028', 'i028', 'CREDIT', 'PENDING'),
('cr029', 'i029', 'REFUND', 'COMPLETED'),
('cr030', 'i030', 'CREDIT', 'ISSUED'),
('cr031', 'i031', 'REFUND', 'COMPLETED'),
('cr032', 'i032', 'CREDIT', 'ISSUED'),
('cr033', 'i033', 'REFUND', 'COMPLETED'),
('cr034', 'i034', 'CREDIT', 'PENDING'),
('cr035', 'i035', 'REFUND', 'COMPLETED'),
('cr036', 'i036', 'CREDIT', 'ISSUED'),
('cr037', 'i037', 'REFUND', 'COMPLETED'),
('cr038', 'i038', 'CREDIT', 'ISSUED'),
('cr039', 'i039', 'REFUND', 'COMPLETED'),
('cr040', 'i040', 'CREDIT', 'ISSUED');

-- --------------------------------------------------------

--
-- Table structure for table `document`
--

CREATE TABLE `document` (
  `document_id` char(36) NOT NULL,
  `document_type` varchar(50) DEFAULT NULL,
  `version` varchar(50) DEFAULT NULL,
  `language` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `document`
--

INSERT INTO `document` (`document_id`, `document_type`, `version`, `language`) VALUES
('d001', 'USER_GUIDE', 'v1.0', 'EN'),
('d002', 'USER_GUIDE', 'v1.1', 'EN'),
('d003', 'INSTALLATION', 'v1.0', 'EN'),
('d004', 'INSTALLATION', 'v1.0', 'FR'),
('d005', 'API_DOC', 'v2.0', 'EN'),
('d006', 'API_DOC', 'v2.1', 'EN'),
('d007', 'TROUBLESHOOT', 'v1.0', 'EN'),
('d008', 'TROUBLESHOOT', 'v1.1', 'EN'),
('d009', 'POLICY', 'v1.0', 'EN'),
('d010', 'POLICY', 'v1.0', 'DE'),
('d011', 'USER_GUIDE', 'v2.0', 'EN'),
('d012', 'INSTALLATION', 'v1.2', 'EN'),
('d013', 'API_DOC', 'v3.0', 'EN'),
('d014', 'TROUBLESHOOT', 'v2.0', 'EN'),
('d015', 'POLICY', 'v1.1', 'EN'),
('d016', 'USER_GUIDE', 'v2.1', 'EN'),
('d017', 'INSTALLATION', 'v2.0', 'EN'),
('d018', 'API_DOC', 'v3.1', 'EN'),
('d019', 'TROUBLESHOOT', 'v2.1', 'EN'),
('d020', 'POLICY', 'v2.0', 'EN'),
('d021', 'USER_GUIDE', 'v3.0', 'EN'),
('d022', 'INSTALLATION', 'v2.1', 'EN'),
('d023', 'API_DOC', 'v4.0', 'EN'),
('d024', 'TROUBLESHOOT', 'v3.0', 'EN'),
('d025', 'POLICY', 'v2.1', 'EN'),
('d026', 'USER_GUIDE', 'v3.1', 'EN'),
('d027', 'INSTALLATION', 'v3.0', 'EN'),
('d028', 'API_DOC', 'v4.1', 'EN'),
('d029', 'TROUBLESHOOT', 'v3.1', 'EN'),
('d030', 'POLICY', 'v3.0', 'EN'),
('d031', 'USER_GUIDE', 'v4.0', 'EN'),
('d032', 'INSTALLATION', 'v3.1', 'EN'),
('d033', 'API_DOC', 'v5.0', 'EN'),
('d034', 'TROUBLESHOOT', 'v4.0', 'EN'),
('d035', 'POLICY', 'v3.1', 'EN'),
('d036', 'USER_GUIDE', 'v4.1', 'EN'),
('d037', 'INSTALLATION', 'v4.0', 'EN'),
('d038', 'API_DOC', 'v5.1', 'EN'),
('d039', 'TROUBLESHOOT', 'v4.1', 'EN'),
('d040', 'POLICY', 'v4.0', 'EN');

-- --------------------------------------------------------

--
-- Table structure for table `document_access_log`
--

CREATE TABLE `document_access_log` (
  `access_id` char(36) NOT NULL,
  `user_id` char(36) NOT NULL,
  `document_id` char(36) NOT NULL,
  `accessed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `document_access_log`
--

INSERT INTO `document_access_log` (`access_id`, `user_id`, `document_id`, `accessed_at`) VALUES
('dal001', 'u001', 'd001', '2025-12-22 22:34:29'),
('dal002', 'u002', 'd002', '2025-12-22 22:34:29'),
('dal003', 'u003', 'd003', '2025-12-22 22:34:29'),
('dal004', 'u004', 'd004', '2025-12-22 22:34:29'),
('dal005', 'u005', 'd005', '2025-12-22 22:34:29'),
('dal006', 'u006', 'd006', '2025-12-22 22:34:29'),
('dal007', 'u007', 'd007', '2025-12-22 22:34:29'),
('dal008', 'u008', 'd008', '2025-12-22 22:34:29'),
('dal009', 'u009', 'd009', '2025-12-22 22:34:29'),
('dal010', 'u010', 'd010', '2025-12-22 22:34:29'),
('dal011', 'u011', 'd011', '2025-12-22 22:34:29'),
('dal012', 'u012', 'd012', '2025-12-22 22:34:29'),
('dal013', 'u013', 'd013', '2025-12-22 22:34:29'),
('dal014', 'u014', 'd014', '2025-12-22 22:34:29'),
('dal015', 'u015', 'd015', '2025-12-22 22:34:29'),
('dal016', 'u016', 'd016', '2025-12-22 22:34:29'),
('dal017', 'u017', 'd017', '2025-12-22 22:34:29'),
('dal018', 'u018', 'd018', '2025-12-22 22:34:29'),
('dal019', 'u019', 'd019', '2025-12-22 22:34:29'),
('dal020', 'u020', 'd020', '2025-12-22 22:34:29'),
('dal021', 'u021', 'd021', '2025-12-22 22:34:29'),
('dal022', 'u022', 'd022', '2025-12-22 22:34:29'),
('dal023', 'u023', 'd023', '2025-12-22 22:34:29'),
('dal024', 'u024', 'd024', '2025-12-22 22:34:29'),
('dal025', 'u025', 'd025', '2025-12-22 22:34:29'),
('dal026', 'u026', 'd026', '2025-12-22 22:34:29'),
('dal027', 'u027', 'd027', '2025-12-22 22:34:29'),
('dal028', 'u028', 'd028', '2025-12-22 22:34:29'),
('dal029', 'u029', 'd029', '2025-12-22 22:34:29'),
('dal030', 'u030', 'd030', '2025-12-22 22:34:29'),
('dal031', 'u031', 'd031', '2025-12-22 22:34:29'),
('dal032', 'u032', 'd032', '2025-12-22 22:34:29'),
('dal033', 'u033', 'd033', '2025-12-22 22:34:29'),
('dal034', 'u034', 'd034', '2025-12-22 22:34:29'),
('dal035', 'u035', 'd035', '2025-12-22 22:34:29'),
('dal036', 'u036', 'd036', '2025-12-22 22:34:29'),
('dal037', 'u037', 'd037', '2025-12-22 22:34:29'),
('dal038', 'u038', 'd038', '2025-12-22 22:34:29'),
('dal039', 'u039', 'd039', '2025-12-22 22:34:29'),
('dal040', 'u040', 'd040', '2025-12-22 22:34:29');

-- --------------------------------------------------------

--
-- Table structure for table `document_chunk`
--

CREATE TABLE `document_chunk` (
  `chunk_id` char(36) NOT NULL,
  `document_id` char(36) NOT NULL,
  `embedding_id` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `document_chunk`
--

INSERT INTO `document_chunk` (`chunk_id`, `document_id`, `embedding_id`) VALUES
('dc001', 'd001', 'emb_001'),
('dc002', 'd002', 'emb_002'),
('dc003', 'd003', 'emb_003'),
('dc004', 'd004', 'emb_004'),
('dc005', 'd005', 'emb_005'),
('dc006', 'd006', 'emb_006'),
('dc007', 'd007', 'emb_007'),
('dc008', 'd008', 'emb_008'),
('dc009', 'd009', 'emb_009'),
('dc010', 'd010', 'emb_010'),
('dc011', 'd011', 'emb_011'),
('dc012', 'd012', 'emb_012'),
('dc013', 'd013', 'emb_013'),
('dc014', 'd014', 'emb_014'),
('dc015', 'd015', 'emb_015'),
('dc016', 'd016', 'emb_016'),
('dc017', 'd017', 'emb_017'),
('dc018', 'd018', 'emb_018'),
('dc019', 'd019', 'emb_019'),
('dc020', 'd020', 'emb_020'),
('dc021', 'd021', 'emb_021'),
('dc022', 'd022', 'emb_022'),
('dc023', 'd023', 'emb_023'),
('dc024', 'd024', 'emb_024'),
('dc025', 'd025', 'emb_025'),
('dc026', 'd026', 'emb_026'),
('dc027', 'd027', 'emb_027'),
('dc028', 'd028', 'emb_028'),
('dc029', 'd029', 'emb_029'),
('dc030', 'd030', 'emb_030'),
('dc031', 'd031', 'emb_031'),
('dc032', 'd032', 'emb_032'),
('dc033', 'd033', 'emb_033'),
('dc034', 'd034', 'emb_034'),
('dc035', 'd035', 'emb_035'),
('dc036', 'd036', 'emb_036'),
('dc037', 'd037', 'emb_037'),
('dc038', 'd038', 'emb_038'),
('dc039', 'd039', 'emb_039'),
('dc040', 'd040', 'emb_040');

-- --------------------------------------------------------

--
-- Table structure for table `equipment`
--

CREATE TABLE `equipment` (
  `equipment_serial_number` varchar(100) NOT NULL,
  `equipment_model` varchar(100) DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  `manufacturer` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `equipment`
--

INSERT INTO `equipment` (`equipment_serial_number`, `equipment_model`, `category`, `manufacturer`) VALUES
('MED001', 'MRI Magnetom Skyra', 'Imaging', 'Siemens Healthineers'),
('MED002', 'CT Revolution EVO', 'Imaging', 'GE Healthcare'),
('MED003', 'Ventilator V680', 'Life Support', 'GE Healthcare'),
('MED004', 'IntelliVue MX750', 'Monitoring', 'Philips'),
('MED005', 'Defibrillator R Series', 'Emergency', 'Zoll Medical'),
('MED006', 'Ultrasound Affiniti 70', 'Imaging', 'Philips'),
('MED007', 'Infusion Pump Alaris', 'Life Support', 'Becton Dickinson'),
('MED008', 'Anesthesia Perseus A500', 'Surgical', 'Dräger'),
('MED009', 'X-Ray DigitalDiagnost', 'Imaging', 'Philips'),
('MED010', 'ECG MAC 2000', 'Monitoring', 'GE Healthcare'),
('MED011', 'MRI Signa Explorer', 'Imaging', 'GE Healthcare'),
('MED012', 'CT SOMATOM Go', 'Imaging', 'Siemens Healthineers'),
('MED013', 'Ventilator Servo-i', 'Life Support', 'Getinge'),
('MED014', 'Patient Monitor Vista 120', 'Monitoring', 'Dräger'),
('MED015', 'Defibrillator Lifepak 20e', 'Emergency', 'Physio-Control'),
('MED016', 'Ultrasound Voluson E10', 'Imaging', 'GE Healthcare'),
('MED017', 'Infusion Pump Space', 'Life Support', 'B. Braun'),
('MED018', 'Anesthesia Apollo', 'Surgical', 'Dräger'),
('MED019', 'X-Ray Mobilett Elara', 'Imaging', 'Siemens Healthineers'),
('MED020', 'ECG PageWriter TC70', 'Monitoring', 'Philips'),
('MED021', 'MRI Achieva 1.5T', 'Imaging', 'Philips'),
('MED022', 'CT Aquilion Lightning', 'Imaging', 'Canon Medical'),
('MED023', 'Ventilator Bellavista 1000', 'Life Support', 'IMT Medical'),
('MED024', 'Patient Monitor BeneVision', 'Monitoring', 'Mindray'),
('MED025', 'Defibrillator HeartStart XL', 'Emergency', 'Philips'),
('MED026', 'Ultrasound LOGIQ E10', 'Imaging', 'GE Healthcare'),
('MED027', 'Infusion Pump Plum 360', 'Life Support', 'ICU Medical'),
('MED028', 'Anesthesia Flow-i', 'Surgical', 'Getinge'),
('MED029', 'X-Ray RADspeed Pro', 'Imaging', 'Shimadzu'),
('MED030', 'ECG CardioSoft', 'Monitoring', 'GE Healthcare'),
('MED031', 'MRI Ingenia Elition', 'Imaging', 'Philips'),
('MED032', 'CT Brilliance iCT', 'Imaging', 'Philips'),
('MED033', 'Ventilator Hamilton C6', 'Life Support', 'Hamilton Medical'),
('MED034', 'Patient Monitor Life Scope', 'Monitoring', 'Nihon Kohden'),
('MED035', 'Defibrillator Corpuls3', 'Emergency', 'Corpuls'),
('MED036', 'Ultrasound ACUSON Sequoia', 'Imaging', 'Siemens Healthineers'),
('MED037', 'Infusion Pump IVAC 770', 'Life Support', 'Alaris'),
('MED038', 'Anesthesia Zeus IE', 'Surgical', 'Dräger'),
('MED039', 'X-Ray Definium 8000', 'Imaging', 'GE Healthcare'),
('MED040', 'ECG Mortara ELI 380', 'Monitoring', 'Hillrom');

-- --------------------------------------------------------

--
-- Table structure for table `escalation`
--

CREATE TABLE `escalation` (
  `escalation_id` char(36) NOT NULL,
  `ticket_id` char(36) NOT NULL,
  `level` varchar(50) DEFAULT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `escalated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `escalation`
--

INSERT INTO `escalation` (`escalation_id`, `ticket_id`, `level`, `reason`, `escalated_at`) VALUES
('E001', 'T001', 'L2', 'Calibration overdue', '2025-12-22 23:59:16'),
('E002', 'T002', 'L3', 'Critical imaging failure', '2025-12-22 23:59:16'),
('E003', 'T003', 'L3', 'Life support emergency', '2025-12-22 23:59:16'),
('E004', 'T004', 'L1', 'Audit verification', '2025-12-22 23:59:16'),
('E005', 'T005', 'L2', 'Delayed installation', '2025-12-22 23:59:16'),
('E006', 'T006', 'L2', 'Calibration delay', '2025-12-22 23:59:16'),
('E007', 'T007', 'L3', 'Repeated repair failure', '2025-12-22 23:59:16'),
('E008', 'T008', 'L3', 'Ventilator alarm issue', '2025-12-22 23:59:16'),
('E009', 'T009', 'L1', 'Maintenance closure', '2025-12-22 23:59:16'),
('E010', 'T010', 'L2', 'Install SLA breach', '2025-12-22 23:59:16'),
('E011', 'T011', 'L2', 'Calibration overdue', '2025-12-22 23:59:16'),
('E012', 'T012', 'L3', 'CT scan downtime', '2025-12-22 23:59:16'),
('E013', 'T013', 'L3', 'Emergency escalation', '2025-12-22 23:59:16'),
('E014', 'T014', 'L1', 'Preventive audit', '2025-12-22 23:59:16'),
('E015', 'T015', 'L2', 'Delayed install', '2025-12-22 23:59:16'),
('E016', 'T016', 'L2', 'Calibration delay', '2025-12-22 23:59:16'),
('E017', 'T017', 'L3', 'Repair escalation', '2025-12-22 23:59:16'),
('E018', 'T018', 'L3', 'Ventilator critical', '2025-12-22 23:59:16'),
('E019', 'T019', 'L1', 'Maintenance closure', '2025-12-22 23:59:16'),
('E020', 'T020', 'L2', 'Install delay', '2025-12-22 23:59:16'),
('E021', 'T021', 'L2', 'Calibration overdue', '2025-12-22 23:59:16'),
('E022', 'T022', 'L3', 'Imaging outage', '2025-12-22 23:59:16'),
('E023', 'T023', 'L3', 'Life support alert', '2025-12-22 23:59:16'),
('E024', 'T024', 'L1', 'Audit check', '2025-12-22 23:59:16'),
('E025', 'T025', 'L2', 'Install delay', '2025-12-22 23:59:16'),
('E026', 'T026', 'L2', 'Calibration delay', '2025-12-22 23:59:16'),
('E027', 'T027', 'L3', 'Repair escalation', '2025-12-22 23:59:16'),
('E028', 'T028', 'L3', 'Emergency response', '2025-12-22 23:59:16'),
('E029', 'T029', 'L1', 'Maintenance signoff', '2025-12-22 23:59:16'),
('E030', 'T030', 'L2', 'Install delay', '2025-12-22 23:59:16'),
('E031', 'T031', 'L2', 'Calibration overdue', '2025-12-22 23:59:16'),
('E032', 'T032', 'L3', 'CT downtime', '2025-12-22 23:59:16'),
('E033', 'T033', 'L3', 'Critical alert', '2025-12-22 23:59:16'),
('E034', 'T034', 'L1', 'Audit verified', '2025-12-22 23:59:16'),
('E035', 'T035', 'L2', 'Install delay', '2025-12-22 23:59:16'),
('E036', 'T036', 'L2', 'Calibration pending', '2025-12-22 23:59:16'),
('E037', 'T037', 'L3', 'Repair escalation', '2025-12-22 23:59:16'),
('E038', 'T038', 'L3', 'Life support risk', '2025-12-22 23:59:16'),
('E039', 'T039', 'L1', 'Maintenance closed', '2025-12-22 23:59:16'),
('E040', 'T040', 'L2', 'Install SLA breach', '2025-12-22 23:59:16');

-- --------------------------------------------------------

--
-- Table structure for table `fallback_event`
--

CREATE TABLE `fallback_event` (
  `fallback_id` char(36) NOT NULL,
  `chat_session_id` char(36) NOT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `triggered_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fallback_event`
--

INSERT INTO `fallback_event` (`fallback_id`, `chat_session_id`, `reason`, `triggered_at`) VALUES
('fb001', 'cs001', 'Low confidence intent', '2025-12-22 22:37:42'),
('fb002', 'cs002', 'Multiple intents detected', '2025-12-22 22:37:42'),
('fb003', 'cs003', 'SQL query failed', '2025-12-22 22:37:42'),
('fb004', 'cs004', 'Knowledge base missing', '2025-12-22 22:37:42'),
('fb005', 'cs005', 'Ambiguous user query', '2025-12-22 22:37:42'),
('fb006', 'cs006', 'Backend timeout', '2025-12-22 22:37:42'),
('fb007', 'cs007', 'Incomplete invoice data', '2025-12-22 22:37:42'),
('fb008', 'cs008', 'Logistics system delay', '2025-12-22 22:37:42'),
('fb009', 'cs009', 'Authentication failure', '2025-12-22 22:37:42'),
('fb010', 'cs010', 'Unhandled exception', '2025-12-22 22:37:42'),
('fb011', 'cs011', 'AMC data unavailable', '2025-12-22 22:37:42'),
('fb012', 'cs012', 'Document not indexed', '2025-12-22 22:37:42'),
('fb013', 'cs013', 'Ticket creation error', '2025-12-22 22:37:42'),
('fb014', 'cs014', 'Payment gateway error', '2025-12-22 22:37:42'),
('fb015', 'cs015', 'Escalation rule mismatch', '2025-12-22 22:37:42'),
('fb016', 'cs016', 'Fault diagnosis failure', '2025-12-22 22:37:42'),
('fb017', 'cs017', 'Billing engine error', '2025-12-22 22:37:42'),
('fb018', 'cs018', 'Profile service down', '2025-12-22 22:37:42'),
('fb019', 'cs019', 'Cancellation policy unclear', '2025-12-22 22:37:42'),
('fb020', 'cs020', 'AI confidence below threshold', '2025-12-22 22:37:42'),
('fb021', 'cs021', 'Access control failure', '2025-12-22 22:37:42'),
('fb022', 'cs022', 'Order tracking API down', '2025-12-22 22:37:42'),
('fb023', 'cs023', 'Refund rules conflict', '2025-12-22 22:37:42'),
('fb024', 'cs024', 'Chat history unavailable', '2025-12-22 22:37:42'),
('fb025', 'cs025', 'System maintenance', '2025-12-22 22:37:42'),
('fb026', 'cs026', 'SLA rules not matched', '2025-12-22 22:37:42'),
('fb027', 'cs027', 'Replacement logic error', '2025-12-22 22:37:42'),
('fb028', 'cs028', 'Permission denied', '2025-12-22 22:37:42'),
('fb029', 'cs029', 'Feedback service timeout', '2025-12-22 22:37:42'),
('fb030', 'cs030', 'Account service error', '2025-12-22 22:37:42'),
('fb031', 'cs031', 'Document parsing error', '2025-12-22 22:37:42'),
('fb032', 'cs032', 'High response latency', '2025-12-22 22:37:42'),
('fb033', 'cs033', 'Order state mismatch', '2025-12-22 22:37:42'),
('fb034', 'cs034', 'Warranty data missing', '2025-12-22 22:37:42'),
('fb035', 'cs035', 'Refund workflow stalled', '2025-12-22 22:37:42'),
('fb036', 'cs036', 'Login validation failed', '2025-12-22 22:37:42'),
('fb037', 'cs037', 'Engineer scheduling failed', '2025-12-22 22:37:42'),
('fb038', 'cs038', 'Billing cycle mismatch', '2025-12-22 22:37:42'),
('fb039', 'cs039', 'Session expired', '2025-12-22 22:37:42'),
('fb040', 'cs040', 'Human takeover required', '2025-12-22 22:37:42');

-- --------------------------------------------------------

--
-- Table structure for table `fault`
--

CREATE TABLE `fault` (
  `fault_id` char(36) NOT NULL,
  `fault_code` varchar(50) DEFAULT NULL,
  `severity` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fault`
--

INSERT INTO `fault` (`fault_id`, `fault_code`, `severity`) VALUES
('f001', 'SENSOR_FAILURE', 'HIGH'),
('f002', 'CALIBRATION_ERROR', 'MEDIUM'),
('f003', 'POWER_SUPPLY_FAILURE', 'CRITICAL'),
('f004', 'OVERHEATING', 'HIGH'),
('f005', 'IMAGE_ARTIFACT', 'MEDIUM'),
('f006', 'SOFTWARE_MALFUNCTION', 'MEDIUM'),
('f007', 'DISPLAY_FAILURE', 'LOW'),
('f008', 'BATTERY_FAILURE', 'HIGH'),
('f009', 'ALARM_MALFUNCTION', 'CRITICAL'),
('f010', 'SIGNAL_NOISE', 'LOW'),
('f011', 'COIL_FAILURE', 'HIGH'),
('f012', 'TUBE_OVERLOAD', 'CRITICAL'),
('f013', 'GAS_LEAK', 'CRITICAL'),
('f014', 'PRESSURE_SENSOR_FAULT', 'HIGH'),
('f015', 'ECG_LEAD_DISCONNECT', 'LOW'),
('f016', 'PUMP_FLOW_ERROR', 'HIGH'),
('f017', 'VALVE_MALFUNCTION', 'MEDIUM'),
('f018', 'TEMPERATURE_SENSOR_FAULT', 'MEDIUM'),
('f019', 'NETWORK_COMM_ERROR', 'LOW'),
('f020', 'DATA_CORRUPTION', 'MEDIUM'),
('f021', 'IMAGE_DISTORTION', 'MEDIUM'),
('f022', 'RADIATION_LEAK_DETECTED', 'CRITICAL'),
('f023', 'COOLING_SYSTEM_FAILURE', 'HIGH'),
('f024', 'FIRMWARE_CORRUPTION', 'MEDIUM'),
('f025', 'PATIENT_MONITOR_FREEZE', 'HIGH'),
('f026', 'DEFIB_CHARGE_FAILURE', 'CRITICAL'),
('f027', 'ECG_SIGNAL_LOSS', 'MEDIUM'),
('f028', 'ULTRASOUND_PROBE_FAULT', 'HIGH'),
('f029', 'VENTILATION_FLOW_DROP', 'CRITICAL'),
('f030', 'OXYGEN_SENSOR_FAILURE', 'HIGH'),
('f031', 'INFUSION_RATE_MISMATCH', 'CRITICAL'),
('f032', 'DIALYSIS_PRESSURE_DROP', 'HIGH'),
('f033', 'ANESTHESIA_GAS_ERROR', 'CRITICAL'),
('f034', 'SYSTEM_SELF_TEST_FAIL', 'MEDIUM'),
('f035', 'PATIENT_DATA_SYNC_FAIL', 'LOW'),
('f036', 'EMERGENCY_STOP_TRIGGERED', 'CRITICAL'),
('f037', 'MOTOR_DRIVE_FAILURE', 'HIGH'),
('f038', 'LASER_ALIGNMENT_ERROR', 'MEDIUM'),
('f039', 'ELECTRODE_DEGRADATION', 'LOW'),
('f040', 'HARDWARE_SHORT_CIRCUIT', 'CRITICAL');

-- --------------------------------------------------------

--
-- Table structure for table `intent`
--

CREATE TABLE `intent` (
  `intent_id` char(36) NOT NULL,
  `chat_session_id` char(36) NOT NULL,
  `intent_name` varchar(100) DEFAULT NULL,
  `confidence_score` decimal(5,4) DEFAULT NULL,
  `detected_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `intent`
--

INSERT INTO `intent` (`intent_id`, `chat_session_id`, `intent_name`, `confidence_score`, `detected_at`) VALUES
('in001', 'cs001', 'CREATE_SERVICE_REQUEST', 0.9623, '2025-12-22 22:36:45'),
('in002', 'cs002', 'VIEW_INVOICE', 0.9512, '2025-12-22 22:36:45'),
('in003', 'cs003', 'TRACK_ORDER', 0.9731, '2025-12-22 22:36:45'),
('in004', 'cs004', 'CHECK_WARRANTY', 0.9445, '2025-12-22 22:36:45'),
('in005', 'cs005', 'INSTALLATION_HELP', 0.9610, '2025-12-22 22:36:45'),
('in006', 'cs006', 'SERVICE_STATUS', 0.9488, '2025-12-22 22:36:45'),
('in007', 'cs007', 'REFUND_STATUS', 0.9567, '2025-12-22 22:36:45'),
('in008', 'cs008', 'DELIVERY_DELAY', 0.9421, '2025-12-22 22:36:45'),
('in009', 'cs009', 'RESET_PASSWORD', 0.9782, '2025-12-22 22:36:45'),
('in010', 'cs010', 'TECHNICAL_ISSUE', 0.9345, '2025-12-22 22:36:45'),
('in011', 'cs011', 'AMC_DETAILS', 0.9533, '2025-12-22 22:36:45'),
('in012', 'cs012', 'DOCUMENT_DOWNLOAD', 0.9710, '2025-12-22 22:36:45'),
('in013', 'cs013', 'RAISE_TICKET', 0.9666, '2025-12-22 22:36:45'),
('in014', 'cs014', 'PAYMENT_FAILURE', 0.9454, '2025-12-22 22:36:45'),
('in015', 'cs015', 'ESCALATION_REQUEST', 0.9589, '2025-12-22 22:36:45'),
('in016', 'cs016', 'EQUIPMENT_FAULT', 0.9632, '2025-12-22 22:36:45'),
('in017', 'cs017', 'BILLING_ISSUE', 0.9498, '2025-12-22 22:36:45'),
('in018', 'cs018', 'UPDATE_PROFILE', 0.9721, '2025-12-22 22:36:45'),
('in019', 'cs019', 'CANCEL_SERVICE', 0.9415, '2025-12-22 22:36:45'),
('in020', 'cs020', 'AI_FALLBACK', 0.8876, '2025-12-22 22:36:45'),
('in021', 'cs021', 'DOCUMENT_ACCESS', 0.9692, '2025-12-22 22:36:45'),
('in022', 'cs022', 'ORDER_STATUS', 0.9577, '2025-12-22 22:36:45'),
('in023', 'cs023', 'REQUEST_REFUND', 0.9625, '2025-12-22 22:36:45'),
('in024', 'cs024', 'CHAT_HISTORY', 0.9399, '2025-12-22 22:36:45'),
('in025', 'cs025', 'SYSTEM_DOWNTIME', 0.9268, '2025-12-22 22:36:45'),
('in026', 'cs026', 'SLA_QUERY', 0.9511, '2025-12-22 22:36:45'),
('in027', 'cs027', 'EQUIPMENT_REPLACEMENT', 0.9644, '2025-12-22 22:36:45'),
('in028', 'cs028', 'ACCESS_ISSUE', 0.9430, '2025-12-22 22:36:45'),
('in029', 'cs029', 'SUBMIT_FEEDBACK', 0.9755, '2025-12-22 22:36:45'),
('in030', 'cs030', 'ACCOUNT_UPDATE', 0.9687, '2025-12-22 22:36:45'),
('in031', 'cs031', 'DOCUMENT_ERROR', 0.9321, '2025-12-22 22:36:45'),
('in032', 'cs032', 'AI_LATENCY', 0.8899, '2025-12-22 22:36:45'),
('in033', 'cs033', 'ORDER_CANCELLATION', 0.9594, '2025-12-22 22:36:45'),
('in034', 'cs034', 'WARRANTY_CLAIM', 0.9618, '2025-12-22 22:36:45'),
('in035', 'cs035', 'REFUND_DELAY', 0.9476, '2025-12-22 22:36:45'),
('in036', 'cs036', 'LOGIN_ISSUE', 0.9739, '2025-12-22 22:36:45'),
('in037', 'cs037', 'SERVICE_VISIT', 0.9542, '2025-12-22 22:36:45'),
('in038', 'cs038', 'BILLING_CYCLE', 0.9483, '2025-12-22 22:36:45'),
('in039', 'cs039', 'SESSION_TIMEOUT', 0.9364, '2025-12-22 22:36:45'),
('in040', 'cs040', 'HUMAN_HANDOFF', 0.9025, '2025-12-22 22:36:45');

-- --------------------------------------------------------

--
-- Table structure for table `intent_entity`
--

CREATE TABLE `intent_entity` (
  `entity_id` char(36) NOT NULL,
  `intent_id` char(36) NOT NULL,
  `entity_name` varchar(100) DEFAULT NULL,
  `entity_value` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `intent_entity`
--

INSERT INTO `intent_entity` (`entity_id`, `intent_id`, `entity_name`, `entity_value`) VALUES
('ie001', 'in001', 'complaint_id', 'CMP-STATUS'),
('ie002', 'in002', 'accessory_type', 'Medical Accessory'),
('ie003', 'in003', 'escalation_level', 'Level-2'),
('ie004', 'in004', 'fault_category', 'Technical'),
('ie005', 'in005', 'document_type', 'User Manual'),
('ie006', 'in006', 'equipment_type', 'Medical Device'),
('ie007', 'in007', 'product_detail', 'Specification'),
('ie008', 'in008', 'spare_part_type', 'Critical Component'),
('ie009', 'in009', 'spare_part_action', 'Order'),
('ie010', 'in010', 'maintenance_type', 'Preventive'),
('ie011', 'in011', 'billing_issue', 'Invoice Mismatch'),
('ie012', 'in012', 'escalation_level', 'Level-3'),
('ie013', 'in013', 'complaint_id', 'CMP-RECHECK'),
('ie014', 'in014', 'service_priority', 'Emergency'),
('ie015', 'in015', 'installation_date', 'Scheduled'),
('ie016', 'in016', 'invoice_action', 'Download'),
('ie017', 'in017', 'maintenance_type', 'Preventive'),
('ie018', 'in018', 'refund_type', 'Credit'),
('ie019', 'in019', 'shipment_issue', 'Delay'),
('ie020', 'in020', 'amc_action', 'Renewal'),
('ie021', 'in021', 'amc_status', 'Active'),
('ie022', 'in022', 'shipment_issue', 'Damage'),
('ie023', 'in023', 'warranty_action', 'Extension'),
('ie024', 'in024', 'warranty_status', 'Valid'),
('ie025', 'in025', 'delivery_info', 'Expected Date'),
('ie026', 'in026', 'compliance_doc', 'Regulatory Certificate'),
('ie027', 'in027', 'order_status', 'In Progress'),
('ie028', 'in028', 'support_channel', 'Customer Support'),
('ie029', 'in029', 'service_status', 'In Progress'),
('ie030', 'in030', 'visit_action', 'Reschedule'),
('ie031', 'in031', 'downtime_type', 'Unplanned'),
('ie032', 'in032', 'tracking_type', 'Spare Part'),
('ie033', 'in033', 'service_schedule', 'Annual'),
('ie034', 'in034', 'update_type', 'Software'),
('ie035', 'in035', 'usage_document', 'Operational Guidelines'),
('ie036', 'in036', 'training_type', 'Equipment Handling'),
('ie037', 'in037', 'relocation_reason', 'Department Shift'),
('ie038', 'in038', 'contact_role', 'Service Engineer'),
('ie039', 'in039', 'delay_reason', 'Logistics'),
('ie040', 'in040', 'decommission_type', 'Permanent');

-- --------------------------------------------------------

--
-- Table structure for table `invoice`
--

CREATE TABLE `invoice` (
  `invoice_id` char(36) NOT NULL,
  `client_id` char(36) NOT NULL,
  `billing_period` varchar(50) DEFAULT NULL,
  `total_amount` decimal(12,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `invoice`
--

INSERT INTO `invoice` (`invoice_id`, `client_id`, `billing_period`, `total_amount`) VALUES
('i001', 'c001', '2025-Q1', 125000.00),
('i002', 'c002', '2025-Q1', 98000.00),
('i003', 'c003', '2025-Q1', 156500.00),
('i004', 'c004', '2025-Q1', 72000.00),
('i005', 'c005', '2025-Q1', 134000.00),
('i006', 'c006', '2025-Q1', 89000.00),
('i007', 'c007', '2025-Q1', 142300.00),
('i008', 'c008', '2025-Q1', 67000.00),
('i009', 'c009', '2025-Q1', 153200.00),
('i010', 'c010', '2025-Q1', 110000.00),
('i011', 'c011', '2025-Q1', 99000.00),
('i012', 'c012', '2025-Q1', 76000.00),
('i013', 'c013', '2025-Q1', 165000.00),
('i014', 'c014', '2025-Q1', 88000.00),
('i015', 'c015', '2025-Q1', 145600.00),
('i016', 'c016', '2025-Q1', 101000.00),
('i017', 'c017', '2025-Q1', 138400.00),
('i018', 'c018', '2025-Q1', 92000.00),
('i019', 'c019', '2025-Q1', 159800.00),
('i020', 'c020', '2025-Q1', 107500.00),
('i021', 'c021', '2025-Q1', 130000.00),
('i022', 'c022', '2025-Q1', 84000.00),
('i023', 'c023', '2025-Q1', 149900.00),
('i024', 'c024', '2025-Q1', 96000.00),
('i025', 'c025', '2025-Q1', 141000.00),
('i026', 'c026', '2025-Q1', 88000.00),
('i027', 'c027', '2025-Q1', 135600.00),
('i028', 'c028', '2025-Q1', 91000.00),
('i029', 'c029', '2025-Q1', 158200.00),
('i030', 'c030', '2025-Q1', 102000.00),
('i031', 'c031', '2025-Q1', 128500.00),
('i032', 'c032', '2025-Q1', 86000.00),
('i033', 'c033', '2025-Q1', 152000.00),
('i034', 'c034', '2025-Q1', 94000.00),
('i035', 'c035', '2025-Q1', 139800.00),
('i036', 'c036', '2025-Q1', 90000.00),
('i037', 'c037', '2025-Q1', 160000.00),
('i038', 'c038', '2025-Q1', 97000.00),
('i039', 'c039', '2025-Q1', 148600.00),
('i040', 'c040', '2025-Q1', 112000.00);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` char(36) NOT NULL,
  `client_id` char(36) NOT NULL,
  `purchase_order_number` varchar(100) DEFAULT NULL,
  `order_type` varchar(50) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `client_id`, `purchase_order_number`, `order_type`, `status`) VALUES
('o001', 'c001', 'MED-PO-1001', 'MEDICAL_EQUIPMENT', 'DELIVERED'),
('o002', 'c002', 'MED-PO-1002', 'MEDICAL_EQUIPMENT', 'DELIVERED'),
('o003', 'c003', 'MED-PO-1003', 'MEDICAL_EQUIPMENT', 'SHIPPED'),
('o004', 'c004', 'MED-PO-1004', 'MEDICAL_EQUIPMENT', 'DELIVERED'),
('o005', 'c005', 'MED-PO-1005', 'MEDICAL_EQUIPMENT', 'PROCESSING'),
('o006', 'c006', 'MED-PO-1006', 'MEDICAL_EQUIPMENT', 'DELIVERED'),
('o007', 'c007', 'MED-PO-1007', 'MEDICAL_EQUIPMENT', 'SHIPPED'),
('o008', 'c008', 'MED-PO-1008', 'MEDICAL_EQUIPMENT', 'DELIVERED'),
('o009', 'c009', 'MED-PO-1009', 'MEDICAL_EQUIPMENT', 'PROCESSING'),
('o010', 'c010', 'MED-PO-1010', 'MEDICAL_EQUIPMENT', 'DELIVERED'),
('o011', 'c011', 'MED-PO-1011', 'IMAGING_DEVICE', 'DELIVERED'),
('o012', 'c012', 'MED-PO-1012', 'IMAGING_DEVICE', 'SHIPPED'),
('o013', 'c013', 'MED-PO-1013', 'IMAGING_DEVICE', 'DELIVERED'),
('o014', 'c014', 'MED-PO-1014', 'IMAGING_DEVICE', 'PROCESSING'),
('o015', 'c015', 'MED-PO-1015', 'IMAGING_DEVICE', 'DELIVERED'),
('o016', 'c016', 'MED-PO-1016', 'LIFE_SUPPORT_DEVICE', 'DELIVERED'),
('o017', 'c017', 'MED-PO-1017', 'LIFE_SUPPORT_DEVICE', 'SHIPPED'),
('o018', 'c018', 'MED-PO-1018', 'LIFE_SUPPORT_DEVICE', 'DELIVERED'),
('o019', 'c019', 'MED-PO-1019', 'LIFE_SUPPORT_DEVICE', 'PROCESSING'),
('o020', 'c020', 'MED-PO-1020', 'LIFE_SUPPORT_DEVICE', 'DELIVERED'),
('o021', 'c021', 'MED-PO-1021', 'SURGICAL_EQUIPMENT', 'DELIVERED'),
('o022', 'c022', 'MED-PO-1022', 'SURGICAL_EQUIPMENT', 'SHIPPED'),
('o023', 'c023', 'MED-PO-1023', 'SURGICAL_EQUIPMENT', 'DELIVERED'),
('o024', 'c024', 'MED-PO-1024', 'SURGICAL_EQUIPMENT', 'PROCESSING'),
('o025', 'c025', 'MED-PO-1025', 'SURGICAL_EQUIPMENT', 'DELIVERED'),
('o026', 'c026', 'MED-PO-1026', 'DIAGNOSTIC_DEVICE', 'DELIVERED'),
('o027', 'c027', 'MED-PO-1027', 'DIAGNOSTIC_DEVICE', 'SHIPPED'),
('o028', 'c028', 'MED-PO-1028', 'DIAGNOSTIC_DEVICE', 'DELIVERED'),
('o029', 'c029', 'MED-PO-1029', 'DIAGNOSTIC_DEVICE', 'PROCESSING'),
('o030', 'c030', 'MED-PO-1030', 'DIAGNOSTIC_DEVICE', 'DELIVERED'),
('o031', 'c031', 'MED-PO-1031', 'EMERGENCY_EQUIPMENT', 'DELIVERED'),
('o032', 'c032', 'MED-PO-1032', 'EMERGENCY_EQUIPMENT', 'SHIPPED'),
('o033', 'c033', 'MED-PO-1033', 'EMERGENCY_EQUIPMENT', 'DELIVERED'),
('o034', 'c034', 'MED-PO-1034', 'EMERGENCY_EQUIPMENT', 'PROCESSING'),
('o035', 'c035', 'MED-PO-1035', 'EMERGENCY_EQUIPMENT', 'DELIVERED'),
('o036', 'c036', 'MED-PO-1036', 'MONITORING_DEVICE', 'DELIVERED'),
('o037', 'c037', 'MED-PO-1037', 'MONITORING_DEVICE', 'SHIPPED'),
('o038', 'c038', 'MED-PO-1038', 'MONITORING_DEVICE', 'DELIVERED'),
('o039', 'c039', 'MED-PO-1039', 'MONITORING_DEVICE', 'PROCESSING'),
('o040', 'c040', 'MED-PO-1040', 'MONITORING_DEVICE', 'DELIVERED');

-- --------------------------------------------------------

--
-- Table structure for table `prompt_version`
--

CREATE TABLE `prompt_version` (
  `prompt_id` char(36) NOT NULL,
  `model_id` char(36) NOT NULL,
  `intent_name` varchar(100) DEFAULT NULL,
  `prompt_version` varchar(50) DEFAULT NULL,
  `active_flag` tinyint(1) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `service_fault`
--

CREATE TABLE `service_fault` (
  `id` char(36) NOT NULL,
  `service_request_id` char(36) NOT NULL,
  `fault_id` char(36) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `service_request`
--

CREATE TABLE `service_request` (
  `service_request_id` char(36) NOT NULL,
  `equipment_serial_number` varchar(100) NOT NULL,
  `service_type` varchar(50) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `service_request`
--

INSERT INTO `service_request` (`service_request_id`, `equipment_serial_number`, `service_type`, `status`, `created_at`) VALUES
('SR001', 'MED001', 'CALIBRATION', 'OPEN', '2025-12-22 23:59:16'),
('SR002', 'MED002', 'REPAIR', 'IN_PROGRESS', '2025-12-22 23:59:16'),
('SR003', 'MED003', 'EMERGENCY_SERVICE', 'OPEN', '2025-12-22 23:59:16'),
('SR004', 'MED004', 'PREVENTIVE_MAINTENANCE', 'CLOSED', '2025-12-22 23:59:16'),
('SR005', 'MED005', 'INSTALLATION', 'OPEN', '2025-12-22 23:59:16'),
('SR006', 'MED006', 'CALIBRATION', 'OPEN', '2025-12-22 23:59:16'),
('SR007', 'MED007', 'REPAIR', 'IN_PROGRESS', '2025-12-22 23:59:16'),
('SR008', 'MED008', 'EMERGENCY_SERVICE', 'OPEN', '2025-12-22 23:59:16'),
('SR009', 'MED009', 'PREVENTIVE_MAINTENANCE', 'CLOSED', '2025-12-22 23:59:16'),
('SR010', 'MED010', 'INSTALLATION', 'OPEN', '2025-12-22 23:59:16'),
('SR011', 'MED011', 'CALIBRATION', 'OPEN', '2025-12-22 23:59:16'),
('SR012', 'MED012', 'REPAIR', 'IN_PROGRESS', '2025-12-22 23:59:16'),
('SR013', 'MED013', 'EMERGENCY_SERVICE', 'OPEN', '2025-12-22 23:59:16'),
('SR014', 'MED014', 'PREVENTIVE_MAINTENANCE', 'CLOSED', '2025-12-22 23:59:16'),
('SR015', 'MED015', 'INSTALLATION', 'OPEN', '2025-12-22 23:59:16'),
('SR016', 'MED016', 'CALIBRATION', 'OPEN', '2025-12-22 23:59:16'),
('SR017', 'MED017', 'REPAIR', 'IN_PROGRESS', '2025-12-22 23:59:16'),
('SR018', 'MED018', 'EMERGENCY_SERVICE', 'OPEN', '2025-12-22 23:59:16'),
('SR019', 'MED019', 'PREVENTIVE_MAINTENANCE', 'CLOSED', '2025-12-22 23:59:16'),
('SR020', 'MED020', 'INSTALLATION', 'OPEN', '2025-12-22 23:59:16'),
('SR021', 'MED021', 'CALIBRATION', 'OPEN', '2025-12-22 23:59:16'),
('SR022', 'MED022', 'REPAIR', 'IN_PROGRESS', '2025-12-22 23:59:16'),
('SR023', 'MED023', 'EMERGENCY_SERVICE', 'OPEN', '2025-12-22 23:59:16'),
('SR024', 'MED024', 'PREVENTIVE_MAINTENANCE', 'CLOSED', '2025-12-22 23:59:16'),
('SR025', 'MED025', 'INSTALLATION', 'OPEN', '2025-12-22 23:59:16'),
('SR026', 'MED026', 'CALIBRATION', 'OPEN', '2025-12-22 23:59:16'),
('SR027', 'MED027', 'REPAIR', 'IN_PROGRESS', '2025-12-22 23:59:16'),
('SR028', 'MED028', 'EMERGENCY_SERVICE', 'OPEN', '2025-12-22 23:59:16'),
('SR029', 'MED029', 'PREVENTIVE_MAINTENANCE', 'CLOSED', '2025-12-22 23:59:16'),
('SR030', 'MED030', 'INSTALLATION', 'OPEN', '2025-12-22 23:59:16'),
('SR031', 'MED031', 'CALIBRATION', 'OPEN', '2025-12-22 23:59:16'),
('SR032', 'MED032', 'REPAIR', 'IN_PROGRESS', '2025-12-22 23:59:16'),
('SR033', 'MED033', 'EMERGENCY_SERVICE', 'OPEN', '2025-12-22 23:59:16'),
('SR034', 'MED034', 'PREVENTIVE_MAINTENANCE', 'CLOSED', '2025-12-22 23:59:16'),
('SR035', 'MED035', 'INSTALLATION', 'OPEN', '2025-12-22 23:59:16'),
('SR036', 'MED036', 'CALIBRATION', 'OPEN', '2025-12-22 23:59:16'),
('SR037', 'MED037', 'REPAIR', 'IN_PROGRESS', '2025-12-22 23:59:16'),
('SR038', 'MED038', 'EMERGENCY_SERVICE', 'OPEN', '2025-12-22 23:59:16'),
('SR039', 'MED039', 'PREVENTIVE_MAINTENANCE', 'CLOSED', '2025-12-22 23:59:16'),
('SR040', 'MED040', 'INSTALLATION', 'OPEN', '2025-12-22 23:59:16');

-- --------------------------------------------------------

--
-- Table structure for table `shipment`
--

CREATE TABLE `shipment` (
  `shipment_id` char(36) NOT NULL,
  `order_id` char(36) NOT NULL,
  `carrier` varchar(100) DEFAULT NULL,
  `delivery_status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `shipment`
--

INSERT INTO `shipment` (`shipment_id`, `order_id`, `carrier`, `delivery_status`) VALUES
('s001', 'o001', 'BlueDart', 'DELIVERED'),
('s002', 'o002', 'DTDC', 'IN_TRANSIT'),
('s003', 'o003', 'FedEx', 'DELIVERED'),
('s004', 'o004', 'Delhivery', 'CANCELLED'),
('s005', 'o005', 'BlueDart', 'DELIVERED'),
('s006', 'o006', 'FedEx', 'DELIVERED'),
('s007', 'o007', 'DHL', 'DELIVERED'),
('s008', 'o008', 'DTDC', 'IN_TRANSIT'),
('s009', 'o009', 'BlueDart', 'DELIVERED'),
('s010', 'o010', 'FedEx', 'DELIVERED'),
('s011', 'o011', 'Delhivery', 'DELIVERED'),
('s012', 'o012', 'DTDC', 'IN_TRANSIT'),
('s013', 'o013', 'DHL', 'DELIVERED'),
('s014', 'o014', 'FedEx', 'DELIVERED'),
('s015', 'o015', 'BlueDart', 'DELIVERED'),
('s016', 'o016', 'Delhivery', 'DELIVERED'),
('s017', 'o017', 'DTDC', 'IN_TRANSIT'),
('s018', 'o018', 'FedEx', 'DELIVERED'),
('s019', 'o019', 'BlueDart', 'DELIVERED'),
('s020', 'o020', 'DHL', 'DELIVERED'),
('s021', 'o021', 'FedEx', 'DELIVERED'),
('s022', 'o022', 'DTDC', 'IN_TRANSIT'),
('s023', 'o023', 'BlueDart', 'DELIVERED'),
('s024', 'o024', 'FedEx', 'DELIVERED'),
('s025', 'o025', 'DHL', 'DELIVERED'),
('s026', 'o026', 'Delhivery', 'DELIVERED'),
('s027', 'o027', 'DTDC', 'IN_TRANSIT'),
('s028', 'o028', 'BlueDart', 'DELIVERED'),
('s029', 'o029', 'FedEx', 'DELIVERED'),
('s030', 'o030', 'DHL', 'DELIVERED'),
('s031', 'o031', 'BlueDart', 'DELIVERED'),
('s032', 'o032', 'DTDC', 'IN_TRANSIT'),
('s033', 'o033', 'FedEx', 'DELIVERED'),
('s034', 'o034', 'DHL', 'DELIVERED'),
('s035', 'o035', 'Delhivery', 'DELIVERED'),
('s036', 'o036', 'FedEx', 'DELIVERED'),
('s037', 'o037', 'DTDC', 'IN_TRANSIT'),
('s038', 'o038', 'BlueDart', 'DELIVERED'),
('s039', 'o039', 'FedEx', 'DELIVERED'),
('s040', 'o040', 'DHL', 'DELIVERED');

-- --------------------------------------------------------

--
-- Table structure for table `sla`
--

CREATE TABLE `sla` (
  `sla_id` char(36) NOT NULL,
  `service_type` varchar(50) DEFAULT NULL,
  `response_time_hrs` int(11) DEFAULT NULL,
  `resolution_time_hrs` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sla`
--

INSERT INTO `sla` (`sla_id`, `service_type`, `response_time_hrs`, `resolution_time_hrs`) VALUES
('sla001', 'REPAIR', 4, 24),
('sla002', 'INSTALLATION', 8, 48),
('sla003', 'MAINTENANCE', 6, 36),
('sla004', 'REPAIR', 4, 24),
('sla005', 'INSTALLATION', 8, 48),
('sla006', 'MAINTENANCE', 6, 36),
('sla007', 'REPAIR', 4, 24),
('sla008', 'INSTALLATION', 8, 48),
('sla009', 'MAINTENANCE', 6, 36),
('sla010', 'REPAIR', 4, 24),
('sla011', 'INSTALLATION', 8, 48),
('sla012', 'MAINTENANCE', 6, 36),
('sla013', 'REPAIR', 4, 24),
('sla014', 'INSTALLATION', 8, 48),
('sla015', 'MAINTENANCE', 6, 36),
('sla016', 'REPAIR', 4, 24),
('sla017', 'INSTALLATION', 8, 48),
('sla018', 'MAINTENANCE', 6, 36),
('sla019', 'REPAIR', 4, 24),
('sla020', 'INSTALLATION', 8, 48),
('sla021', 'MAINTENANCE', 6, 36),
('sla022', 'REPAIR', 4, 24),
('sla023', 'INSTALLATION', 8, 48),
('sla024', 'MAINTENANCE', 6, 36),
('sla025', 'REPAIR', 4, 24),
('sla026', 'INSTALLATION', 8, 48),
('sla027', 'MAINTENANCE', 6, 36),
('sla028', 'REPAIR', 4, 24),
('sla029', 'INSTALLATION', 8, 48),
('sla030', 'MAINTENANCE', 6, 36),
('sla031', 'REPAIR', 4, 24),
('sla032', 'INSTALLATION', 8, 48),
('sla033', 'MAINTENANCE', 6, 36),
('sla034', 'REPAIR', 4, 24),
('sla035', 'INSTALLATION', 8, 48),
('sla036', 'MAINTENANCE', 6, 36),
('sla037', 'REPAIR', 4, 24),
('sla038', 'INSTALLATION', 8, 48),
('sla039', 'MAINTENANCE', 6, 36),
('sla040', 'REPAIR', 4, 24);

-- --------------------------------------------------------

--
-- Table structure for table `ticket`
--

CREATE TABLE `ticket` (
  `ticket_id` char(36) NOT NULL,
  `service_request_id` char(36) NOT NULL,
  `status` varchar(50) DEFAULT NULL,
  `opened_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ticket`
--

INSERT INTO `ticket` (`ticket_id`, `service_request_id`, `status`, `opened_at`) VALUES
('T001', 'SR001', 'OPEN', '2025-12-22 23:59:16'),
('T002', 'SR002', 'IN_PROGRESS', '2025-12-22 23:59:16'),
('T003', 'SR003', 'OPEN', '2025-12-22 23:59:16'),
('T004', 'SR004', 'CLOSED', '2025-12-22 23:59:16'),
('T005', 'SR005', 'OPEN', '2025-12-22 23:59:16'),
('T006', 'SR006', 'OPEN', '2025-12-22 23:59:16'),
('T007', 'SR007', 'IN_PROGRESS', '2025-12-22 23:59:16'),
('T008', 'SR008', 'OPEN', '2025-12-22 23:59:16'),
('T009', 'SR009', 'CLOSED', '2025-12-22 23:59:16'),
('T010', 'SR010', 'OPEN', '2025-12-22 23:59:16'),
('T011', 'SR011', 'OPEN', '2025-12-22 23:59:16'),
('T012', 'SR012', 'IN_PROGRESS', '2025-12-22 23:59:16'),
('T013', 'SR013', 'OPEN', '2025-12-22 23:59:16'),
('T014', 'SR014', 'CLOSED', '2025-12-22 23:59:16'),
('T015', 'SR015', 'OPEN', '2025-12-22 23:59:16'),
('T016', 'SR016', 'OPEN', '2025-12-22 23:59:16'),
('T017', 'SR017', 'IN_PROGRESS', '2025-12-22 23:59:16'),
('T018', 'SR018', 'OPEN', '2025-12-22 23:59:16'),
('T019', 'SR019', 'CLOSED', '2025-12-22 23:59:16'),
('T020', 'SR020', 'OPEN', '2025-12-22 23:59:16'),
('T021', 'SR021', 'OPEN', '2025-12-22 23:59:16'),
('T022', 'SR022', 'IN_PROGRESS', '2025-12-22 23:59:16'),
('T023', 'SR023', 'OPEN', '2025-12-22 23:59:16'),
('T024', 'SR024', 'CLOSED', '2025-12-22 23:59:16'),
('T025', 'SR025', 'OPEN', '2025-12-22 23:59:16'),
('T026', 'SR026', 'OPEN', '2025-12-22 23:59:16'),
('T027', 'SR027', 'IN_PROGRESS', '2025-12-22 23:59:16'),
('T028', 'SR028', 'OPEN', '2025-12-22 23:59:16'),
('T029', 'SR029', 'CLOSED', '2025-12-22 23:59:16'),
('T030', 'SR030', 'OPEN', '2025-12-22 23:59:16'),
('T031', 'SR031', 'OPEN', '2025-12-22 23:59:16'),
('T032', 'SR032', 'IN_PROGRESS', '2025-12-22 23:59:16'),
('T033', 'SR033', 'OPEN', '2025-12-22 23:59:16'),
('T034', 'SR034', 'CLOSED', '2025-12-22 23:59:16'),
('T035', 'SR035', 'OPEN', '2025-12-22 23:59:16'),
('T036', 'SR036', 'OPEN', '2025-12-22 23:59:16'),
('T037', 'SR037', 'IN_PROGRESS', '2025-12-22 23:59:16'),
('T038', 'SR038', 'OPEN', '2025-12-22 23:59:16'),
('T039', 'SR039', 'CLOSED', '2025-12-22 23:59:16'),
('T040', 'SR040', 'OPEN', '2025-12-22 23:59:16');

-- --------------------------------------------------------

--
-- Table structure for table `user_account`
--

CREATE TABLE `user_account` (
  `user_id` char(36) NOT NULL,
  `client_id` char(36) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `role` varchar(50) DEFAULT NULL,
  `is_verified` tinyint(1) DEFAULT NULL,
  `last_login` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_account`
--

INSERT INTO `user_account` (`user_id`, `client_id`, `email`, `role`, `is_verified`, `last_login`) VALUES
('u001', 'c001', 'user1@acme.com', 'ADMIN', 1, '2025-12-22 22:24:02'),
('u002', 'c002', 'user2@beta.com', 'USER', 1, '2025-12-22 22:24:02'),
('u003', 'c003', 'user3@cloudnova.com', 'ADMIN', 1, '2025-12-22 22:24:02'),
('u004', 'c004', 'user4@dataforge.com', 'USER', 0, '2025-12-22 22:24:02'),
('u005', 'c005', 'user5@edgeworks.com', 'ADMIN', 1, '2025-12-22 22:24:02'),
('u006', 'c006', 'user6@finpulse.com', 'USER', 1, '2025-12-22 22:24:02'),
('u007', 'c007', 'user7@gridx.com', 'ADMIN', 1, '2025-12-22 22:24:02'),
('u008', 'c008', 'user8@hexaware.com', 'USER', 1, '2025-12-22 22:24:02'),
('u009', 'c009', 'user9@infini.com', 'ADMIN', 1, '2025-12-22 22:24:02'),
('u010', 'c010', 'user10@jetstream.com', 'USER', 1, '2025-12-22 22:24:02'),
('u011', 'c011', 'user11@kubesoft.com', 'ADMIN', 1, '2025-12-22 22:24:02'),
('u012', 'c012', 'user12@logicbay.com', 'USER', 1, '2025-12-22 22:24:02'),
('u013', 'c013', 'user13@metastack.com', 'ADMIN', 1, '2025-12-22 22:24:02'),
('u014', 'c014', 'user14@neocloud.com', 'USER', 1, '2025-12-22 22:24:02'),
('u015', 'c015', 'user15@opticore.com', 'ADMIN', 1, '2025-12-22 22:24:02'),
('u016', 'c016', 'user16@primeai.com', 'USER', 1, '2025-12-22 22:24:02'),
('u017', 'c017', 'user17@quantum.com', 'ADMIN', 1, '2025-12-22 22:24:02'),
('u018', 'c018', 'user18@rapidtech.com', 'USER', 1, '2025-12-22 22:24:02'),
('u019', 'c019', 'user19@skynetics.com', 'ADMIN', 1, '2025-12-22 22:24:02'),
('u020', 'c020', 'user20@techhive.com', 'USER', 1, '2025-12-22 22:24:02'),
('u021', 'c021', 'user21@ultrasoft.com', 'ADMIN', 1, '2025-12-22 22:24:02'),
('u022', 'c022', 'user22@vectorsys.com', 'USER', 1, '2025-12-22 22:24:02'),
('u023', 'c023', 'user23@wavelogic.com', 'ADMIN', 1, '2025-12-22 22:24:02'),
('u024', 'c024', 'user24@xenolabs.com', 'USER', 1, '2025-12-22 22:24:02'),
('u025', 'c025', 'user25@yieldtech.com', 'ADMIN', 1, '2025-12-22 22:24:02'),
('u026', 'c026', 'user26@zencore.com', 'USER', 1, '2025-12-22 22:24:02'),
('u027', 'c027', 'user27@alphaone.com', 'ADMIN', 1, '2025-12-22 22:24:02'),
('u028', 'c028', 'user28@brightai.com', 'USER', 1, '2025-12-22 22:24:02'),
('u029', 'c029', 'user29@corenet.com', 'ADMIN', 1, '2025-12-22 22:24:02'),
('u030', 'c030', 'user30@deepstack.com', 'USER', 1, '2025-12-22 22:24:02'),
('u031', 'c031', 'user31@evotech.com', 'ADMIN', 1, '2025-12-22 22:24:02'),
('u032', 'c032', 'user32@fluxai.com', 'USER', 1, '2025-12-22 22:24:02'),
('u033', 'c033', 'user33@gigasoft.com', 'ADMIN', 1, '2025-12-22 22:24:02'),
('u034', 'c034', 'user34@hyperloop.com', 'USER', 1, '2025-12-22 22:24:02'),
('u035', 'c035', 'user35@innova.com', 'ADMIN', 1, '2025-12-22 22:24:02'),
('u036', 'c036', 'user36@joulesys.com', 'USER', 1, '2025-12-22 22:24:02'),
('u037', 'c037', 'user37@kappaai.com', 'ADMIN', 1, '2025-12-22 22:24:02'),
('u038', 'c038', 'user38@lambdatech.com', 'USER', 1, '2025-12-22 22:24:02'),
('u039', 'c039', 'user39@matrixops.com', 'ADMIN', 1, '2025-12-22 22:24:02'),
('u040', 'c040', 'user40@novagen.com', 'USER', 1, '2025-12-22 22:24:02');

-- --------------------------------------------------------

--
-- Table structure for table `user_feedback`
--

CREATE TABLE `user_feedback` (
  `feedback_id` char(36) NOT NULL,
  `chat_session_id` char(36) NOT NULL,
  `rating` int(11) DEFAULT NULL,
  `comments` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `warranty`
--

CREATE TABLE `warranty` (
  `warranty_id` char(36) NOT NULL,
  `equipment_serial_number` varchar(100) NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `warranty`
--

INSERT INTO `warranty` (`warranty_id`, `equipment_serial_number`, `start_date`, `end_date`) VALUES
('W001', 'MED001', '2024-01-01', '2029-01-01'),
('W002', 'MED002', '2024-01-01', '2029-01-01'),
('W003', 'MED003', '2024-01-01', '2028-01-01'),
('W004', 'MED004', '2024-01-01', '2028-01-01'),
('W005', 'MED005', '2024-01-01', '2027-01-01'),
('W006', 'MED006', '2024-01-01', '2029-01-01'),
('W007', 'MED007', '2024-01-01', '2028-01-01'),
('W008', 'MED008', '2024-01-01', '2029-01-01'),
('W009', 'MED009', '2024-01-01', '2028-01-01'),
('W010', 'MED010', '2024-01-01', '2027-01-01'),
('W011', 'MED011', '2024-01-01', '2029-01-01'),
('W012', 'MED012', '2024-01-01', '2029-01-01'),
('W013', 'MED013', '2024-01-01', '2028-01-01'),
('W014', 'MED014', '2024-01-01', '2028-01-01'),
('W015', 'MED015', '2024-01-01', '2027-01-01'),
('W016', 'MED016', '2024-01-01', '2029-01-01'),
('W017', 'MED017', '2024-01-01', '2028-01-01'),
('W018', 'MED018', '2024-01-01', '2029-01-01'),
('W019', 'MED019', '2024-01-01', '2028-01-01'),
('W020', 'MED020', '2024-01-01', '2027-01-01'),
('W021', 'MED021', '2024-01-01', '2029-01-01'),
('W022', 'MED022', '2024-01-01', '2029-01-01'),
('W023', 'MED023', '2024-01-01', '2028-01-01'),
('W024', 'MED024', '2024-01-01', '2028-01-01'),
('W025', 'MED025', '2024-01-01', '2027-01-01'),
('W026', 'MED026', '2024-01-01', '2029-01-01'),
('W027', 'MED027', '2024-01-01', '2028-01-01'),
('W028', 'MED028', '2024-01-01', '2029-01-01'),
('W029', 'MED029', '2024-01-01', '2028-01-01'),
('W030', 'MED030', '2024-01-01', '2027-01-01'),
('W031', 'MED031', '2024-01-01', '2029-01-01'),
('W032', 'MED032', '2024-01-01', '2029-01-01'),
('W033', 'MED033', '2024-01-01', '2028-01-01'),
('W034', 'MED034', '2024-01-01', '2028-01-01'),
('W035', 'MED035', '2024-01-01', '2027-01-01'),
('W036', 'MED036', '2024-01-01', '2029-01-01'),
('W037', 'MED037', '2024-01-01', '2028-01-01'),
('W038', 'MED038', '2024-01-01', '2029-01-01'),
('W039', 'MED039', '2024-01-01', '2028-01-01'),
('W040', 'MED040', '2024-01-01', '2027-01-01');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `ai_metric`
--
ALTER TABLE `ai_metric`
  ADD PRIMARY KEY (`metric_id`),
  ADD KEY `fk_metric_session` (`chat_session_id`);

--
-- Indexes for table `ai_model`
--
ALTER TABLE `ai_model`
  ADD PRIMARY KEY (`model_id`);

--
-- Indexes for table `ai_routing`
--
ALTER TABLE `ai_routing`
  ADD PRIMARY KEY (`routing_id`),
  ADD KEY `fk_routing_intent` (`intent_id`);

--
-- Indexes for table `amc`
--
ALTER TABLE `amc`
  ADD PRIMARY KEY (`amc_contract_id`),
  ADD KEY `fk_amc_equipment` (`equipment_serial_number`);

--
-- Indexes for table `auth_session`
--
ALTER TABLE `auth_session`
  ADD PRIMARY KEY (`session_id`),
  ADD KEY `fk_auth_user` (`user_id`);

--
-- Indexes for table `chat_message`
--
ALTER TABLE `chat_message`
  ADD PRIMARY KEY (`message_id`),
  ADD KEY `fk_message_session` (`chat_session_id`);

--
-- Indexes for table `chat_session`
--
ALTER TABLE `chat_session`
  ADD PRIMARY KEY (`chat_session_id`),
  ADD KEY `fk_chat_user` (`user_id`);

--
-- Indexes for table `client`
--
ALTER TABLE `client`
  ADD PRIMARY KEY (`client_id`);

--
-- Indexes for table `compliance`
--
ALTER TABLE `compliance`
  ADD PRIMARY KEY (`compliance_id`);

--
-- Indexes for table `credit_refund`
--
ALTER TABLE `credit_refund`
  ADD PRIMARY KEY (`credit_id`),
  ADD KEY `fk_credit_invoice` (`invoice_id`);

--
-- Indexes for table `document`
--
ALTER TABLE `document`
  ADD PRIMARY KEY (`document_id`);

--
-- Indexes for table `document_access_log`
--
ALTER TABLE `document_access_log`
  ADD PRIMARY KEY (`access_id`),
  ADD KEY `fk_dal_user` (`user_id`),
  ADD KEY `fk_dal_document` (`document_id`);

--
-- Indexes for table `document_chunk`
--
ALTER TABLE `document_chunk`
  ADD PRIMARY KEY (`chunk_id`),
  ADD KEY `fk_chunk_document` (`document_id`);

--
-- Indexes for table `equipment`
--
ALTER TABLE `equipment`
  ADD PRIMARY KEY (`equipment_serial_number`);

--
-- Indexes for table `escalation`
--
ALTER TABLE `escalation`
  ADD PRIMARY KEY (`escalation_id`),
  ADD KEY `fk_escalation_ticket` (`ticket_id`);

--
-- Indexes for table `fallback_event`
--
ALTER TABLE `fallback_event`
  ADD PRIMARY KEY (`fallback_id`),
  ADD KEY `fk_fallback_session` (`chat_session_id`);

--
-- Indexes for table `fault`
--
ALTER TABLE `fault`
  ADD PRIMARY KEY (`fault_id`);

--
-- Indexes for table `intent`
--
ALTER TABLE `intent`
  ADD PRIMARY KEY (`intent_id`),
  ADD KEY `fk_intent_session` (`chat_session_id`);

--
-- Indexes for table `intent_entity`
--
ALTER TABLE `intent_entity`
  ADD PRIMARY KEY (`entity_id`),
  ADD KEY `fk_entity_intent` (`intent_id`);

--
-- Indexes for table `invoice`
--
ALTER TABLE `invoice`
  ADD PRIMARY KEY (`invoice_id`),
  ADD KEY `fk_invoice_client` (`client_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `fk_order_client` (`client_id`);

--
-- Indexes for table `prompt_version`
--
ALTER TABLE `prompt_version`
  ADD PRIMARY KEY (`prompt_id`),
  ADD KEY `fk_prompt_model` (`model_id`);

--
-- Indexes for table `service_fault`
--
ALTER TABLE `service_fault`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_sf_service` (`service_request_id`),
  ADD KEY `fk_sf_fault` (`fault_id`);

--
-- Indexes for table `service_request`
--
ALTER TABLE `service_request`
  ADD PRIMARY KEY (`service_request_id`),
  ADD KEY `fk_service_equipment` (`equipment_serial_number`);

--
-- Indexes for table `shipment`
--
ALTER TABLE `shipment`
  ADD PRIMARY KEY (`shipment_id`),
  ADD KEY `fk_shipment_order` (`order_id`);

--
-- Indexes for table `sla`
--
ALTER TABLE `sla`
  ADD PRIMARY KEY (`sla_id`);

--
-- Indexes for table `ticket`
--
ALTER TABLE `ticket`
  ADD PRIMARY KEY (`ticket_id`),
  ADD KEY `fk_ticket_service` (`service_request_id`);

--
-- Indexes for table `user_account`
--
ALTER TABLE `user_account`
  ADD PRIMARY KEY (`user_id`),
  ADD KEY `fk_user_client` (`client_id`);

--
-- Indexes for table `user_feedback`
--
ALTER TABLE `user_feedback`
  ADD PRIMARY KEY (`feedback_id`),
  ADD KEY `fk_feedback_session` (`chat_session_id`);

--
-- Indexes for table `warranty`
--
ALTER TABLE `warranty`
  ADD PRIMARY KEY (`warranty_id`),
  ADD KEY `fk_warranty_equipment` (`equipment_serial_number`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `ai_metric`
--
ALTER TABLE `ai_metric`
  ADD CONSTRAINT `fk_metric_session` FOREIGN KEY (`chat_session_id`) REFERENCES `chat_session` (`chat_session_id`);

--
-- Constraints for table `ai_routing`
--
ALTER TABLE `ai_routing`
  ADD CONSTRAINT `fk_routing_intent` FOREIGN KEY (`intent_id`) REFERENCES `intent` (`intent_id`);

--
-- Constraints for table `amc`
--
ALTER TABLE `amc`
  ADD CONSTRAINT `fk_amc_equipment` FOREIGN KEY (`equipment_serial_number`) REFERENCES `equipment` (`equipment_serial_number`);

--
-- Constraints for table `auth_session`
--
ALTER TABLE `auth_session`
  ADD CONSTRAINT `fk_auth_user` FOREIGN KEY (`user_id`) REFERENCES `user_account` (`user_id`);

--
-- Constraints for table `chat_message`
--
ALTER TABLE `chat_message`
  ADD CONSTRAINT `fk_message_session` FOREIGN KEY (`chat_session_id`) REFERENCES `chat_session` (`chat_session_id`);

--
-- Constraints for table `chat_session`
--
ALTER TABLE `chat_session`
  ADD CONSTRAINT `fk_chat_user` FOREIGN KEY (`user_id`) REFERENCES `user_account` (`user_id`);

--
-- Constraints for table `credit_refund`
--
ALTER TABLE `credit_refund`
  ADD CONSTRAINT `fk_credit_invoice` FOREIGN KEY (`invoice_id`) REFERENCES `invoice` (`invoice_id`);

--
-- Constraints for table `document_access_log`
--
ALTER TABLE `document_access_log`
  ADD CONSTRAINT `fk_dal_document` FOREIGN KEY (`document_id`) REFERENCES `document` (`document_id`),
  ADD CONSTRAINT `fk_dal_user` FOREIGN KEY (`user_id`) REFERENCES `user_account` (`user_id`);

--
-- Constraints for table `document_chunk`
--
ALTER TABLE `document_chunk`
  ADD CONSTRAINT `fk_chunk_document` FOREIGN KEY (`document_id`) REFERENCES `document` (`document_id`);

--
-- Constraints for table `escalation`
--
ALTER TABLE `escalation`
  ADD CONSTRAINT `fk_escalation_ticket` FOREIGN KEY (`ticket_id`) REFERENCES `ticket` (`ticket_id`);

--
-- Constraints for table `fallback_event`
--
ALTER TABLE `fallback_event`
  ADD CONSTRAINT `fk_fallback_session` FOREIGN KEY (`chat_session_id`) REFERENCES `chat_session` (`chat_session_id`);

--
-- Constraints for table `intent`
--
ALTER TABLE `intent`
  ADD CONSTRAINT `fk_intent_session` FOREIGN KEY (`chat_session_id`) REFERENCES `chat_session` (`chat_session_id`);

--
-- Constraints for table `intent_entity`
--
ALTER TABLE `intent_entity`
  ADD CONSTRAINT `fk_entity_intent` FOREIGN KEY (`intent_id`) REFERENCES `intent` (`intent_id`);

--
-- Constraints for table `invoice`
--
ALTER TABLE `invoice`
  ADD CONSTRAINT `fk_invoice_client` FOREIGN KEY (`client_id`) REFERENCES `client` (`client_id`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_order_client` FOREIGN KEY (`client_id`) REFERENCES `client` (`client_id`);

--
-- Constraints for table `prompt_version`
--
ALTER TABLE `prompt_version`
  ADD CONSTRAINT `fk_prompt_model` FOREIGN KEY (`model_id`) REFERENCES `ai_model` (`model_id`);

--
-- Constraints for table `service_fault`
--
ALTER TABLE `service_fault`
  ADD CONSTRAINT `fk_sf_fault` FOREIGN KEY (`fault_id`) REFERENCES `fault` (`fault_id`),
  ADD CONSTRAINT `fk_sf_service` FOREIGN KEY (`service_request_id`) REFERENCES `service_request` (`service_request_id`);

--
-- Constraints for table `service_request`
--
ALTER TABLE `service_request`
  ADD CONSTRAINT `fk_service_equipment` FOREIGN KEY (`equipment_serial_number`) REFERENCES `equipment` (`equipment_serial_number`);

--
-- Constraints for table `shipment`
--
ALTER TABLE `shipment`
  ADD CONSTRAINT `fk_shipment_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`);

--
-- Constraints for table `ticket`
--
ALTER TABLE `ticket`
  ADD CONSTRAINT `fk_ticket_service` FOREIGN KEY (`service_request_id`) REFERENCES `service_request` (`service_request_id`);

--
-- Constraints for table `user_account`
--
ALTER TABLE `user_account`
  ADD CONSTRAINT `fk_user_client` FOREIGN KEY (`client_id`) REFERENCES `client` (`client_id`);

--
-- Constraints for table `user_feedback`
--
ALTER TABLE `user_feedback`
  ADD CONSTRAINT `fk_feedback_session` FOREIGN KEY (`chat_session_id`) REFERENCES `chat_session` (`chat_session_id`);

--
-- Constraints for table `warranty`
--
ALTER TABLE `warranty`
  ADD CONSTRAINT `fk_warranty_equipment` FOREIGN KEY (`equipment_serial_number`) REFERENCES `equipment` (`equipment_serial_number`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
