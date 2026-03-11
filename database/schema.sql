-- MySQL dump 10.13  Distrib 8.0.38, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: lib_management
-- ------------------------------------------------------
-- Server version	8.0.39

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `book_counts`
--

DROP TABLE IF EXISTS `book_counts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `book_counts` (
  `isbn` varchar(20) NOT NULL,
  `book_title` varchar(75) DEFAULT NULL,
  `no_issued` bigint NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `books`
--

DROP TABLE IF EXISTS `books`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `books` (
  `isbn` varchar(20) NOT NULL,
  `book_title` varchar(75) DEFAULT NULL,
  `category` varchar(20) DEFAULT NULL,
  `rental_price` float DEFAULT NULL,
  `status` varchar(15) DEFAULT NULL,
  `author` varchar(35) DEFAULT NULL,
  `publisher` varchar(55) DEFAULT NULL,
  PRIMARY KEY (`isbn`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `books_over_seven`
--

DROP TABLE IF EXISTS `books_over_seven`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `books_over_seven` (
  `isbn` varchar(20) NOT NULL,
  `book_title` varchar(75) DEFAULT NULL,
  `category` varchar(20) DEFAULT NULL,
  `rental_price` float DEFAULT NULL,
  `status` varchar(15) DEFAULT NULL,
  `author` varchar(35) DEFAULT NULL,
  `publisher` varchar(55) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `branch`
--

DROP TABLE IF EXISTS `branch`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `branch` (
  `branch_id` varchar(10) NOT NULL,
  `manager_id` varchar(10) DEFAULT NULL,
  `branch_address` varchar(55) DEFAULT NULL,
  `contact_no` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`branch_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `employees`
--

DROP TABLE IF EXISTS `employees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employees` (
  `emp_id` varchar(10) NOT NULL,
  `emp_name` varchar(25) DEFAULT NULL,
  `position` varchar(15) DEFAULT NULL,
  `salary` int DEFAULT NULL,
  `branch_id` varchar(25) DEFAULT NULL,
  PRIMARY KEY (`emp_id`),
  KEY `fk_branch` (`branch_id`),
  CONSTRAINT `fk_branch` FOREIGN KEY (`branch_id`) REFERENCES `branch` (`branch_id`),
  CONSTRAINT `fk_branch_id` FOREIGN KEY (`branch_id`) REFERENCES `branch` (`branch_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `issued_status`
--

DROP TABLE IF EXISTS `issued_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `issued_status` (
  `issued_id` varchar(10) NOT NULL,
  `issued_member_id` varchar(10) DEFAULT NULL,
  `issued_book_name` varchar(75) DEFAULT NULL,
  `issued_date` date DEFAULT NULL,
  `issued_book_isbn` varchar(25) DEFAULT NULL,
  `issued_emp_id` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`issued_id`),
  KEY `fk_emp_id` (`issued_emp_id`),
  KEY `fk_members_id` (`issued_member_id`),
  KEY `fk_books_isbn` (`issued_book_isbn`),
  CONSTRAINT `fk_book_isbn` FOREIGN KEY (`issued_book_isbn`) REFERENCES `books` (`isbn`),
  CONSTRAINT `fk_books_isbn` FOREIGN KEY (`issued_book_isbn`) REFERENCES `books` (`isbn`),
  CONSTRAINT `fk_emp_id` FOREIGN KEY (`issued_emp_id`) REFERENCES `employees` (`emp_id`),
  CONSTRAINT `fk_isbn` FOREIGN KEY (`issued_book_isbn`) REFERENCES `books` (`isbn`),
  CONSTRAINT `fk_member_id` FOREIGN KEY (`issued_member_id`) REFERENCES `members` (`member_id`),
  CONSTRAINT `fk_members` FOREIGN KEY (`issued_member_id`) REFERENCES `members` (`member_id`),
  CONSTRAINT `fk_members_id` FOREIGN KEY (`issued_member_id`) REFERENCES `members` (`member_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `members`
--

DROP TABLE IF EXISTS `members`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `members` (
  `member_id` varchar(15) NOT NULL,
  `member_name` varchar(20) DEFAULT NULL,
  `member_address` varchar(20) DEFAULT NULL,
  `reg_date` date DEFAULT NULL,
  PRIMARY KEY (`member_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `return_status`
--

DROP TABLE IF EXISTS `return_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `return_status` (
  `return_id` varchar(20) NOT NULL,
  `issued_id` varchar(20) DEFAULT NULL,
  `return_book_name` varchar(75) DEFAULT NULL,
  `return_date` date DEFAULT NULL,
  `return_book_isbn` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`return_id`),
  KEY `fk_issued_id` (`issued_id`),
  CONSTRAINT `fk_issued_id` FOREIGN KEY (`issued_id`) REFERENCES `issued_status` (`issued_id`),
  CONSTRAINT `fk_issues` FOREIGN KEY (`issued_id`) REFERENCES `issued_status` (`issued_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-26 16:36:37
