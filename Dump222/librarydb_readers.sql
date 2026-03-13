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
-- Table structure for table `readers`
--

DROP TABLE IF EXISTS `readers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `readers` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `FirstName` varchar(50) NOT NULL,
  `LastName` varchar(50) NOT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `Phone` varchar(20) DEFAULT NULL,
  `RegistrationDate` date DEFAULT (curdate()),
  `IsDeleted` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `readers`
--

LOCK TABLES `readers` WRITE;
/*!40000 ALTER TABLE `readers` DISABLE KEYS */;
INSERT INTO `readers` VALUES (1,'Иван','Петров','ivan.petrov@email.com','+7 (901) 123-45-67','2023-01-15',0),(2,'Мария','Иванова','maria.ivanova@email.com','+7 (902) 234-56-78','2023-01-20',0),(3,'Петр','Сидоров','petr.sidorov@email.com','+7 (903) 345-67-89','2023-02-10',0),(4,'Анна','Смирнова','anna.smirnova@email.com','+7 (904) 456-78-90','2023-02-15',0),(5,'Алексей','Кузнецов','aleksey.k@email.com','+7 (905) 567-89-01','2023-03-01',0),(6,'Елена','Попова','elena.popova@email.com','+7 (906) 678-90-12','2023-03-12',0),(7,'Дмитрий','Васильев','dmitry.v@email.com','+7 (907) 789-01-23','2023-03-20',0),(8,'Ольга','Михайлова','olga.m@email.com','+7 (908) 890-12-34','2023-04-05',0),(9,'Николай','Федоров','nikolay.f@email.com','+7 (909) 901-23-45','2023-04-18',0),(10,'Татьяна','Морозова','tatiana.m@email.com','+7 (910) 012-34-56','2023-05-01',0),(11,'Андрей','Волков','andrey.v@email.com','+7 (911) 123-45-67','2023-05-14',0),(12,'Светлана','Алексеева','svetlana.a@email.com','+7 (912) 234-56-78','2023-05-25',0),(13,'Михаил','Лебедев','mikhail.l@email.com','+7 (913) 345-67-89','2023-06-03',0),(14,'Наталья','Семенова','natalia.s@email.com','+7 (914) 456-78-90','2023-06-17',0),(15,'Сергей','Егоров','sergey.e@email.com','+7 (915) 567-89-01','2023-07-01',0);
/*!40000 ALTER TABLE `readers` ENABLE KEYS */;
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
