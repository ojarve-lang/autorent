-- MySQL dump 10.13  Distrib 8.0.45, for Linux (x86_64)
--
-- Host: localhost    Database: autorent
-- ------------------------------------------------------
-- Server version	8.0.45-0ubuntu0.24.04.1

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `cars`
--

DROP TABLE IF EXISTS `cars`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cars` (
  `id` int NOT NULL AUTO_INCREMENT,
  `brand` varchar(50) NOT NULL,
  `model` varchar(50) NOT NULL,
  `year` int NOT NULL,
  `registration_number` varchar(20) NOT NULL,
  `price_per_day` decimal(10,2) NOT NULL,
  `fuel_type` varchar(20) NOT NULL,
  `transmission` varchar(20) NOT NULL,
  `seats` int NOT NULL,
  `description` text,
  `image` varchar(255) NOT NULL,
  `status` enum('vaba','renditud','hoolduses') DEFAULT 'vaba',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cars`
--

LOCK TABLES `cars` WRITE;
/*!40000 ALTER TABLE `cars` DISABLE KEYS */;
INSERT INTO `cars` VALUES (1,'Toyota','Corolla',2022,'123ABC',45.00,'Bensiin','Automaat',5,'Ökonoomne ja mugav igapäevasõitudeks.','https://loremflickr.com/800/500/toyota','vaba','2026-03-26 17:09:58'),(2,'BMW','320d',2021,'456DEF',65.00,'Diisel','Automaat',5,'Mugav ja sportlik auto pikemateks sõitudeks.','https://loremflickr.com/800/500/bmw','vaba','2026-03-26 17:09:58'),(3,'Volkswagen','Transporter',2020,'789GHI',80.00,'Diisel','Manuaal',9,'Suurem buss perele või tööks.','https://loremflickr.com/800/500/volkswagen','hoolduses','2026-03-26 17:09:58'),(4,'Audi','A4',2020,'123ABC',55.00,'Bensiin','Automaat',5,'Heas korras mugav auto','https://loremflickr.com/400/250/audi','vaba','2026-03-26 17:50:21'),(5,'BMW','320d',2021,'234BCD',65.00,'Diisel','Automaat',5,'Sportlik ja ökonoomne','https://loremflickr.com/400/250/bmw','vaba','2026-03-26 17:50:21'),(6,'Toyota','Corolla',2022,'345CDE',45.00,'Bensiin','Automaat',5,'Väga töökindel','https://loremflickr.com/400/250/toyota','vaba','2026-03-26 17:50:21'),(7,'Volkswagen','Golf',2019,'456DEF',50.00,'Diisel','Manuaal',5,'Hea igapäeva auto','https://loremflickr.com/400/250/volkswagen','vaba','2026-03-26 17:50:21'),(8,'Mercedes','C200',2021,'567EFG',70.00,'Bensiin','Automaat',5,'Luksuslik ja mugav','https://loremflickr.com/400/250/mercedes','vaba','2026-03-26 17:50:21'),(9,'Skoda','Octavia',2020,'678FGH',48.00,'Diisel','Manuaal',5,'Suur ja praktiline','https://loremflickr.com/400/250/skoda','vaba','2026-03-26 17:50:21'),(10,'Ford','Focus',2018,'789GHI',40.00,'Bensiin','Manuaal',5,'Soodne ja lihtne','https://loremflickr.com/400/250/ford','vaba','2026-03-26 17:50:21'),(11,'Kia','Ceed',2021,'890HIJ',47.00,'Bensiin','Automaat',5,'Uus ja ökonoomne','https://loremflickr.com/400/250/kia','vaba','2026-03-26 17:50:21'),(12,'Hyundai','i30',2022,'901IJK',49.00,'Bensiin','Automaat',5,'Kaasaegne ja mugav','https://loremflickr.com/400/250/hyundai','vaba','2026-03-26 17:50:21'),(13,'Peugeot','308',2019,'112JKL',44.00,'Diisel','Manuaal',5,'Stiilne ja praktiline','https://loremflickr.com/400/250/peugeot','vaba','2026-03-26 17:50:21'),(14,'Renault','Megane',2020,'223KLM',46.00,'Bensiin','Automaat',5,'Hea pereauto','https://loremflickr.com/400/250/renault','vaba','2026-03-26 17:50:21'),(15,'Mazda','3',2021,'334LMN',52.00,'Bensiin','Automaat',5,'Sportlik ja ilus','https://loremflickr.com/400/250/mazda','vaba','2026-03-26 17:50:21'),(16,'Nissan','Qashqai',2022,'445MNO',60.00,'Bensiin','Automaat',5,'SUV mugavus','https://loremflickr.com/400/250/nissan','vaba','2026-03-26 17:50:21'),(17,'Volvo','V60',2021,'556NOP',75.00,'Diisel','Automaat',5,'Turvaline ja luksuslik','https://loremflickr.com/400/250/volvo','vaba','2026-03-26 17:50:21'),(18,'Tesla','Model 3',2022,'667OPQ',90.00,'Elekter','Automaat',5,'Elektriauto','https://loremflickr.com/400/250/tesla','vaba','2026-03-26 17:50:21'),(19,'Dacia','Duster',2020,'778PQR',42.00,'Diisel','Manuaal',5,'Maastikuks sobiv','https://loremflickr.com/400/250/dacia','vaba','2026-03-26 17:50:21'),(20,'Opel','Astra',2019,'889QRS',43.00,'Bensiin','Manuaal',5,'Töökindel','https://loremflickr.com/400/250/opel','vaba','2026-03-26 17:50:21'),(21,'Seat','Leon',2021,'990RST',50.00,'Bensiin','Automaat',5,'Nooruslik','https://loremflickr.com/400/250/seat','vaba','2026-03-26 17:50:21'),(22,'Honda','Civic',2022,'101STU',55.00,'Bensiin','Automaat',5,'Sportlik disain','https://loremflickr.com/400/250/honda','vaba','2026-03-26 17:50:21'),(23,'Subaru','Outback',2020,'202TUV',65.00,'Bensiin','Automaat',5,'Nelivedu','https://loremflickr.com/400/250/subaru','vaba','2026-03-26 17:50:21'),(24,'Jeep','Compass',2021,'303UVW',68.00,'Bensiin','Automaat',5,'SUV','https://loremflickr.com/400/250/jeep','vaba','2026-03-26 17:50:21'),(25,'Lexus','IS300',2022,'404VWX',80.00,'Bensiin','Automaat',5,'Premium','https://loremflickr.com/400/250/lexus','vaba','2026-03-26 17:50:21'),(26,'Mini','Cooper',2021,'505WXY',58.00,'Bensiin','Automaat',4,'Väike ja stiilne','https://loremflickr.com/400/250/mini','vaba','2026-03-26 17:50:21'),(27,'Fiat','500',2020,'606XYZ',39.00,'Bensiin','Manuaal',4,'Linnasõiduks','https://loremflickr.com/400/250/fiat','vaba','2026-03-26 17:50:21'),(28,'Chevrolet','Cruze',2019,'707AAA',41.00,'Bensiin','Automaat',5,'Hea hind','https://loremflickr.com/400/250/chevrolet','vaba','2026-03-26 17:50:21');
/*!40000 ALTER TABLE `cars` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservations`
--

DROP TABLE IF EXISTS `reservations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `car_id` int NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `status` enum('active','cancelled') DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `car_id` (`car_id`),
  CONSTRAINT `reservations_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `reservations_ibfk_2` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservations`
--

LOCK TABLES `reservations` WRITE;
/*!40000 ALTER TABLE `reservations` DISABLE KEYS */;
INSERT INTO `reservations` VALUES (1,2,1,'2026-03-28','2026-03-30',135.00,'active','2026-03-26 17:09:58'),(2,3,3,'2026-03-26','2026-03-27',160.00,'active','2026-03-26 17:16:33'),(3,2,1,'2026-03-28','2026-03-30',110.00,'active','2026-03-26 19:54:34'),(4,3,2,'2026-04-02','2026-04-05',195.00,'active','2026-03-26 19:54:34'),(5,2,3,'2026-04-10','2026-04-12',90.00,'cancelled','2026-03-26 19:54:34');
/*!40000 ALTER TABLE `reservations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `role` enum('admin','user') DEFAULT 'user',
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','Admin','Kasutaja','admin@autorent.ee','55550000','$2y$12$VjbFI.9Z70VtFephVv0voeHy7u2GRMfaqqBwf/yRDsNtxGDfrgIX.','2026-03-26 17:09:58'),(2,'user','Mari','Tamm','mari@example.com','55512345','$2y$12$VjbFI.9Z70VtFephVv0voeHy7u2GRMfaqqBwf/yRDsNtxGDfrgIX.','2026-03-26 17:09:58'),(3,'user','anna','lena','lincoln@email.ee','+372 5872 7444','$2y$10$WYWJFkUP3GvR9ANt/sgtTulMlaaN0qytYg8HvIfJjQP8gHlA1csnS','2026-03-26 17:16:33');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-26 19:57:51
