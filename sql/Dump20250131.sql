-- MySQL dump 10.13  Distrib 8.0.28, for Win64 (x86_64)
--
-- Host: localhost    Database: bus_pass_portal
-- ------------------------------------------------------
-- Server version	8.0.28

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
-- Table structure for table `feed`
--

DROP TABLE IF EXISTS `feed`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `feed` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feed`
--

LOCK TABLES `feed` WRITE;
/*!40000 ALTER TABLE `feed` DISABLE KEYS */;
INSERT INTO `feed` VALUES (2,'Pushkar','This is  new feedback','2025-01-22 09:26:31'),(3,'Pushkar','New Feedback','2025-01-30 14:10:52');
/*!40000 ALTER TABLE `feed` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inquiries`
--

DROP TABLE IF EXISTS `inquiries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inquiries` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `route` varchar(255) DEFAULT NULL,
  `concernType` varchar(255) DEFAULT NULL,
  `message` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inquiries`
--

LOCK TABLES `inquiries` WRITE;
/*!40000 ALTER TABLE `inquiries` DISABLE KEYS */;
INSERT INTO `inquiries` VALUES (2,'Pushkar','Pushkar@gmail.com','Pune - Kolhapur','Bus Quality','Bus is not good'),(3,'Pushkar','pushdesh10293@gmail.com','Kolhapur - Pune','No Buses Available','There are no buses available for this route'),(4,'Pushkar','webthoughts@outlook.com','route1','query','ascsd'),(5,'Pushkar','pushdesh10293@gmail.com','route1','query','adasdasd'),(6,'Pushkar enquiry','pushdesh10293@gmail.com','route2','feedback','shygdhags');
/*!40000 ALTER TABLE `inquiries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `profile`
--

DROP TABLE IF EXISTS `profile`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `profile` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `address` text,
  `photo` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `profile`
--

