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
-- Table structure for table `books`
--

DROP TABLE IF EXISTS `books`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `books` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Title` varchar(200) NOT NULL,
  `AuthorID` int DEFAULT NULL,
  `Genre` varchar(50) DEFAULT NULL,
  `YearPublished` int DEFAULT NULL,
  `ISBN` varchar(20) DEFAULT NULL,
  `TotalCopies` int DEFAULT '1',
  `AvailableCopies` int DEFAULT '1',
  `IsDeleted` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`ID`),
  KEY `AuthorID` (`AuthorID`),
  CONSTRAINT `books_ibfk_1` FOREIGN KEY (`AuthorID`) REFERENCES `authors` (`ID`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `books`
--

LOCK TABLES `books` WRITE;
/*!40000 ALTER TABLE `books` DISABLE KEYS */;
INSERT INTO `books` VALUES (1,'Евгений Онегин',1,'Роман в стихах',1833,'978-5-17-123456-1',5,5,0),(2,'Капитанская дочка',1,'Исторический роман',1836,'978-5-17-123456-2',3,3,0),(3,'Руслан и Людмила',1,'Поэма',1820,'978-5-17-123456-3',4,3,0),(4,'Пиковая дама',1,'Повесть',1834,'978-5-17-123456-4',3,2,0),(5,'Война и мир. Том 1',2,'Роман-эпопея',1867,'978-5-17-123456-6',4,3,0),(6,'Анна Каренина',2,'Роман',1877,'978-5-17-123456-8',5,5,1),(7,'Преступление и наказание',3,'Роман',1866,'978-5-17-123457-1',6,6,0),(8,'Идиот',3,'Роман',1869,'978-5-17-123457-2',4,3,0),(9,'Братья Карамазовы',3,'Роман',1880,'978-5-17-123457-3',4,4,0),(10,'Вишневый сад',4,'Пьеса',1904,'978-5-17-123457-6',5,5,0),(11,'Чайка',4,'Пьеса',1896,'978-5-17-123457-7',4,4,0),(12,'Рассказы',4,'Сборник',1890,'978-5-17-123458-0',7,7,0),(13,'Мертвые души',5,'Поэма',1842,'978-5-17-123458-1',4,4,0),(14,'Ревизор',5,'Комедия',1836,'978-5-17-123458-2',5,5,0),(15,'Мастер и Маргарита',7,'Роман',1967,'978-5-17-123458-6',8,8,0),(16,'Собачье сердце',7,'Повесть',1925,'978-5-17-123458-7',6,6,0),(17,'Чапаев и Пустота',15,'Роман',1996,'978-5-17-123459-0',5,5,0),(18,'Generation П',15,'Роман',1999,'978-5-17-123459-1',3,3,0),(19,'Азазель',16,'Детектив',1998,'978-5-17-123459-4',5,5,0),(20,'Турецкий гамбит',16,'Детектив',1999,'978-5-17-123459-5',4,4,0),(21,'Метро 2033',19,'Фантастика',2005,'978-5-17-123459-7',7,6,0),(22,'Зулейха открывает глаза',20,'Роман',2015,'978-5-17-123460-0',6,6,0),(23,'Отцы и дети',6,'Роман',1862,'978-5-17-123460-6',4,4,0);
/*!40000 ALTER TABLE `books` ENABLE KEYS */;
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
