-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: bus_pass_portal
-- ------------------------------------------------------
-- Server version	8.0.41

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
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feed`
--

LOCK TABLES `feed` WRITE;
/*!40000 ALTER TABLE `feed` DISABLE KEYS */;
INSERT INTO `feed` VALUES (7,'Rushi potdar','Nice\n','2025-03-08 08:31:47'),(8,'vinayak','Nice\n','2025-03-15 17:40:04'),(9,'Aditya','abcdefg','2025-03-15 17:40:25'),(10,'Ram','Bahut badhiyaa','2025-03-15 17:40:47'),(11,'Rushi potdar test1','abcdre','2025-03-16 07:18:29'),(12,'Omkar','fgshdfxjcvkjxv','2025-03-16 13:39:45'),(13,'Rushiii','Niceee','2025-03-19 07:18:14'),(14,'siddhi','abvxngsd','2025-03-20 09:28:14');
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
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inquiries`
--

LOCK TABLES `inquiries` WRITE;
/*!40000 ALTER TABLE `inquiries` DISABLE KEYS */;
INSERT INTO `inquiries` VALUES (7,'RUSHIKESH POTDAR','rushipotdar05@gmail.com','route1','query','i cant download my bus pass '),(8,'Chatrali patil','crp2447@gmail.com','route1','query','i cant download my pass'),(9,'yash patil','rushipotdar05@gmail.com','route1','query','I cant download my passs\n'),(10,'RUSHIKESH POTDAR','rushipotdar05@gmail.com','route1','query','abc'),(11,'xyz','rushipotdar05@gmail.com','route1','query','nice'),(12,'xyz','xyza03416@gmail.com','route1','query','asdfg'),(13,'Omkar Potadar','potadaromkar3513@gmail.com','route1','complaint','I cant download my pass'),(14,'RUSHIKESH POTDAR','rushipotdar05@gmail.com','route1','complaint','just checking the enquiry after fixing the signup bug'),(15,'RUSHIKESH test1','rushipotdar05@gmail.com','route1','query','abcd'),(16,'RUSHIKESH POTDAR','rushipotdar05@gmail.com','route1','feedback','nice buddy'),(17,'RUSHIKESH  test3','rushipotdar05@gmail.com','route2','feedback','nice just testing for last time'),(18,'abc test 1','rushipotdar05@gmail.com','route1','feedback','nice '),(19,'Siddhi savji','siddhisavji24@gmail.com','route1','feedback','nice website');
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
  `photo` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `profile`
--

LOCK TABLES `profile` WRITE;
/*!40000 ALTER TABLE `profile` DISABLE KEYS */;
INSERT INTO `profile` VALUES (4,6,'RUSHIKESH ','Kolhapur','1742416504637Photoo.jpg'),(5,7,'chitrali patil','Kasarputle','1741094303373num.png'),(6,8,'xyz','Kolhpaur',NULL),(7,9,'abc12@gmail.com',NULL,NULL),(8,10,'lmn123@gmail.com',NULL,NULL),(9,11,'omya ','Kolhapur',NULL),(10,12,'lmn123@gamil.com',NULL,NULL),(11,13,'cdf12@1234gmail.com',NULL,NULL),(12,14,'surajsjamadar4040@gmai.com',NULL,NULL),(13,15,'RUSHIKESH POTDAR','Kolhapur','1741861218946num.png'),(14,16,'amd ','Kop','1741862665690num.png'),(15,18,'Omkar Potadar','Kolhpaur','1742132129346preview.png'),(16,19,'Mn  Patil','Kolhapur','1742203586330Samplephoto.png'),(17,20,'hj','Kolhapur','1742236451308Samplephoto.png'),(18,21,'pp123@gmail.com',NULL,NULL),(19,22,'as bhaii','Kolhapur','1742368226681Samplephoto.png'),(20,23,'Sunita Potdar','Kolhapur','1742378023837num.png'),(21,24,'Abc ','Kolhapur','1742456327966Samplephoto.png'),(22,25,'Siddhi','Kolhapur','1742462513838SampleGirlPhoto.jpg');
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
  `realtimePhoto` varchar(255) DEFAULT NULL,
  `rejection_reason` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `senior_citizen_bus_pass`
--