LOCK TABLES `profile` WRITE;
/*!40000 ALTER TABLE `profile` DISABLE KEYS */;
INSERT INTO `profile` VALUES (1,1,'Pushkar','Kalamba','1737812556509inora-home.png'),(2,3,'Pushkar','kalamba','1738303205228Profile Photo (1)-Photoroom (1).png'),(3,5,'pushdesh10293@gmail.com',NULL,NULL);
/*!40000 ALTER TABLE `profile` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `senior_citizen_bus_pass`
--

DROP TABLE IF EXISTS `senior_citizen_bus_pass`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `senior_citizen_bus_pass` (
  `id` int NOT NULL AUTO_INCREMENT,
  `seniorCitizenId` varchar(50) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(200) DEFAULT NULL,
  `age` int NOT NULL,
  `phone` varchar(15) NOT NULL,
  `address` text NOT NULL,
  `passType` enum('daily','weekly','monthly') NOT NULL,
  `ageProof` varchar(255) NOT NULL,
  `aadharCard` varchar(255) NOT NULL,
  `photo` varchar(255) NOT NULL,
  `submissionDate` datetime DEFAULT CURRENT_TIMESTAMP,
  `payment` varchar(255) DEFAULT NULL,
  `status` tinyint DEFAULT NULL,
  `date_of_expiry` datetime DEFAULT NULL,
  `razorpay_order_id` varchar(200) DEFAULT NULL,
  `razorpay_payment_id` varchar(200) DEFAULT NULL,
  `is_payment_done` tinyint DEFAULT NULL,
  `razorpay_signature` varchar(200) DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `senior_citizen_bus_pass`
--

LOCK TABLES `senior_citizen_bus_pass` WRITE;
/*!40000 ALTER TABLE `senior_citizen_bus_pass` DISABLE KEYS */;
INSERT INTO `senior_citizen_bus_pass` VALUES (6,'ABC-1234','Pushkar Deshpande','pushdesh10293@gmail.com',65,'9890315134','Kolhapur','daily','1737887256559template1.jpg','1737887256658inora-home.png','1737887256544inora-home.png','2025-01-27 22:23:27',NULL,0,NULL,'order_PoXZd1p6IpDXwM',NULL,0,NULL,3),(9,'X1234','Pushkar',NULL,85,'7754411220','Kalmaba','daily','1737553349821inora-home.png','1737553348179template1.jpg','1737553346883about-us.jpg','2025-01-29 14:59:53',NULL,0,NULL,'order_PpD5L98HPLthw0','pay_PpD5QEBZhnc7Vc',1,'4b73ff2b5f81390ff720bbbfecfd29caa0fbebc4395485a6d51c5930c0d60bba',3),(10,'ABC-1234','Pushkar Deshpande','pushdesh10293@gmail.com',65,'9890315134','Kolhapur','daily','1737887256559template1.jpg','1737887256658inora-home.png','1737887256544inora-home.png','2025-01-29 15:01:57',NULL,0,NULL,'order_PpD7WNtxrQLmgE','pay_PpD7b4dv9cyVro',1,'1f90f665720b1837c771d8fc62d2c0641308c0a5f131af711c317538d6d716cc',3),(11,'1234526','Pushkar','pushdesh10293@gmail.com',65,'9890315134','kalambva','daily','1738233170896scr-2025-01-25-1212.webp','1738233170897scr-2025-01-25-1212.webp','1738233170898Profile Photo (1).jpg','2025-01-30 16:02:51',NULL,0,NULL,'order_PpcgxSb524o4vQ',NULL,0,NULL,3),(12,'1234526','dummy','pushdesh10293@gmail.com',65,'9890315134','kalmaba','daily','1738233237922Pass (4).png','1738233237923Pass (5).png','1738233237924Profile Photo.jpg','2025-01-30 16:03:58',NULL,0,NULL,'order_Ppci96f6algfhu',NULL,0,NULL,3),(13,'ABC-1234','Pushkar Deshpande','pushdesh10293@gmail.com',65,'9890315134','Kolhapur','daily','1737994988797template1.jpg','1737994988892inora-home.png','1737994988789inora-home.png','2025-01-30 16:08:37',NULL,1,'2025-01-31 16:12:16','order_Ppcn3tVDfW2CBW','pay_Ppcn9Krr5gZEnJ',1,'7f95235e8faf99fd51a51da3f25b32bcc71be8fa2498108492723f0fe2fb4b41',3),(14,'X1234','Pushkar',NULL,85,'7754411220','Kalmaba','daily','1737551624679.png','1737551624675.jpg','1737551624672.jpg','2025-01-30 19:37:09',NULL,0,NULL,'order_PpgLKQtGgGZaKC','pay_PpgLSGfZ8DH8A4',1,'9100f94b3049ea24841c107b921c14257dd5b911813c8790b3f3a524c3ca51cd',3),(15,'1234526','Pushkar','pushdesh10293@gmail.com',83,'9890315134','Kalamba','monthly','1738303393940payment_gateway_phonepay_razorpay__.png','1738303393941Pass (6).png','1738303393945Profile Photo (1).png','2025-01-31 11:33:14',NULL,0,NULL,'order_PpwdIGrtodjxCS',NULL,0,NULL,3),(16,'1234526','Pushkar','pushdesh10293@gmail.com',85,'9890315134','kalamba','weekly','1738303447507Pass (8).png','1738303447509Pass (7).png','1738303447512Profile Photo (1).png','2025-01-31 11:34:07',NULL,0,NULL,'order_PpweErLH5Qlapg',NULL,0,NULL,3),(17,'1234526','Pushkar','pushdesh10293@gmail.com',85,'9890315134','kalamba','weekly','1738303581471Pass (6).png','1738303581474Pass (6).png','1738303581477Pass (6).png','2025-01-31 11:36:21',NULL,0,NULL,'order_PpwgaxdGUHEC6l',NULL,0,NULL,3),(18,'1234526','Pushkar Deshpande','pushdesh10293@gmail.com',85,'9890315134','Kalamba','weekly','1738312303115Pass (6).png','1738312303127Pass (6).png','1738312303129Profile Photo (1).png','2025-01-31 14:01:44',NULL,1,'2025-02-07 14:04:00','order_PpzAA2IwmCvPqI','pay_PpzAEDYP9Ob5j4',1,'c701c8865c50f8009fc8f4e6fb65928e2ea5d73839e01f5727e891a59fc6c891',3);
/*!40000 ALTER TABLE `senior_citizen_bus_pass` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student`
--

DROP TABLE IF EXISTS `student`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(200) DEFAULT NULL,
  `phone` varchar(15) NOT NULL,
  `homeAddress` text NOT NULL,
  `dob` date NOT NULL,
  `gender` varchar(10) NOT NULL,
  `collegeName` varchar(255) NOT NULL,
  `fromAddress` varchar(255) NOT NULL,
  `toAddress` varchar(255) NOT NULL,
  `passType` enum('daily','weekly','monthly') NOT NULL,
  `photo` varchar(255) NOT NULL,
  `aadhar` varchar(255) NOT NULL,
  `bonafide` varchar(255) NOT NULL,
  `submissionDate` datetime DEFAULT CURRENT_TIMESTAMP,
  `payment` varchar(255) DEFAULT NULL,
  `status` tinyint DEFAULT NULL,
  `date_of_expiry` datetime DEFAULT NULL,
  `razorpay_order_id` varchar(200) DEFAULT NULL,
  `razorpay_payment_id` varchar(200) DEFAULT NULL,
  `is_payment_done` tinyint DEFAULT NULL,
  `razorpay_signature` varchar(200) DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student`
--

LOCK TABLES `student` WRITE;
/*!40000 ALTER TABLE `student` DISABLE KEYS */;
INSERT INTO `student` VALUES (2,'Pushkar','pushdesh10293@gmail.com','7754411220','Kalmaba','1993-10-02','male','KIT','Kalamba','Gokul Shirgaon','daily','1737552975527.jpg','1737552975530.jpg','1737552975543.jpg','2025-01-22 19:07:22','1737552975540.jpg',1,'2025-01-26 16:01:57',NULL,NULL,NULL,NULL,3),(3,'Pushkar Deshpande','pushdesh10293@gmail.com','9890315134','kalamba','1993-10-02','male','kit','cbs','kalamba','daily','1737875397299inora-home.png','1737875397579about-us.jpg','1737875398331template1.jpg','2025-01-26 12:40:01',NULL,1,'2025-01-26 16:01:57','order_Pnz6Cp1O8ndBeu',NULL,0,NULL,3),(4,'Pushkar Deshpande','pushdesh10293@gmail.com','9890315134','kalamba','1993-10-02','male','kit','cbs','kalamba','daily','1737887447199inora-home.png','1737887447208about-us.jpg','1737887447211template1.jpg','2025-01-26 16:00:52',NULL,1,'2025-01-27 16:01:50','order_Po2WMux0jocYBv',NULL,0,NULL,3),(6,'Pushkar Deshpande','pushdesh10293@gmail.com','9890315134','kalamba','1993-10-02','male','kit','cbs','kalamba','daily','1737994060341inora-home.png','1737994060445about-us.jpg','1737994060447template1.jpg','2025-01-27 21:37:41',NULL,1,'2025-01-28 21:37:41','order_PoWnHx4u4qF4D8','pay_PoWnHx4u4qF4D8',1,'pay_PoWnHx4u4qF4D8',3),(7,'Pushkar','pushdesh10293@gmail.com','7754411220','Kalmaba','1993-10-02','Male','KIT','Kalamba','Gokul Shirgaon','daily','1737550933961.jpg','1737550933962.jpg','1737550934060.png','2025-01-27 22:19:36',NULL,0,NULL,'order_PoXVUf5lUdn1hK',NULL,0,NULL,3),(8,'Pushkar','pushdesh10293@gmail.com','9890315134','Kalmaba','1993-01-29','male','KIT','Kolhapur','Sharad Institute of Technology','daily','1738067599753react_nodejs_payment_gateway_phonepe_razorpay.jpg','1738067599763payment_gateway_phonepay_razorpay.jpg','1738067599767payment_gateway_phonepay_razorpay__.png','2025-01-28 18:03:24',NULL,0,NULL,'order_PorfygOHmJAMdQ',NULL,0,NULL,3),(9,'Pushkar','pushdesh10293@gmail.com','9890315134','Kalmaba','1993-02-10','male','KIT','Sangali','Sanjay Ghodawat Institute','daily','1738067762487payment_gateway_phonepay_razorpay.jpg','1738067762583payment_gateway_phonepay_razorpay.jpg','1738067762592payment_gateway_phonepay_razorpay__.png','2025-01-28 18:06:05',NULL,0,NULL,'order_PoriqJ0mhvrioH',NULL,0,NULL,3),(10,'Pushkar','pushdesh10293@gmail.com','9890315134','kalamba','1993-02-10','male','KIT','Kolhapur','Sanjay Ghodawat Institute','daily','1738067946661react_nodejs_payment_gateway_phonepe_razorpay.jpg','1738067946681payment_gateway_phonepay_razorpay.jpg','1738067946691payment_gateway_phonepay_razorpay1.jpg','2025-01-28 18:09:10',NULL,0,NULL,'order_Porm5QHvXcBkkz','pay_PormIl4Lho4Aan',1,'881913ad5d764d33f4384a2e68fc66157cdb783b4c6991a0ecd4aa902bc3e4d2',3),(11,'Pushkar Deshpande','pushdesh10293@gmail.com','9890315134','kalamba','1993-10-02','male','kit','cbs','kalamba','daily','1737887468203inora-home.png','1737887468219about-us.jpg','1737887468222template1.jpg','2025-01-29 15:03:25',NULL,1,'2025-01-31 16:12:49','order_PpD8xZE1WbN1xk','pay_PpD98triU7BSrz',1,'3fa64e31f72ec4d73440ab826368a89740e106e0d7dae8c814a0e6843a8bac5d',3),(12,'Pushkar New Testing','pushdesh10293@gmail.com','9890315134','Klamaba','1993-02-10','male','KIT','Kolhapur','Sanjay Ghodawat Institute','daily','1738232951240scr-2025-01-25-1212.webp','1738232951242Pass (2).png','1738232951243payment_gateway_phonepay_razorpay.jpg','2025-01-30 15:59:11',NULL,1,'2025-01-31 16:07:04','order_Ppcd6OLAJVc4BH','pay_PpcdEMfyI8qvao',1,'7720e784cad7e094f8a8f3d2577ad80cf18da406f79afc87ba5af1fa92288d1d',3),(13,'Pushkar','pushdesh10293@gmail.com','9890315134','Kalamba','1993-02-10','male','KIT','Kolhapur','Sharad Institute of Technology','monthly','1738245826863Profile Photo (1).png','1738245827004Blue and White Gradient Modern Professional Service Provider Instagram Post.png','1738245827031nodejs_bakend_rest-api_react.png','2025-01-30 19:33:48',NULL,1,'2025-03-01 19:35:33','order_PpgHn8KvdN34sp','pay_PpgHzXmfildP3t',1,'84d6d04a84ae8a58146b5c622374225dbf8412c82817c766cad30bc6805d3dee',3),(14,'Pushkar','pushdesh10293@gmail.com','9890315134','kalamba','1993-02-10','male','KIT','Kolhapur','Sanjay Ghodawat Institute','weekly','1738303268450Profile Photo (1)-Photoroom (1).png','1738303268462Pass (7).png','1738303268464Pass.png','2025-01-31 11:31:08',NULL,1,'2025-02-07 14:09:28','order_Ppwb5M9lbETnFt','pay_PpwbAMvjJT7LP5',1,'a9bcb6910a40da163a5804cefb654422eb70085f0986c01c47a590cfe146c7ab',3);
/*!40000 ALTER TABLE `student` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('user','admin') NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Pushkar@gmail.com','$2b$10$Enpyl9Gk6tU0RwHjC/BAoO8dNp45seIabgWyIRBtBe7vheX8McipG','user'),(3,'pushdesh10293@gmail.com','$2b$10$5IQyLcEcwfY4F4sQ.7R0Yu53H9bfiPcIHQz9oCENHMmBDX3xOP5HO','user');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `workerinfo`
--

DROP TABLE IF EXISTS `workerinfo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `workerinfo` (
  `id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(255) NOT NULL,
  `email` varchar(200) DEFAULT NULL,
  `phone_number` varchar(15) NOT NULL,
  `dob` date NOT NULL,
  `gender` enum('male','female','other') NOT NULL,
  `department` varchar(100) NOT NULL,
  `designation` varchar(100) NOT NULL,
  `employee_type` varchar(50) NOT NULL,
  `office_address` varchar(255) NOT NULL,
  `from_address` varchar(255) NOT NULL,
  `to_address` varchar(255) NOT NULL,
  `pass_type` enum('daily','weekly','monthly') NOT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `employee_proof` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `payment` varchar(255) DEFAULT NULL,
  `status` tinyint DEFAULT NULL,
  `date_of_expiry` datetime DEFAULT NULL,
  `razorpay_order_id` varchar(200) DEFAULT NULL,
  `razorpay_payment_id` varchar(200) DEFAULT NULL,
  `is_payment_done` tinyint DEFAULT NULL,
  `razorpay_signature` varchar(200) DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `workerinfo`
--

LOCK TABLES `workerinfo` WRITE;
/*!40000 ALTER TABLE `workerinfo` DISABLE KEYS */;
INSERT INTO `workerinfo` VALUES (1,'Pushkar',NULL,'7754411220','1993-10-02','male','Computer','Manager','ABC','Rajarampuri','Kalamba','Gokul Shirgaon','weekly','uploads\\1737552421862.jpg','uploads\\1737552421865.png','2025-01-22 13:27:05','1737552421864.jpg',1,'2025-02-01 20:20:09',NULL,NULL,NULL,NULL,3),(2,'Pushkar','pushdesh10293@gmail.com','9766804547','1993-10-02','male','cse','manager','fulltime','shivaji chouwk','kalmaba','shivaji chouwk','weekly','uploads\\1737886973753inora-home.png','uploads\\1737886973824template1.jpg','2025-01-26 10:22:55',NULL,1,'2025-02-02 16:08:54','order_Po2NyxLVtqMZjJ',NULL,0,NULL,3),(4,'Pushkar','pushdesh10293@gmail.com','9766804547','1993-10-02','male','cse','manager','fulltime','shivaji chouwk','kalmaba','shivaji chouwk','weekly',NULL,'uploads\\1737995154898template1.jpg','2025-01-27 16:54:37',NULL,0,NULL,'order_PoXarrsHJ5qFsM',NULL,0,NULL,3),(5,'Pushkar Deshpande EMP','pushdesh10293@gmail.com','9890315134','1993-02-10','male','CSE','Manager','full-time','Kalamba','Station A','Station A','daily','uploads\\1738233071184Profile Photo (1).png','uploads\\1738233071543Pass (5).png','2025-01-30 10:31:11',NULL,1,'2025-01-31 16:07:53','order_PpcfD3Ag9O3XxG','pay_PpcfLElAjt7AWH',1,'d0ef5f9b2b345e9507350f82a2fa42980fd90be02eba9b98f395cf61a6c3ffb6',3),(6,'Pushkar Deshpande','pushdesh10293@gmail.com','9890315134','2025-01-06','male','CSE','Manager','full-time','Kalamba','Station A','Station B','daily','uploads\\1738303098098Profile Photo (1)-Photoroom (1).png','uploads\\1738303098111Pass (6).png','2025-01-31 05:58:19',NULL,1,'2025-02-01 11:29:03','order_PpwY6HrDslJFAr','pay_PpwYEO6ipAqlug',1,'c323b58f44fce634e46481d5bacd5a6b4eb2917c8533c0529179c5cd49cf62f3',3),(7,'Pushkar Deshpande','pushdesh10293@gmail.com','9890315134','0002-01-01','male','CSE','Manager','full-time','Kalamba','Station A','Station A','weekly','uploads\\1738303333427Profile Photo (1)-Photoroom (1).png','uploads\\1738303333440Pass (7).png','2025-01-31 06:02:13',NULL,0,NULL,'order_PpwcECogtco6Ad','pay_PpwcJZJMSyF8jA',1,'61a4fdd622826097e6ee5ff6c26051c81ff53b591a7dda4bee1414d5f1dcacee',3),(8,'Pushkar Deshpande EMP','pushdesh10293@gmail.com','9890315134','1993-02-10','male','cs','Manager','part-time','','Station A','Station A','daily','uploads\\1738312506729Profile Photo (1).png','uploads\\1738312506751Pass (6).png','2025-01-31 08:35:07',NULL,0,NULL,'order_PpzDjUTHWIGTKG','pay_PpzDnoDl11MFxC',1,'9e9bd5c01cf12fb0be79571ca63c67c3f522a12a215ede0910425c8d8e4fed55',3),(9,'Pushkar Deshpande New Test','pushdesh10293@gmail.com','9890315134','1993-02-10','male','cse','mana','full-time','Kalamba','Station A','Station A','daily','1738312678456Profile Photo (1).jpg','1738312678791Pass (6).png','2025-01-31 08:37:58',NULL,1,'2025-02-01 14:09:35','order_PpzGkxMJAHI2L5','pay_PpzGpbUNM62h4N',1,'30f5fdc55fcb3bee5777f524e312ce728817c74a39166969555351aaffaaf3a5',3);
/*!40000 ALTER TABLE `workerinfo` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-01-31 14:19:05
