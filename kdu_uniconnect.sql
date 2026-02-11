-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.30 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.0.0.6468
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for kdu_uniconnect
CREATE DATABASE IF NOT EXISTS `kdu_uniconnect` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `kdu_uniconnect`;

-- Dumping structure for table kdu_uniconnect.admin
CREATE TABLE IF NOT EXISTS `admin` (
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `fname` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `lname` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `unic_code` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `mobile` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `status_id` int DEFAULT NULL,
  `update_id` int DEFAULT NULL,
  PRIMARY KEY (`email`) USING BTREE,
  KEY `FK_admin_status` (`status_id`) USING BTREE,
  KEY `FK_admin_update` (`update_id`) USING BTREE,
  CONSTRAINT `admin_ibfk_1` FOREIGN KEY (`status_id`) REFERENCES `status` (`id`),
  CONSTRAINT `admin_ibfk_2` FOREIGN KEY (`update_id`) REFERENCES `update` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;

-- Dumping data for table kdu_uniconnect.admin: ~1 rows (approximately)
INSERT INTO `admin` (`email`, `fname`, `lname`, `unic_code`, `mobile`, `status_id`, `update_id`) VALUES
	('slgmenaka@gmail.com', 'Menaka', 'Siriwardhana', '0', '0701834144', 1, 2);

-- Dumping structure for table kdu_uniconnect.admin_img
CREATE TABLE IF NOT EXISTS `admin_img` (
  `admin_email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `code` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  KEY `FK__admin` (`admin_email`) USING BTREE,
  CONSTRAINT `admin_img_ibfk_1` FOREIGN KEY (`admin_email`) REFERENCES `admin` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;

-- Dumping data for table kdu_uniconnect.admin_img: ~1 rows (approximately)
INSERT INTO `admin_img` (`admin_email`, `code`) VALUES
	('slgmenaka@gmail.com', 'images/adminImageslgmenaka@gmail.com_691cb3ba4b2ce.png');

-- Dumping structure for table kdu_uniconnect.announcement
CREATE TABLE IF NOT EXISTS `announcement` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subtitle` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `txt` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `publish_date` datetime DEFAULT NULL,
  `announcement_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table kdu_uniconnect.announcement: ~2 rows (approximately)
INSERT INTO `announcement` (`id`, `title`, `subtitle`, `txt`, `publish_date`, `announcement_id`) VALUES
	(2, 'Title', 'CS-AND NEtwork', 'aafafaf', '2025-11-19 17:43:25', '691db452e1185'),
	(6, 'Title', 'CS-AND NET', 'aaa', '2025-11-20 15:56:51', 'sadfsagghs');

-- Dumping structure for table kdu_uniconnect.assignments
CREATE TABLE IF NOT EXISTS `assignments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `assignment_code` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `path` varchar(300) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table kdu_uniconnect.assignments: ~3 rows (approximately)
INSERT INTO `assignments` (`id`, `assignment_code`, `name`, `subject`, `start_date`, `end_date`, `created_at`, `path`) VALUES
	(1, 'ICT-001', 'Introduction to Networking - Task 1', 'Computer Networks', '2025-09-01', '2025-12-01', '2025-11-16 16:11:47', NULL),
	(2, 'ICT-002', 'Research Paper: AI in healthcare', 'AI', '2025-09-05', '2025-12-15', '2025-11-16 16:11:47', NULL),
	(3, 'ICT-003', 'Database Design Exercise', 'Databases', '2025-09-10', '2025-09-30', '2025-11-16 16:11:47', NULL);

-- Dumping structure for table kdu_uniconnect.department
CREATE TABLE IF NOT EXISTS `department` (
  `id` int NOT NULL AUTO_INCREMENT,
  `depart_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table kdu_uniconnect.department: ~3 rows (approximately)
INSERT INTO `department` (`id`, `depart_name`) VALUES
	(1, 'IT'),
	(2, 'Management'),
	(3, 'Agreeculture');

-- Dumping structure for table kdu_uniconnect.gender
CREATE TABLE IF NOT EXISTS `gender` (
  `id` int NOT NULL AUTO_INCREMENT,
  `gender` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;

-- Dumping data for table kdu_uniconnect.gender: ~2 rows (approximately)
INSERT INTO `gender` (`id`, `gender`) VALUES
	(1, 'Male'),
	(2, 'Female');

-- Dumping structure for table kdu_uniconnect.grade
CREATE TABLE IF NOT EXISTS `grade` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;

-- Dumping data for table kdu_uniconnect.grade: ~8 rows (approximately)
INSERT INTO `grade` (`id`, `name`) VALUES
	(1, 'Grade-6'),
	(2, 'Grade-7'),
	(3, 'Grade-8'),
	(4, 'Grade-9'),
	(5, 'Grade-10'),
	(6, 'Grade-11'),
	(7, 'Grade-12'),
	(8, 'Grade-13');

-- Dumping structure for table kdu_uniconnect.lecture
CREATE TABLE IF NOT EXISTS `lecture` (
  `nic` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `fname` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `lname` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `gender_id` int DEFAULT NULL,
  `password` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `moblie` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `status_id` int DEFAULT NULL,
  `marital_status_id` int DEFAULT NULL,
  `registerd_date` datetime DEFAULT NULL,
  `dob` date DEFAULT NULL,
  PRIMARY KEY (`nic`),
  KEY `FK_teacher_gender` (`gender_id`) USING BTREE,
  KEY `FK_teacher_status` (`status_id`) USING BTREE,
  KEY `FK_teacher_marital_status` (`marital_status_id`) USING BTREE,
  CONSTRAINT `lecture_ibfk_1` FOREIGN KEY (`gender_id`) REFERENCES `gender` (`id`),
  CONSTRAINT `lecture_ibfk_2` FOREIGN KEY (`marital_status_id`) REFERENCES `marital_status` (`id`),
  CONSTRAINT `lecture_ibfk_3` FOREIGN KEY (`status_id`) REFERENCES `status` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;

-- Dumping data for table kdu_uniconnect.lecture: ~2 rows (approximately)
INSERT INTO `lecture` (`nic`, `email`, `fname`, `lname`, `gender_id`, `password`, `moblie`, `status_id`, `marital_status_id`, `registerd_date`, `dob`) VALUES
	('200115003156', 'lahirugms@gmail.com', 'Lahiru', 'GMS', 1, '123456', '0712016912', 1, 1, '2025-11-19 11:53:52', '2001-05-29'),
	('200115003158', 'slgmenaka@gmail.com', 'menaka', 'siriwardhana', 1, '123', '0701834144', 1, 1, '2025-11-19 11:26:07', '2001-11-19');

-- Dumping structure for table kdu_uniconnect.marital_status
CREATE TABLE IF NOT EXISTS `marital_status` (
  `id` int NOT NULL AUTO_INCREMENT,
  `type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;

-- Dumping data for table kdu_uniconnect.marital_status: ~2 rows (approximately)
INSERT INTO `marital_status` (`id`, `type`) VALUES
	(1, 'single'),
	(2, 'married');

-- Dumping structure for table kdu_uniconnect.nationality
CREATE TABLE IF NOT EXISTS `nationality` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;

-- Dumping data for table kdu_uniconnect.nationality: ~5 rows (approximately)
INSERT INTO `nationality` (`id`, `name`) VALUES
	(1, 'sinhalese'),
	(2, 'tamil'),
	(3, 'muslim'),
	(4, 'burgher'),
	(5, 'malay');

-- Dumping structure for table kdu_uniconnect.status
CREATE TABLE IF NOT EXISTS `status` (
  `id` int NOT NULL AUTO_INCREMENT,
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;

-- Dumping data for table kdu_uniconnect.status: ~2 rows (approximately)
INSERT INTO `status` (`id`, `status`) VALUES
	(1, 'Active'),
	(2, 'Deactive');

-- Dumping structure for table kdu_uniconnect.student
CREATE TABLE IF NOT EXISTS `student` (
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `fname` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `lname` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `name_with_Initials` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `mname` varchar(45) DEFAULT NULL,
  `mobile` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `date_of_birth` date NOT NULL,
  `gender_id` int NOT NULL DEFAULT '0',
  `nic` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `marital_status_id` int NOT NULL DEFAULT '0',
  `nationality_id` int NOT NULL DEFAULT '0',
  `password` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `student_verificatin` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `verificatin_status` int DEFAULT NULL,
  `registerd_date` datetime DEFAULT NULL,
  `reset_pw_verification` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `student_status` int DEFAULT NULL,
  `grade_id` int DEFAULT NULL,
  PRIMARY KEY (`email`) USING BTREE,
  KEY `FK_student_gender` (`gender_id`) USING BTREE,
  KEY `FK_student_marital_status` (`marital_status_id`) USING BTREE,
  KEY `FK_student_nationality` (`nationality_id`) USING BTREE,
  KEY `FK_student_verification_status` (`verificatin_status`) USING BTREE,
  KEY `FK_student_status` (`student_status`) USING BTREE,
  KEY `FK_student_grade` (`grade_id`) USING BTREE,
  CONSTRAINT `student_ibfk_1` FOREIGN KEY (`gender_id`) REFERENCES `gender` (`id`),
  CONSTRAINT `student_ibfk_2` FOREIGN KEY (`grade_id`) REFERENCES `grade` (`id`),
  CONSTRAINT `student_ibfk_3` FOREIGN KEY (`marital_status_id`) REFERENCES `marital_status` (`id`),
  CONSTRAINT `student_ibfk_4` FOREIGN KEY (`nationality_id`) REFERENCES `nationality` (`id`),
  CONSTRAINT `student_ibfk_5` FOREIGN KEY (`student_status`) REFERENCES `status` (`id`),
  CONSTRAINT `student_ibfk_6` FOREIGN KEY (`verificatin_status`) REFERENCES `verification_status` (`vid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;

-- Dumping data for table kdu_uniconnect.student: ~2 rows (approximately)
INSERT INTO `student` (`email`, `fname`, `lname`, `name_with_Initials`, `mname`, `mobile`, `date_of_birth`, `gender_id`, `nic`, `marital_status_id`, `nationality_id`, `password`, `student_verificatin`, `verificatin_status`, `registerd_date`, `reset_pw_verification`, `student_status`, `grade_id`) VALUES
	('lahirugms@gmail.com', 'Lahiru', 'Menaka', 'S L G Menaka', 'Gihan', '0767834258', '2001-05-29', 1, '200115003126', 1, 1, '123456', NULL, 2, '2025-11-19 15:19:04', NULL, 2, NULL),
	('slgmenaka@gmail.com', 'Menaka', 'Siriwardhana', 'S Lahiru', 'SGH', '0701834144', '2001-03-29', 1, '200115003158', 1, 1, '123456', '64cf20687cc88', 1, '2023-08-22 09:53:35', NULL, 1, NULL);

-- Dumping structure for table kdu_uniconnect.submissions
CREATE TABLE IF NOT EXISTS `submissions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `assignment_id` int NOT NULL,
  `student_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `file_path` varchar(512) COLLATE utf8mb4_unicode_ci NOT NULL,
  `uploaded_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `assignment_id` (`assignment_id`),
  CONSTRAINT `submissions_ibfk_1` FOREIGN KEY (`assignment_id`) REFERENCES `assignments` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table kdu_uniconnect.submissions: ~0 rows (approximately)

-- Dumping structure for table kdu_uniconnect.update
CREATE TABLE IF NOT EXISTS `update` (
  `id` int NOT NULL AUTO_INCREMENT,
  `statuss` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;

-- Dumping data for table kdu_uniconnect.update: ~2 rows (approximately)
INSERT INTO `update` (`id`, `statuss`) VALUES
	(1, 'Updated'),
	(2, 'Not-Updated');

-- Dumping structure for table kdu_uniconnect.verification_status
CREATE TABLE IF NOT EXISTS `verification_status` (
  `vid` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`vid`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;

-- Dumping data for table kdu_uniconnect.verification_status: ~2 rows (approximately)
INSERT INTO `verification_status` (`vid`, `name`) VALUES
	(1, 'Verified'),
	(2, 'Non-Verified');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