LOCK TABLES `senior_citizen_bus_pass` WRITE;
/*!40000 ALTER TABLE `senior_citizen_bus_pass` DISABLE KEYS */;
INSERT INTO `senior_citizen_bus_pass` VALUES (20,'123456','RUSHIKESH POTDAR','rushipotdar05@gmail.com',66,'9156034155','Kolhapur\r\nDattatary Colony','daily','1741421440381num.png','1741421440381datatype.webp','1741421440381photo.jpeg.jpeg','2025-03-08 13:40:40',NULL,1,'2025-03-09 17:34:40','order_Q4E2AldcQKHMWx','pay_Q4E2GFbcPqhFpX',1,'a25f749fa98709b0361b7509f4c7cbe3596f31e32c05fa70967de7e8c4af2454',6,NULL,NULL),(21,'123456','RUSHIKESH POTDAR','rushipotdar05@gmail.com',65,'0156034155','Kolhapur\r\nDattatary Colony','daily','1741421630631num.png','1741421630631num.png','1741421630631photo.jpeg.jpeg','2025-03-08 13:43:50',NULL,2,'2025-03-08 17:35:00','order_Q4E5WJEkCi6nMC','pay_Q4E5bphtP1xGJU',1,'19ae1973b80ac5ee3382c263649c6c3a0fc91810292774fc5d8755df6c7a5e6e',6,NULL,NULL),(22,'123456','RUSHIKESH POTDAR','rushipotdar05@gmail.com',65,'9156034155','Kolhapur\r\nDattatary Colony','daily','1741422177175num.png','1741422177176MSRTC logo.png','1741422177182photo.jpeg.jpeg','2025-03-08 13:52:57',NULL,2,'2025-03-08 17:35:25','order_Q4EF8y777JOLgV','pay_Q4EFG2dz5RGYLm',1,'8209fd2e4a57e1785e386a0134817bf881c236e8b23755941906a25c13e4683b',6,NULL,NULL),(23,'123563','RUSHIKESH POTDAR','rushipotdar05@gmail.com',65,'0915603415','Kolhapur\r\nDattatary Colony','weekly','1741422761026num.png','1741422761027num.png','1741422761027photo.jpeg.jpeg','2025-03-08 14:02:41',NULL,1,'2025-03-15 17:35:20','order_Q4EPQBoHUzBYJU','pay_Q4EPVbidOBzvTI',1,'97156f6b4745873f2dbc8f92fde8575baeaf114efb9a4e89a8d086a4d72be03a',6,NULL,NULL),(24,'ABC123','Rushi patil','rushipotdar05@gmail.com',65,'2145956232','Kolhapur\r\nDattatary Colony','monthly','1741422980819num.png','1741422980819prj.png','1741422980819datatype.webp','2025-03-08 14:06:21',NULL,2,'2025-03-08 17:35:15','order_Q4ETI87cieCgK5','pay_Q4ETNfnm5s4ddx',1,'80a270882e38295dbe21cd0cc9ffc7090a9e7bbaa088b0c71e461a6fb9300b5c',6,NULL,NULL),(25,'1234567','RUSHIKESH patil`','rushipotdar05@gmail.com',65,'9156034155','Kolhapur\r\nDattatary Colony','monthly','1741423106649num.png','1741423106649num.png','1741423106649photo.jpeg.jpeg','2025-03-08 14:08:27',NULL,2,'2025-03-08 17:35:08','order_Q4EVVb6cl77mvT','pay_Q4EVfOZyjEjYWw',1,'fbddfdb80a516f90365f49fc3f29ac5737898c5df6cd9c4cd574e214c8b04803',6,NULL,NULL),(26,'123457','RUSHIKESH POTDAR','rushipotdar05@gmail.com',65,'9156034155','Kolhapur\r\nDattatary Colony','weekly','1741434568512num.png','1741434568512datatype.webp','1741434568513photo.jpeg.jpeg','2025-03-08 17:19:30',NULL,2,'2025-03-08 17:34:45','order_Q4HlK3vED6859g','pay_Q4HlSbRhVRGLXO',1,'01e0bb03e46964c51ba0e92dba7e477fa3243eb0678616deeb82fb7a81adc8db',6,NULL,NULL),(27,'134568','RUSHIKESH POTDAR','rushipotdar05@gmail.com',68,'0915603415','Kolhapur\r\nDattatary Colony','weekly','1741435021764num.png','1741435021764datatype.webp','1741435021764photo.jpeg.jpeg','2025-03-08 17:27:02',NULL,2,'2025-03-08 17:33:35','order_Q4HtHzzUctoXU2','pay_Q4HtMq2KKPWOIe',1,'f2b4a96a54ba7fbaf6e9ece93906896f3d8fc0197a9f9db0b5836ba335026f92',6,NULL,NULL),(28,'123457','Raja','rushipotdar05@gmail.com',70,'2145789865','Kolhapur\r\nDattatary Colony','weekly','1741435643779datatype.webp','1741435643779MSRTC logo.png','1741435643781photo.jpeg.jpeg','2025-03-08 17:37:25',NULL,0,NULL,'order_Q4I4Fiu7HuInyz','pay_Q4I4UPXg109pk8',1,'6f2d5030c3beaa8e7fc184fecbfb060e4a1e1d938f4412d06e59b4afa2eba37d',6,NULL,NULL),(29,'123456','RUSHIKESH POTDAR','rushipotdar05@gmail.com',65,'0915603415','Kolhapur\r\nDattatary Colony','weekly','1741438924954num.png','1741438924954MSRTC logo.png','1741438924963photo.jpeg.jpeg','2025-03-08 18:32:06',NULL,0,NULL,'order_Q4J01e7jnivYsr',NULL,0,NULL,6,NULL,NULL),(30,'123456','abc','rushipotdar05@gmail.com',88,'0916034155','Kolhapur\r\nDattatary Colony','weekly','1741438967693num.png','1741438967694MSRTC logo.png','1741438967697photo.jpeg.jpeg','2025-03-08 18:32:48',NULL,2,NULL,'order_Q4J0l1PaNBExU4','pay_Q4J1Rx6FxYdvOs',1,'f619781b169293b713f5b626eaff437ac7392ebbfc0ce796a920f85124e55550',6,NULL,'didnt upload realtime photo for verification\n'),(31,'789456','lmn','rushipotdar05@gmail.com',65,'2165785421','Kolhapur\r\nDattatary Colony','weekly','1741521867685MSRTC logo.png','1741521867687MSRTC logo.png','1741521867694photo.jpeg.jpeg','2025-03-09 17:34:28',NULL,1,'2025-03-26 11:14:46','order_Q4gYGKkMWGCY9C','pay_Q4gYMPD6vOnN9u',1,'ba984af6de51e522863f11c235e6eaf8cdf8a8b139164f15518e63a9fabe3fc0',10,NULL,NULL),(32,'123457','RUSHIKESH POTDAR','rushipotdar05@gmail.com',65,'0915603415','Kolhapur\r\nDattatary Colony','weekly','1741598635891MSRTC logo.png','1741598635911MSRTC logo.png','1741598635913num.png','2025-03-10 14:53:56',NULL,0,NULL,'order_Q52LpDo7iurnB5',NULL,0,NULL,6,NULL,NULL),(33,'123456','RUSHIKESH POTDAR','rushipotdar05@gmail.com',65,'9156034155','Kolhapur\r\nDattatary Colony','daily','1741421263219num.png','1741421263220MSRTC logo.png','1741421263222photo.jpeg.jpeg','2025-03-12 15:32:55',NULL,2,NULL,'order_Q5q5Inrj3ZEgMa','pay_Q5q5P4py6ay6XT',1,'63698d6c24faf815e5d89a3e6e41e8a1a9e200de1feb175dfece9b4acb13f747',6,NULL,'aadhar card is incorrect'),(34,'123457','RUSHIKESH POTDAR','rushipotdar05@gmail.com',68,'0915603415','Kolhapur\r\nDattatary Colony','daily','1742060307076MSRTC logo.png','1742060307077num.png','1742060307077Photoo.jpg','2025-03-15 23:08:27',NULL,2,'2025-03-19 11:14:30','order_Q79Rri6xbxCqoQ','pay_Q79Rwj9bMnhbPz',1,'d1d28a932f623e487265cf7c0e9f39b5d3d1e1d0266ea6a955430849303b4aa1',6,NULL,NULL),(35,'789456','RUSHIKESH POTDAR test1','rushipotdar05@gmail.com',68,'0915603415','Kolhapur\r\nDattatary Colony','weekly','1742415033469num.png','1742415033470datatype.webp','1742415033471Photoo.jpg','2025-03-20 01:40:34',NULL,2,NULL,'order_Q8mB1T4xdedoxv','pay_Q8mB97OzfVUnUJ',1,'6d2c5b90d9c1a90d3f7c7e33c64eb2e6708b584dc1468b4e8873fb239684b81c',22,'realtimePhoto_1742415034574.png','adhar card is not uploaded'),(36,'451265','RUSHIKESH POTDAR test2','rushipotdar05@gmail.com',68,'0915603415','Kolhapur\r\nDattatary Colony','weekly','1742415770582preview.png','1742415770583prj.png','1742415770583Photoo.jpg','2025-03-20 01:52:50',NULL,2,NULL,'order_Q8mNzHATYgaQ1Z','pay_Q8mO3kznyFBGZV',1,'a1aae082986eb5b0f5eae2d46b832bc63016675c147a14a8583177140e66185a',6,'realtimePhoto_1742415770954.png','due to realtime photo\n'),(37,'123454','RUSHIKESH test3','abc413865@gmail.com',65,'9915603155','Kolhapur\r\nDattatary Colony','weekly','1742416236694num.png','1742416236695datatype.webp','1742416236695Photoo.jpg','2025-03-20 02:00:38',NULL,1,'2025-03-27 02:02:33','order_Q8mWDDngipOJKP','pay_Q8mWIFZMOKSGlN',1,'d31218cc59f3b7970f02d24335072253bcd2e30295875f1d9243806c7d398692',6,'realtimePhoto_1742416238151.png',NULL),(38,'215785421','abc test 1','rushipotdar05@gmail.com',65,'9915603415','Kolhapur\r\nDattatary Colony','weekly','1742457678472Samplephoto.png','1742457678473num.png','1742457678473datatype.webp','2025-03-20 13:31:20',NULL,2,NULL,'order_Q8yHpOdakaAJLP','pay_Q8yHut7hFynmf0',1,'6f556d7226aebc2d3b524bd60eaa39aef62b58bf427df9fd85138ad93422dc97',6,'realtimePhoto_1742457680001.png','verification issue'),(39,'sid12345','Rushi testing 9','abc413865@gmail.com',66,'9156034155','Kolhapur\r\nDattatary Colony','weekly','1742569635379Samplephoto.png','1742569635379SampleAadhar.png','1742569635380num.png','2025-03-21 20:37:16',NULL,1,'2025-03-28 20:38:11','order_Q9U4sF0X4UXMKE','pay_Q9U4w5hmzMWW7v',1,'dafa00d4795a1b3e8fef1b6bcce72066d13790bd0d1d1f90767b308e87d762d5',22,'realtimePhoto_1742569636440.png',NULL),(40,'SE1234','Rushi test11','abc413865@gmail.com',68,'9156034155','Kolhapur\r\nDattatary Colony','weekly','1742570030255SampleAadhar.png','1742570030255SampleAadhar.png','1742570030256Samplephoto.png','2025-03-21 20:43:50',NULL,2,NULL,'order_Q9UBoRWVXkv7sx','pay_Q9UBxYIMMl7uwo',1,'1f3265794b009326b1980c5d62f7fdd130c644b3d10d648b55c81560dfe2aa5c',22,'realtimePhoto_1742570030557.png','SEnior id is not valid');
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
  `realtimePhoto` varchar(255) DEFAULT NULL,
  `rejection_reason` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student`
--

LOCK TABLES `student` WRITE;
/*!40000 ALTER TABLE `student` DISABLE KEYS */;
INSERT INTO `student` VALUES (15,'RUSHIKESH POTDAR','rushipotdar05@gmail.com','0915634155','Kolhapur\r\nDattatary Colony','2005-12-03','male','Sanjay Ghodawat','Kolhapur','Sanjay Ghodawat Institute','daily','1741063200243photo.jpeg.jpeg','1741063200244num.png','1741063200246datatype.webp','2025-03-04 10:10:01',NULL,2,'2025-03-04 10:12:13','order_Q2aJA4OZGKbgWW','pay_Q2aJZppnWoTvv9',1,'a1f236b1707fe36ec7d1b45a5802cad91b8c1184f9fc9fb9198e5c4ad73a8f69',6,NULL,NULL),(16,'RUSHIKESH POTDAR','rushipotdar05@gmail.com','9156034155','Kolhapur\r\nDattatary Colony','2005-12-03','male','Sanjay Ghodawat','Kolhapur','Sanjay Ghodawat Institute','daily','1741063545922photo.jpeg.jpeg','1741063545923datatype.webp','1741063545926num.png','2025-03-04 10:15:46',NULL,1,'2025-03-05 10:17:01','order_Q2aPEdtCrg0JNu','pay_Q2aPvMKHMyZZ4w',1,'0f80de01adf102d0c3d76ed3e662f05f62fc43837199cdd99619bc0914d16671',6,NULL,NULL),(17,'chitralo patil','crp2447@gmail.com','1234567820','kolhpaur','2006-02-10','female','SGI','Kolhapur','Sanjay Ghodawat Institute','daily','1741094205277num.png','1741094205279prj.png','1741094205279Sample photo.png','2025-03-04 18:46:47',NULL,1,'2025-03-05 18:49:30','order_Q2j72NX4EAqUFp','pay_Q2j7T8fI5tCDqz',1,'721fccbd2320822dd2bef647e6ceb31552fddaf190d17f1d6364318b168f03f8',7,NULL,NULL),(18,'RUSHIKESH POTDAR','rushipotdar05@gmail.com','9156034155','Kolhapur\r\nDattatary Colony','2005-12-03','male','Sanjay Ghodawat Institute','Kolhapur','Sanjay Ghodawat Institute','weekly','1741187266158photo.jpeg.jpeg','1741187266169num.png','1741187266171datatype.webp','2025-03-05 20:37:47',NULL,1,'2025-03-12 20:41:29','order_Q39XQdex9b5aeh','pay_Q39Y6NRbdXS22K',1,'74445d45a1cd1ed89cb8b976aae54c369023c73d183e63cf19d9ca305d8ca1f6',6,NULL,NULL),(19,'RUSHIKESH POTDAR','rushipotdar05@gmail.com','9156034155','Kolhapur\r\nDattatary Colony','2220-02-03','male','Sanjay Ghodawat','Kolhapur','Sharad Institute of Technology','daily','1741420244989num.png','1741420244990num.png','1741420244990MSRTC logo.png','2025-03-08 13:20:46',NULL,0,NULL,'order_Q4Dh8lQUKR862h',NULL,0,NULL,6,NULL,NULL),(20,'RUSHIKESH POTDAR','rushipotdar05@gmail.com','9156034155','Kolhapur\r\nDattatary Colony','2005-12-03','male','Sanjay Ghodawat','Kolhapur','Sanjay Ghodawat Institute','daily','1741421513458photo.jpeg.jpeg','1741421513458prj.png','1741421513459num.png','2025-03-08 13:41:53',NULL,2,'2025-03-08 14:04:49','order_Q4E3SZqHIkwZXx','pay_Q4E3bpmeReQLNy',1,'450ef2f9ef440d3ce1962a540a8554d809bee29bff9a79f55597c18714ff44aa',6,NULL,NULL),(21,'lmn','rushipotdar05@gmail.com','2165785465','Kolhapur','2007-12-03','male','Sanjay Ghodawat Institute','Kolhapur','Sharad Institute of Technology','daily','1741521568540photo.jpeg.jpeg','1741521568541datatype.webp','1741521568541num.png','2025-03-09 17:29:30',NULL,1,'2025-03-12 17:04:18','order_Q4gT0WcnnOPwBN','pay_Q4gTD8qAQs63cR',1,'bd1bd5e93dd9ef74268fd72f358d9ce220e709ee370dedd0c59f298d802839c5',10,NULL,NULL),(22,'om rajput','xyza03416@gmail.com','2154894521','Kolhapur\r\nDattatary Colony','2005-12-20','male','Sanjay Ghodawat Institute','Sangali','Sanjay Ghodawat Institute','daily','1741606863348photo.jpeg.jpeg','1741606863349prj.png','1741606863352MSRTC logo.png','2025-03-10 17:11:03',NULL,1,'2025-03-11 17:12:42','order_Q54gf2uQSFZ4ZH','pay_Q54hd5dUvf9rnh',1,'1cf10df4872e867cfabcf2d84fc71f10313b24a5833393e0548ccce0fb41acbf',11,NULL,NULL),(23,'RUSHIKESH POTDAR','rushipotdar05@gmail.com','9156034155','Kolhapur','2006-05-02','male','Sanjay Ghodawat Institute','Kolhapur','Sanjay Ghodawat Institute','weekly','1741692604398Samplephoto.png','1741692604398num.png','1741692604398MSRTC logo.png','2025-03-11 17:00:05',NULL,1,'2025-03-18 17:01:55','order_Q5T2FPDFhgFxnL','pay_Q5T2jiWaZxQbIm',1,'ae60e4db1f1ce1755b784061eabae7fe8340f6761aaabe81012cf341be903e4c',6,NULL,NULL),(24,'RUSHIKESH POTDAR','rushipotdar05@gmail.com','9156034155','Kolhapur\r\nDattatary Colony','2005-12-03','male','Sanjay Ghodawat Institute','Kolhapur','Sanjay Ghodawat Institute','weekly','1741693441775photo.jpeg.jpeg','1741693441775num.png','1741693441776preview.png','2025-03-11 17:14:02',NULL,1,'2025-03-18 17:15:08','order_Q5TGz3Mf1evAJ0','pay_Q5THAifdL4odot',1,'8d8b7fef4bf3c3fe53505111fe4fdb1081d93fe9834358dcbb6d5d751b847f76',6,NULL,NULL),(25,'RUSHIKESH POTDAR','rushipotdar05@gmail.com','9156034155','Kolhapur\r\nDattatary Colony','2005-02-02','male','Sanjay Ghodawat Institute','Hatkangale','Sharad Institute of Technology','daily','1741865840423photo.jpeg.jpeg','1741865840424num.png','1741865840444Samplephoto.png','2025-03-13 17:07:21',NULL,0,NULL,'order_Q6GEAXuQ8Se4jk',NULL,0,NULL,6,NULL,NULL),(26,'RUSHIKESH POTDAR','rushipotdar05@gmail.com','9156034155','Kolhapur\r\nDattatary Colony','2005-12-30','male','Sanjay Ghodawat Institute','Sangali','Sanjay Ghodawat Institute','daily','1742022035163num.png','1742022035164num.png','1742022035165MSRTC logo.png','2025-03-15 12:30:36',NULL,1,'2025-03-16 12:50:41','order_Q6ya5qF7ez2ALB','pay_Q6yaLHnQaOKrib',1,'43d634d82797d4d57bd58a1e7cdc4a01db406dd5609ab3dd2204d8ddc074ff33',6,'1742022035201realtimePhoto.png',NULL),(27,'Rushi','rushipotdar05@gmail.com','2154785421','Kolhapur','2005-02-03','male','Sanjay Ghodawat','Kolhapur','Sanjay Ghodawat Institute','weekly','1742023553296Photoo.jpg','1742023553297preview.png','1742023553302datatype.webp','2025-03-15 12:55:54',NULL,2,'2025-03-18 00:37:51','order_Q6z0ok1dkYWATG','pay_Q6z0whMjOEKpQX',1,'4ace4587f63d59a2f5132a6c13f71c2837ffbbe752250abb036904bbca0548d0',6,'1742023553312realtimePhoto.png',NULL),(28,'RUSHIKESH POTDAR','rushipotdar05@gmail.com','9156034155','Kolhapur\r\nDattatary Colony','2005-12-30','male','Sanjay Ghodawat','Kolhapur','Sanjay Ghodawat Institute','daily','1742060115046Photoo.jpg','1742060115047num.png','1742060115048datatype.webp','2025-03-15 23:05:16',NULL,0,NULL,'order_Q79OUuGOUzMluV',NULL,0,NULL,6,NULL,NULL),(29,'RUSHIKESH POTDAR','rushipotdar05@gmail.com','0956034155','Kolhapur\r\nDattatary Colony','2005-03-02','male','Sanjay Ghodawat','Kolhapur','Sanjay Ghodawat Institute','weekly','1742060167581Photoo.jpg','1742060167582preview.png','1742060167582num.png','2025-03-15 23:06:07',NULL,0,NULL,'order_Q79PPOI8Bo53HQ',NULL,0,NULL,6,NULL,NULL),(30,'RUSHIKESH ','rushipotdar05@gmail.com','9156034155','Kolhapur\r\nDattatary Colony','2005-12-02','male','Sanjay Ghodawat Institute','Sangali','Sharad Institute of Technology','daily','1742106152253Photoo.jpg','1742106152254preview.png','1742106152257preview.png','2025-03-16 11:52:33',NULL,1,'2025-03-17 11:54:07','order_Q7MT1NTHMgEaSC','pay_Q7MTGyfgUJU0Lo',1,'3aae2d1113ed41d52772b5136572f7c6d38833821d08b9ef5525bea8752cc105',6,'realtimePhoto_1742106153576.png',NULL),(31,'Rushi Potar','rushipotdar05@gmail.com','1254789865','Kolhapur','2005-12-03','male','Sanjay Ghodawat Institute','Kolhapur','Sanjay Ghodawat Institute','weekly','1742108465812Photoo.jpg','1742108465815num.png','1742108465815num.png','2025-03-16 12:31:07',NULL,2,'2025-03-18 00:39:02','order_Q7N7lCcOerrnke','pay_Q7N82SCcLdESLW',1,'47f271b99df400c612c0c86e05b276c58bc293bd6f4df3f8f59eafa5484d9acb',6,'realtimePhoto_1742108467871.png',NULL),(32,'RUSHIKESH POTDAR1','rushipotdar05@gmail.com','9156034155','Kolhapur\r\nDattatary Colony','2005-12-03','male','Sanjay Ghodawat Institute','Kolhapur','Sanjay Ghodawat Institute','daily','1742109455759Photoo.jpg','1742109455761preview.png','1742109455762num.png','2025-03-16 12:47:36',NULL,1,'2025-03-17 12:49:41','order_Q7NPAWmuzgKoB6','pay_Q7NPXtZMqpzdNc',1,'3193558ada5e5d62d608930bf9e2fbef66203c83b574b5c86f270f78f23abb4d',6,'realtimePhoto_1742109456341.png',NULL),(33,'Omkar potdar','potadaromkar3513@gmail.com','2154878965','Mangoli,Kolhapur','1998-06-11','male','Sanjay Ghodawat Institute','Kolhapur','Sanjay Ghodawat Institute','weekly','1742132312593Samplephoto.png','1742132312594num.png','1742132312594datatype.webp','2025-03-16 19:08:34',NULL,1,'2025-03-23 19:10:53','order_Q7Ttak1mQXxlWh','pay_Q7Ttn80nXa88w3',1,'ce52ed5e3d5b50727abf3b9a292d7eca70d1fb68831015c246c6a6b03a4fc59e',18,'realtimePhoto_1742132314014.png',NULL),(34,'RUSHIKESH POTDAR','rushipotdar05@gmail.com','9156034155','Kolhapur\r\nDattatary Colony','2005-12-03','male','Sanjay Ghodawat','Kolhapur','Sanjay Ghodawat Institute','weekly','1742196665934Photoo.jpg','1742196665935num.png','1742196665936datatype.webp','2025-03-17 13:01:07',NULL,0,NULL,'order_Q7mAZAVnqR4C1e',NULL,0,NULL,6,'realtimePhoto_1742196667481.png',NULL),(35,'RUSHIKESH test1','rushipotdar05@gmail.com','9156034155','Kolhapur\r\nDattatary Colony','2005-12-03','male','Sanjay Ghodawat Institute','Kolhapur','Sanjay Ghodawat Institute','daily','1742197410020Photoo.jpg','1742197410020num.png','1742197410021num.png','2025-03-17 13:13:30',NULL,0,NULL,'order_Q7mNeL4biaTFpW',NULL,0,NULL,6,'realtimePhoto_1742197410529.png',NULL),(36,'mn patil','rushipotdar05@gmail.com','1245785412','Kolhapur','2005-05-21','male','DKTE','Hatkangale','Dr.J.J.Magdum College Of Engineering','weekly','1742202825852Samplephoto.png','1742202825852num.png','1742202825852datatype.webp','2025-03-17 14:43:46',NULL,1,'2025-03-24 14:46:02','order_Q7nv0TSHNDDG8N','pay_Q7nv7mRcMJEuQO',1,'f341d236247f9341ef5e51ce4a01ff66c48d49aae63fdfe20ddecd964fd6b264',19,'realtimePhoto_1742202826775.png',NULL),(37,'amd patil','rushipotdar05@gmail.com','9156034155','Kolhapur\r\nDattatary Colony','2005-12-03','male','Sanjay Ghodawat Institute','Sangali','Sanjay Ghodawat Institute','weekly','1742239169833Samplephoto.png','1742239169834num.png','1742239169835datatype.webp','2025-03-18 00:49:31',NULL,2,'2025-03-18 00:50:25','order_Q7yEqpeUeRRs52','pay_Q7yF0Tf2M02NGS',1,'e43fe7d79de6a2280cd3ba9238a0b41234c0403754f6f9f26f5b952cad625173',16,'realtimePhoto_1742239171532.png',NULL),(38,'amd patil1','rushipotdar05@gmail.com','2145785421','Kolhapur\r\nDattatary Colony','2005-12-03','male','Sanjay Ghodawat Institute','Kolhapur','Sharad Institute of Technology','weekly','1742240200289Samplephoto.png','1742240200290num.png','1742240200290num.png','2025-03-18 01:06:42',NULL,2,'2025-03-18 01:14:58','order_Q7yWzhy2zvFUmB','pay_Q7yX5UOYt6nVXQ',1,'d600966bf1a3a85186addbfe1f216474ce105789bff823cc19eece052a139d80',16,'realtimePhoto_1742240202072.png',NULL),(39,'amd patil3','abc413865@gmail.com','9156034155','Kolhapur\r\nDattatary Colony','2006-12-23','male','Sanjay Ghodawat','Hatkangale','Dr.J.J.Magdum College Of Engineering','weekly','1742240783654Photoo.jpg','1742240783656num.png','1742240783656datatype.webp','2025-03-18 01:16:24',NULL,2,'2025-03-18 01:17:01','order_Q7yhFRigEAwQUZ','pay_Q7yhND5S668dk9',1,'ad695adc97bd4503c36a90b1b6dfbd920b33ae66ad86b6d0126a559938491440',16,NULL,NULL),(40,'amd4 patil','rushipotdar05@gmail.com','9156034155','Kolhapur\r\nDattatary Colony','2006-12-03','male','Sanjay Ghodawat Institute','Sangali','Sharad Institute of Technology','daily','1742241020907Photoo.jpg','1742241020908num.png','1742241020908datatype.webp','2025-03-18 01:20:21',NULL,2,'2025-03-18 01:20:57','order_Q7ylQRmn5yckZV','pay_Q7ylb9CMdjdZVy',1,'452b342866178601070df2ff1c6e15a803dcc8bb29cd8c5d6b3f4c8a2ea777fd',16,'realtimePhoto_1742241021678.png',NULL),(41,'test1','rushipotdar05@gmail.com','9156034155','Kolhapur\r\nDattatary Colony','2005-12-03','male','Sanjay Ghodawat Institute','Sangali','Sharad Institute of Technology','weekly','1742241646018Photoo.jpg','1742241646019num.png','1742241646020datatype.webp','2025-03-18 01:30:47',NULL,0,NULL,'order_Q7ywRWwQA5VzmU',NULL,0,NULL,6,'realtimePhoto_1742241647447.png',NULL),(42,'test1','rushipotdar05@gmail.com','9156034155','Kolhapur\r\nDattatary Colony','2005-12-03','male','Sanjay Ghodawat Institute','Sangali','Sharad Institute of Technology','weekly','1742241646673Photoo.jpg','1742241646674num.png','1742241646675datatype.webp','2025-03-18 01:30:47',NULL,2,'2025-03-19 11:13:26','order_Q7ywRo0YofUOVf','pay_Q7ywfnWby36YFB',1,'8d66af9eb044bb9e38e07244e52b719174e6b37f25c6e6ccedd7a57e949f66a4',6,'realtimePhoto_1742241647747.png',NULL),(43,'test2','rushipotdar05@gmail.com','0915603455','Kolhapur\r\nDattatary Colony','2024-10-04','male','SGI','Kolhapur','Shri Annasaheb Dange College','monthly','1742241825050Photoo.jpg','1742241825051num.png','1742241825051num.png','2025-03-18 01:33:45',NULL,2,'2025-03-19 11:13:29','order_Q7yzaOKGIFDHlv','pay_Q7yzhCm0TSnrqv',1,'ac409d5a7d820b06c12702803333fe17f54d6d676928bffbfd3293d8a7edf65e',6,'realtimePhoto_1742241825939.png',NULL),(44,'test1','rushipotdar05@gmail.com','2154785421','Kop','2005-02-01','male','Sanjay Ghodawat','Kolhapur','Sanjay Ghodawat Institute','weekly','1742279495432Samplephoto.png','1742279495433num.png','1742279495433datatype.webp','2025-03-18 12:01:36',NULL,2,'2025-03-19 11:13:37','order_Q89gnPzuFTT8Di','pay_Q89h7R8riDCXJq',1,'abd46332dc2dc275d1f3ba1a9eb8dff3bad51232236b2b3f7b7c6b81019383f3',6,'realtimePhoto_1742279496841.png',NULL),(45,'RUSHIKESH test1','rushipotdar05@gmail.com','9156034155','Kolhapur\r\nDattatary Colony','2005-02-12','male','Sanjay Ghodawat Institute','Kolhapur','Sharad Institute of Technology','daily','1742279949434Samplephoto.png','1742279949435datatype.webp','1742279949435num.png','2025-03-18 12:09:10',NULL,2,NULL,'order_Q89omAuSzkCh5M','pay_Q89ovZkv9v0q8W',1,'3141680c8c0eaeaf1f1d120fe437bb6ec3ee08791720b783dc2817cf8e28ca01',6,'realtimePhoto_1742279950151.png','Information is no correct'),(46,'om rajput','rushipotdar05@gmail.com','9156034155','Kolhapur\r\nDattatary Colony','2005-12-03','other','Sanjay Ghodawat Institute','Kolhapur','Sanjay Ghodawat Institute','monthly','1742280226838Samplephoto.png','1742280226839datatype.webp','1742280226839num.png','2025-03-18 12:13:47',NULL,2,'2025-03-18 12:14:47','order_Q89teptmUpk8Hh','pay_Q89tlOQ0WuTMOW',1,'5d79483c3ff7ececc21c9023b6b1aca75705707ebb500c3d9a538faa0a7fe381',6,'realtimePhoto_1742280227441.png',NULL),(47,'RUSHIKESH POTDAR','rushipotdar05@gmail.com','0916034155','Kolhapur\r\nDattatary Colony','2005-05-12','male','Sanjay Ghodawat Institute','Kolhapur','Sanjay Ghodawat Institute','daily','1742283060027MSRTC logo.png','1742283060028MSRTC logo png new.jfif','1742283060028abc.png','2025-03-18 13:01:00',NULL,2,NULL,'order_Q8AhX8GfZ4pELG','pay_Q8AhjAYifypNzr',1,'b4adf8a0914410a19b306e646f6fbf5e02a7284bff072cca5f1c54cceb199d96',6,'realtimePhoto_1742283060285.png','photo is not correct\n'),(48,'dnaneshwar tapekar','rushipotdar05@gmail.com','2165875421','Kop','2005-12-03','male','Sanjay Ghodawat','Sangali','Sharad Institute of Technology','weekly','1742291898789Samplephoto.png','1742291898790num.png','1742291898791datatype.webp','2025-03-18 15:28:24',NULL,2,'2025-03-19 11:13:45','order_Q8DDF3njIM6P47','pay_Q8DDODkOHomNE7',1,'aa996a05b2b68630beb1e5e749aceff0d4b5c8adeeb9d9720942143e12bcca07',6,'realtimePhoto_1742291904599.png',NULL),(49,'test3','rushipotdar05@gmail.com','2154655421','Kolhapur\r\nDattatary Colony','2005-02-12','male','Sanjay Ghodawat Institute','Kolhapur','Sanjay Ghodawat Institute','weekly','1742362364917Samplephoto.png','1742362364918num.png','1742362364919datatype.webp','2025-03-19 11:02:46',NULL,2,'2025-03-19 11:13:00','order_Q8XDlfv4IqgtjE','pay_Q8XDsynLIzn7lV',1,'51e87becd434df88026dd3c6f4ad783d609ce3d27c03a9ba94a2da403b04f23b',6,'realtimePhoto_1742362366636.png',NULL),(50,'as sutar','rushipotdar05@gmail.com','9156034155','Kolhapur\r\n','2006-02-02','male','Sanjay Ghodawat Institute','Sangali','Sharad Institute of Technology','weekly','1742363917171datatype.webp','1742363917171preview.png','1742363917172MSRTC logo.png','2025-03-19 11:28:38',NULL,2,'2025-03-19 11:49:15','order_Q8Xf5vWPzAG7kl','pay_Q8XfAtoyLe1gPr',1,'ef0938727fc77e1d1404bced332a267c5d7613a34cfd6e1960ef397fb2a1bc9b',22,'realtimePhoto_1742363918902.png',NULL),(51,'as test1','rushipotdar05@gmail.com','2154785421','KOP','2015-03-05','male','SGI','Sangali','Sanjay Ghodawat Institute','weekly','1742366165682Samplephoto.png','1742366165683num.png','1742366165683datatype.webp','2025-03-19 12:06:07',NULL,2,NULL,'order_Q8YIgIeKqPAa8y','pay_Q8YIlapWIbayrO',1,'a3ed280c195a00555b5b947cf7679124288ccef43f6e96e9c9c6607defbb0ffd',22,'realtimePhoto_1742366167072.png','realtimephoto'),(52,'test4','abc413865@gmail.com','9156034154','Kolhapur\r\n','2005-03-02','male','Sanjay Ghodawat','Kolhapur','Sanjay Ghodawat Institute','weekly','1742368365903Samplephoto.png','1742368365903num.png','1742368365903datatype.webp','2025-03-19 12:42:47',NULL,2,NULL,'order_Q8YvPlqeQJxRwR','pay_Q8Yvad2pWnSSZG',1,'c6a80328695419be3e34a9483a0aadcdfa10a51178f8cd4bb73c88362c9fa94a',22,'realtimePhoto_1742368367141.png','The aadhar card photo and the realtime photo doesnt match. so due to verification issue we reject the pass'),(53,'RUSHIKESH test2','abc413865@gmail.com','9156034155','Kolhapur\r\nDattatary Colony','2005-12-02','male','Sanjay Ghodawat Institute','Sangali','Sanjay Ghodawat Institute','weekly','1742375796007Samplephoto.png','1742375796007datatype.webp','1742375796007datatype.webp','2025-03-19 14:46:36',NULL,2,NULL,'order_Q8b2DdpTxAq9t0','pay_Q8b2qWrNHSJd9T',1,'2e77878181d7418b6378ecbb285dce6ecb7bc13d48672f9028493080d465db40',22,'realtimePhoto_1742375796777.png','for testing '),(54,'Rushi Potdar test1','rushipotdar05@gmail.com','2145785421','Kolhapur\r\nDattatary Colony','2005-12-03','male','Sanjay Ghodawat','Kolhapur','Sharad Institute of Technology','daily','1742376976570Photoo.jpg','1742376976571preview.png','1742376976576datatype.webp','2025-03-19 15:06:17',NULL,1,'2025-03-20 15:16:27','order_Q8bN0rBbdtG1Lg','pay_Q8bNC265ex1A9n',1,'69b7fee915577b4d0d4b91bd703d7d9e1cd674dc129473c6ec33a0bbe752ee77',22,'realtimePhoto_1742376977993.png',NULL),(55,'Rushi Potdar test2','rushipotdar05@gmail.com','9156034155','Kolhapur\r\nDattatary Colony','2015-07-08','male','Sanjay Ghodawat','Kolhapur','Sanjay Ghodawat Institute','weekly','1742377079496Photoo.jpg','1742377079496datatype.webp','1742377079496num.png','2025-03-19 15:08:00',NULL,2,NULL,'order_Q8bOoOWpdQY6ZW','pay_Q8bOtkSPWcV4Is',1,'fee645489b1b1b73fb9d522a14be39b15bb9fb619289785a3a2fc54d0eb6b207',22,'realtimePhoto_1742377080043.png','The bonafite is fake '),(56,'abc patil','rushipotdar05@gmail.com','2145215421','Kolhapur\r\nDattatary Colony','2005-12-03','male','Sanjay Ghodawat Institute','Sangali','Sharad Institute of Technology','weekly','1742456404822Samplephoto.png','1742456404822datatype.webp','1742456404822preview.png','2025-03-20 13:10:06',NULL,1,'2025-03-27 13:12:52','order_Q8xvOskGz90o3R','pay_Q8xvXJl1QhtM4i',1,'ef19a8173169556d0cd97b25d029cd7c090e80288ad055f8373c7ea2c8674136',24,'realtimePhoto_1742456406304.png',NULL),(57,'abc test 1','rushipotdar05@gmail.com','2154215421','Kolhapur\r\nDattatary Colony','2005-12-03','male','Sanjay Ghodawat Institute','Sangali','Sharad Institute of Technology','daily','1742456533912Samplephoto.png','1742456533914num.png','1742456533914datatype.webp','2025-03-20 13:12:14',NULL,2,NULL,'order_Q8xxfOZbXrKaSW','pay_Q8xxrUZUv8jNQ2',1,'7624762fe7e8746e3a1880ec1db867708bc1e2ec34faee7412479ce450c03c95',24,'realtimePhoto_1742456534811.png','Due to verification issue'),(58,'Siddhi Savji','siddhisavji24@gmail.com','2145214521','Kolhapur','2006-12-02','female','Sanjay Ghodawat Institute','Kolhapur','Sanjay Ghodawat Institute','weekly','1742462622927SampleGirlPhoto.jpg','1742462622927SampleAadhar.png','1742462622927SampleBonafide.jpg','2025-03-20 14:53:44',NULL,1,'2025-03-27 14:54:54','order_Q8zgsI3jsBfJpV','pay_Q8zhB0vZpe6rfO',1,'89d80cc37f89ab2878d7b0363f4c72b50e9b80562c4c58e3d2026227b5b0d977',25,'realtimePhoto_1742462624389.png',NULL),(59,'RUSHIKESH POTDAR','rushipotdar05@gmail.com','2154785421','Kolhapur\r\nDattatary Colony','2005-12-03','male','Sanjay Ghodawat','Kolhapur','Sanjay Ghodawat Institute','weekly','1742470252777Samplephoto.png','1742470252778SampleAadhar.png','1742470252778SampleBonafide.jpg','2025-03-20 17:00:54',NULL,1,'2025-03-27 17:01:44','order_Q91rC7LDxMATe1','pay_Q91rJncxJ2eQyy',1,'5211a6b02f31072e7c66ea77e432fede8b7a819533023d73171e754d0682cc83',6,'realtimePhoto_1742470254491.png',NULL),(60,'Rushi test1','rushipotdar05@gmail.com','2154215421','Kolhapur','2005-02-03','male','Sanjay Ghodawat','Kolhapur','Sanjay Ghodawat Institute','weekly','1742567137034Photoo.jpg','1742567137036SampleAadhar.png','1742567137036SampleBonafide.jpg','2025-03-21 19:55:38',NULL,1,'2025-03-28 19:58:56','order_Q9TMtBegsFfdDH','pay_Q9TN0Z3qAdwy7A',1,'939fb2dcd45c3388b91751b05e64cecedf709e2d2abeea2c5e851a1561d9247b',6,'realtimePhoto_1742567138148.png',NULL);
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
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (6,'rushipotdar05@gmail.com','$2b$10$xd628yiEDThv7TaaDiQq/OlCHFLUxqbeN7mS8faiJWjU4METWYQzW','user'),(7,'crp2447@gmail.com','$2b$10$epMQe.SW5KXwUlUd72e.9OzkkuD0MqJfMMlNX.W3FH0SI5I0Hm.K2','user'),(8,'xyz123@gmail.com','$2b$10$AaHkPC/mgL8d6BaMrHD11eb5GvOm8edlZgVUNmaldoQgZ7lQTTg2S','user'),(9,'abc12@gmail.com','$2b$10$S3R5uChELNtlQwXDsZl3YOKma7FZ8DtlfgiWwh6JzY5y3qbt5wj3.','user'),(10,'lmn123@gmail.com','$2b$10$PM5cnLLxlEQUQ3E7sqQq4u53dQ8fxbYPQFUiaBRWDYJyj4ZHiINxK','user'),(11,'xyza03416@gmail.com','$2b$10$ylgV3WcUsINm80wMi1mpAuryXUWhXdmQVt5/fs.Baf76KIg6qDBlG','user'),(12,'lmn123@gamil.com','$2b$10$ZErMhnNylWA61ci2ie1a7eTOLLrA.l5n/J77Kp54peR4eayTt7hlm','user'),(13,'cdf12@1234gmail.com','$2b$10$tRuc1tjhh/LJWB1eyN.n1.L7slM7zINZh9uicmgxjTCKcTRxdkthS','user'),(14,'surajsjamadar4040@gmai.com','$2b$10$yf7fSMDc/Hiy49rIfGzBpe1wt6K3R7DWKco53iOZzkW5poEHBYqPy','user'),(15,'abc1234@gamil.com','$2b$10$QA0.FXaKSaAfTQx27hi7D.X9ldDKqGhwZ.9FXPIZHADbgg8uilCua','user'),(16,'amd123@gmail.com','$2b$10$hDRRE8HQJ5Ke1apkC.hks.clmigsdsaF006aAndgW4acGE.HMQ12a','user'),(18,'potadaromkar3513@gmail.com','$2b$10$7DErpZhL2dRAWksvqhDCWuHGzF0I/2bs1A5sQadDC3MR17ddFae5G','user'),(19,'mn123@gmail.com','$2b$10$yl2sebt3Q.VFQVT9N/Jg6OCRCPwPKn6z.E79fpZljOKBRZaxnFAKW','user'),(20,'hj@gmail.com','$2b$10$9ayal5geuStQpqNYq.9l1ua9YUTcVhPEBHoSWYL5m5nU1a8Y0xuYe','user'),(21,'pp123@gmail.com','$2b$10$OdIZUZT4g/ZIVTvS7FLkc.2x5TEtv4w6tVhWrMWRcQh0qSA0y.sLK','user'),(22,'as123@gmail.com','$2b$10$5iTxpra8ULsjAukrvY9BLejl9SCu20kOPywoMnc8JRmq1qMRk2LQO','user'),(23,'sp123@gmail.com','$2b$10$l.x5Y5.MLtC/QuhrW7bOIOlcOESEots0Iy3xjgtdc8LKunRsOTLBO','user'),(24,'hjk123@gmail.com','$2b$10$3O60ljtcUGJhCq/U5XInuufMieBtDkLMufmhk4qLt2w1XWac/oTTm','user'),(25,'siddhisavji24@gmail.com','$2b$10$qeEZqr/WV7vpgusgLUq46ukBBp28ffH0BbrxsvZO99bXrMW2R68mu','user');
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
  `realtimePhoto` varchar(255) DEFAULT NULL,
  `rejection_reason` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `workerinfo`
--

LOCK TABLES `workerinfo` WRITE;
/*!40000 ALTER TABLE `workerinfo` DISABLE KEYS */;
INSERT INTO `workerinfo` VALUES (10,'RUSHIKESH POTDAR','rushipotdar05@gmail.com','9156034155','2005-12-03','male','Development','Developer','full-time','Kolhapur','Station B','Station A','daily','1741422277458photo.jpeg.jpeg','1741422277458num.png','2025-03-08 08:24:38',NULL,1,'2025-03-09 13:55:59','order_Q4EGv3VWWkwlKD','pay_Q4EHNCM3Wo8eBj',1,'6fa8affefa3812bbea5eab579df03c1e9572313ceabe17f3639d7b8cb615167d',6,NULL,NULL),(11,'rushi patil','rushipotdar05@gmail.com','9156034155','2005-12-03','male','Development','Developer','full-time','Kolhapur','Station A','Station A','daily','1741423301833photo.jpeg.jpeg','1741423301836num.png','2025-03-08 08:41:43',NULL,1,'2025-03-20 11:14:04','order_Q4EYxWlZNmzp1C','pay_Q4EZHU67FIPPFh',1,'a32b4f60c9e35e7de466c1d6cb0d3582aa6546a6e47d7ba1d2a3ecc4f82b8c19',6,NULL,NULL),(12,'RUSHIKESH POTDAR','rushipotdar05@gmail.com','09156034155','2005-02-05','male','Development','Developer','full-time','Kolhapur','Station B','Station A','daily','1741439804497photo.jpeg.jpeg','1741439804498num.png','2025-03-08 13:16:44',NULL,2,'2025-03-08 18:47:23','order_Q4JFUSH530tdRP','pay_Q4JFbmB348l6f9',1,'58f71673dd9ba4346cc27566ed3410e61a73f71dfad099b84d8768a5f477cfd6',6,NULL,NULL),(13,'abc','rushipotdar05@gmail.com','0956034155','2024-10-18','male','Development','Developer','full-time','Kolhapur','Station A','Station B','daily','1741441908711photo.jpeg.jpeg','1741441908712Certi2025.pdf','2025-03-08 13:51:50',NULL,2,'2025-03-08 19:23:27','order_Q4JqYQQH7Y3cyH','pay_Q4Jqek4Ux7OxJm',1,'efed1626b78a368214b4a3353548afabaa406e14a5818a2dc58b816b3165b2fe',6,NULL,NULL),(15,'suraj sayyad jamadar','surajsjamadar4040@gmai.com','9021464040','1993-06-11','male','cse','Lecturer','full-time','Kolhapur','Station C','Station A','monthly','1741773165911photo.jpeg.jpeg','1741773165913PassDemo.png','2025-03-12 09:52:47',NULL,2,'2025-03-12 15:30:32','order_Q5puaNw6B4eGNv','pay_Q5pv5Fc47aQHBa',1,'9db287720b2c6fb30d18254559b3df6869748cd20533e2747e73db1e81df43d6',14,NULL,NULL),(16,'RUSHIKESH POTDAR','rushipotdar05@gmail.com','09156034155','2025-03-12','male','CSE','Lecturer','full-time','Kolhapur','Station A','Station C','monthly','1741773946859photo.jpeg.jpeg','1741773946859passSample.png','2025-03-12 10:05:47',NULL,1,'2025-04-11 15:37:29','order_Q5q8KI69Y77MoC','pay_Q5q8hJmtzjkzis',1,'196da728f42cedc316b22a42d99c96e010681b5f6585c76fdaa20129c9ff8c1a',6,NULL,NULL),(17,'RUSHIKESH POTDAR','rushipotdar05@gmail.com','09156034155','2005-01-10','male','CSE','Lecturer','full-time','Kolhapur','Station A','Station A','daily','1741864923559photo.jpeg.jpeg','1741864923561num.png','2025-03-13 11:22:04',NULL,0,NULL,'order_Q6Fy2N1o2aXLlK',NULL,0,NULL,6,NULL,NULL),(19,'test2','rushipotdar05@gmail.com','2156034155','2006-12-02','male','Development','Lecturer','part-time','Kolhapur','Kolhapur','Station A','weekly','1742234640958Samplephoto.png','1742234640958num.png','2025-03-17 18:04:01',NULL,0,NULL,'order_Q7wx63CdBq7tgn',NULL,0,NULL,6,NULL,NULL),(20,'hj','rushipotdar05@gmail.com','1254785415','2006-12-22','female','Development','','full-time','Kolhapur','Kolhapur','Jaysingpur','daily','1742236532773Samplephoto.png','1742236532774num.png','2025-03-17 18:35:34',NULL,2,NULL,'order_Q7xUQ79IuFKiD2','pay_Q7xUZ0iTQOgJig',1,'c9cef27cf1ea43bfdfd62b7d0a055350f38262f4eccf1d38ca9fac5fb466e447',20,NULL,'for testing sdgsg'),(21,'abc','rushipotdar05@gmail.com','9156034155','2005-12-20','male','Development','','part-time','Kolhapur','Station A','Station A','weekly','1741442079735photo.jpeg.jpeg','1741442079736num.png','2025-03-18 10:03:00',NULL,2,NULL,'order_Q8DI6CNOq71oo8','pay_Q8DIAfEzOiasAi',1,'591a9156e1abec5182065b8d7560461865e43bf10686cb9ca138309c11bb5eb9',6,NULL,'You havent added realtime photo for verification so thats why wew have rejected your pass.'),(22,'as bhaii','abc413865@gmail.com','7156034155','1999-12-02','male','Development','Lecturer','full-time','Kolhapur','Station B','Station C','weekly','1742373759920Samplephoto.png','1742373759921datatype.webp','2025-03-19 08:42:41',NULL,1,'2025-03-26 14:13:21','order_Q8aSO3JOikfaOr','pay_Q8aSWVhViuwdYa',1,'6d24543378ec78c5263e32174609a69196523976f0eba33f668538e7ee16e619',22,'realtimePhoto_1742373761737.png',NULL),(23,'as bhaii 1','abc413865@gmail.com','9156034155','1999-12-02','male','','Lecturer','full-time','Kolhapur','Station B','Station A','weekly','1742374143918Samplephoto.png','1742374143919datatype.webp','2025-03-19 08:49:04',NULL,2,NULL,'order_Q8aZ8IjhnSVDc5','pay_Q8aZEzdbvahnTx',1,'0dd179f9718a1a0079b948f7904d2284731d1c7f2550499f237a60d36c33b968',22,'realtimePhoto_1742374144667.png','for testing'),(24,'RUSHIKESH test','rushipotdar05@gmail.com','9156034155','2005-12-03','male','Development','Lecturer','full-time','Kolhapur','Station B','Station A','daily','1742375310119Samplephoto.png','1742375310119num.png','2025-03-19 09:08:31',NULL,2,NULL,'order_Q8atfkLsCRXKRq','pay_Q8atlBdOlzEtfE',1,'d1ab54ba4a770a22f156fcd296148eae56bfe2fb4dde251195de428ef31fec4e',22,'realtimePhoto_1742375311431.png','abcd'),(25,'Rushi potdar test3','rushipotdar05@gmail.com','9156034155','0001-12-03','male','CSE','Head','full-time','Kolhapur','Station B','Station Y','monthly','1742377450299Photoo.jpg','1742377450300Samplephoto.png','2025-03-19 09:44:10',NULL,1,'2025-04-18 15:18:22','order_Q8bVLERGLGorm3','pay_Q8bVQofiJBOgHk',1,'f4669f49dd2ab9d1d05bde5878659b1c26decc0900a9c84dd6388da4b5bee5ed',22,'realtimePhoto_1742377450892.png',NULL),(26,'RUSHIKESH POTDAR test 4','rushipotdar05@gmail.com','0915603415','2005-12-03','male','Development','Head','part-time','Kolhapur','Station C','Station Y','weekly','1742377528847Photoo.jpg','1742377528848datatype.webp','2025-03-19 09:45:29',NULL,2,NULL,'order_Q8bWiwsvkWtU35','pay_Q8bWtQz3EIkjIr',1,'1abb84823638d34f49c56fe4a409fd491670358c107e0b4e6fdd06fe0990392a',22,'realtimePhoto_1742377529430.png','Realtime photo doesnot match with documents'),(27,'test1','rushipotdar05@gmail.com','9156034155','2006-02-21','male','Development','Developer','full-time','Kolhapur','Kolhapur','Jaysingpur','daily','1742234309744Samplephoto.png','1742234309745num.png','2025-03-21 14:47:40',NULL,1,'2025-03-22 20:18:32','order_Q9TkAep80EgoRc','pay_Q9TkEW0C3GP2cH',1,'8f78aa3d17e607fe07eff3ef09bcebfc5963f3627739ae98a9036004f2164cf8',6,NULL,NULL),(28,'Rushii test10','abc413865@gmail.com','9156034155','2001-07-11','male','Development','Principle','full-time','Kolhapur','Station B','Station Y','daily','1742569854342Samplephoto.png','1742569854342SampleEmpID.jpg','2025-03-21 15:10:54',NULL,1,'2025-03-22 20:46:38','order_Q9U8iQEsB3URYy','pay_Q9U8lshodznCBA',1,'7c9de8acf7c892dfb0ab8fd0f39b0294ec01d396cf64d36381c27aaaf68281f9',22,'realtimePhoto_1742569854640.png',NULL);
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

-- Dump completed on 2025-03-21 22:06:34
