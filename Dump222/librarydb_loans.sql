-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: librarydb
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `loans`
--

DROP TABLE IF EXISTS `loans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `loans` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `BookID` int DEFAULT NULL,
  `ReaderID` int DEFAULT NULL,
  `LoanDate` date DEFAULT NULL,
  `DueDate` date DEFAULT NULL,
  `ReturnDate` date DEFAULT NULL,
  `Status` enum('active','returned','overdue') DEFAULT 'active',
  PRIMARY KEY (`ID`),
  KEY `BookID` (`BookID`),
  KEY `ReaderID` (`ReaderID`),
  CONSTRAINT `loans_ibfk_1` FOREIGN KEY (`BookID`) REFERENCES `books` (`ID`),
  CONSTRAINT `loans_ibfk_2` FOREIGN KEY (`ReaderID`) REFERENCES `readers` (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loans`
--

LOCK TABLES `loans` WRITE;
/*!40000 ALTER TABLE `loans` DISABLE KEYS */;
INSERT INTO `loans` VALUES (1,1,1,'2024-02-01','2024-02-15','2026-03-06','returned'),(2,2,2,'2024-02-03','2024-02-17','2026-03-06','returned'),(3,3,3,'2024-02-05','2024-02-19',NULL,'active'),(4,4,4,'2024-02-07','2024-02-21',NULL,'active'),(5,5,5,'2024-02-10','2024-02-24',NULL,'active'),(6,6,6,'2024-01-01','2024-01-15','2026-03-06','returned'),(7,7,7,'2024-01-05','2024-01-19','2026-03-06','returned'),(8,8,8,'2024-01-10','2024-01-24','2026-03-06','returned'),(9,9,9,'2024-01-15','2024-01-29','2024-01-28','returned'),(10,10,10,'2024-01-20','2024-02-03','2024-02-02','returned'),(11,11,11,'2024-01-22','2024-02-05','2024-02-04','returned'),(12,12,12,'2024-01-25','2024-02-08','2024-02-07','returned'),(13,13,13,'2024-01-27','2024-02-10','2024-02-09','returned'),(14,14,14,'2024-01-30','2024-02-13','2024-02-12','returned'),(15,15,15,'2024-02-01','2024-02-15','2024-02-14','returned'),(16,8,3,'2026-03-06','2026-03-20','2026-03-06','returned'),(17,21,15,'2026-03-06','2026-03-20',NULL,'active');
/*!40000 ALTER TABLE `loans` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-06  3:07:34
