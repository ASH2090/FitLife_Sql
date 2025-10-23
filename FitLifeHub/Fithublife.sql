CREATE DATABASE  IF NOT EXISTS `fitlifehub` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `fitlifehub`;
-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: fitlifehub
-- ------------------------------------------------------
-- Server version	9.3.0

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
-- Temporary view structure for view `dailymeallog`
--

DROP TABLE IF EXISTS `dailymeallog`;
/*!50001 DROP VIEW IF EXISTS `dailymeallog`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `dailymeallog` AS SELECT 
 1 AS `FullName`,
 1 AS `LogDate`,
 1 AS `MealType`,
 1 AS `FoodItem`,
 1 AS `Calories`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `fitnessgoal`
--

DROP TABLE IF EXISTS `fitnessgoal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fitnessgoal` (
  `GoalID` int NOT NULL AUTO_INCREMENT,
  `MemberID` int DEFAULT NULL,
  `GoalType` varchar(100) DEFAULT NULL,
  `TargetValue` decimal(5,2) DEFAULT NULL,
  `TargetDate` date DEFAULT NULL,
  PRIMARY KEY (`GoalID`),
  KEY `MemberID` (`MemberID`),
  CONSTRAINT `fitnessgoal_ibfk_1` FOREIGN KEY (`MemberID`) REFERENCES `member` (`MemberID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fitnessgoal`
--

LOCK TABLES `fitnessgoal` WRITE;
/*!40000 ALTER TABLE `fitnessgoal` DISABLE KEYS */;
INSERT INTO `fitnessgoal` VALUES (1,1,'Lose Weight',10.00,'2025-09-01'),(2,2,'Gain Muscle',5.00,'2025-09-15');
/*!40000 ALTER TABLE `fitnessgoal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mealdetails`
--

DROP TABLE IF EXISTS `mealdetails`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mealdetails` (
  `MealID` int NOT NULL AUTO_INCREMENT,
  `LogID` int DEFAULT NULL,
  `MealType` varchar(50) DEFAULT NULL,
  `FoodItem` varchar(100) DEFAULT NULL,
  `Calories` int DEFAULT NULL,
  PRIMARY KEY (`MealID`),
  KEY `LogID` (`LogID`),
  CONSTRAINT `mealdetails_ibfk_1` FOREIGN KEY (`LogID`) REFERENCES `nutritionlog` (`LogID`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mealdetails`
--

LOCK TABLES `mealdetails` WRITE;
/*!40000 ALTER TABLE `mealdetails` DISABLE KEYS */;
INSERT INTO `mealdetails` VALUES (1,1,'Breakfast','Oatmeal',300),(2,1,'Lunch','Grilled Chicken Salad',450),(3,2,'Breakfast','Egg Whites',200),(4,2,'Dinner','Steak and Veggies',700);
/*!40000 ALTER TABLE `mealdetails` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `member`
--

DROP TABLE IF EXISTS `member`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `member` (
  `MemberID` int NOT NULL AUTO_INCREMENT,
  `FullName` varchar(100) NOT NULL,
  `DateOfBirth` date NOT NULL,
  `Email` varchar(100) NOT NULL,
  `JoinDate` date DEFAULT NULL,
  PRIMARY KEY (`MemberID`),
  UNIQUE KEY `Email` (`Email`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `member`
--

LOCK TABLES `member` WRITE;
/*!40000 ALTER TABLE `member` DISABLE KEYS */;
INSERT INTO `member` VALUES (1,'Alice Johnson','1990-05-12','alice@example.com','2025-07-11'),(2,'Bob Smith','1985-10-21','bob@example.com','2025-07-11'),(3,'Emily Carter','1992-03-12','emily@example.com','2025-07-11'),(4,'Test User','1995-02-20','testuser@example.com','2025-07-11');
/*!40000 ALTER TABLE `member` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `memberprogresssummary`
--

DROP TABLE IF EXISTS `memberprogresssummary`;
/*!50001 DROP VIEW IF EXISTS `memberprogresssummary`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `memberprogresssummary` AS SELECT 
 1 AS `FullName`,
 1 AS `DateRecorded`,
 1 AS `Weight`,
 1 AS `BodyFatPercentage`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `nutritionlog`
--

DROP TABLE IF EXISTS `nutritionlog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nutritionlog` (
  `LogID` int NOT NULL AUTO_INCREMENT,
  `MemberID` int DEFAULT NULL,
  `LogDate` date DEFAULT NULL,
  PRIMARY KEY (`LogID`),
  KEY `MemberID` (`MemberID`),
  CONSTRAINT `nutritionlog_ibfk_1` FOREIGN KEY (`MemberID`) REFERENCES `member` (`MemberID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nutritionlog`
--

LOCK TABLES `nutritionlog` WRITE;
/*!40000 ALTER TABLE `nutritionlog` DISABLE KEYS */;
INSERT INTO `nutritionlog` VALUES (1,1,'2025-07-10'),(2,2,'2025-07-10');
/*!40000 ALTER TABLE `nutritionlog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `progressmeasurement`
--

DROP TABLE IF EXISTS `progressmeasurement`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `progressmeasurement` (
  `MeasurementID` int NOT NULL AUTO_INCREMENT,
  `MemberID` int DEFAULT NULL,
  `DateRecorded` date DEFAULT NULL,
  `Weight` decimal(5,2) DEFAULT NULL,
  `BodyFatPercentage` decimal(5,2) DEFAULT NULL,
  PRIMARY KEY (`MeasurementID`),
  KEY `MemberID` (`MemberID`),
  CONSTRAINT `progressmeasurement_ibfk_1` FOREIGN KEY (`MemberID`) REFERENCES `member` (`MemberID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `progressmeasurement`
--

LOCK TABLES `progressmeasurement` WRITE;
/*!40000 ALTER TABLE `progressmeasurement` DISABLE KEYS */;
INSERT INTO `progressmeasurement` VALUES (1,1,'2025-07-10',70.50,22.50),(2,2,'2025-07-10',75.00,18.00);
/*!40000 ALTER TABLE `progressmeasurement` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `trainer`
--

DROP TABLE IF EXISTS `trainer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trainer` (
  `TrainerID` int NOT NULL AUTO_INCREMENT,
  `FullName` varchar(100) NOT NULL,
  `Experience` int DEFAULT NULL,
  `Certifications` text,
  `Availability` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`TrainerID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `trainer`
--

LOCK TABLES `trainer` WRITE;
/*!40000 ALTER TABLE `trainer` DISABLE KEYS */;
INSERT INTO `trainer` VALUES (1,'David Lee',5,'ACE Certified','Morning'),(2,'Nina Brown',3,'NASM Certified','Evening');
/*!40000 ALTER TABLE `trainer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `workoutplan`
--

DROP TABLE IF EXISTS `workoutplan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `workoutplan` (
  `PlanID` int NOT NULL AUTO_INCREMENT,
  `MemberID` int DEFAULT NULL,
  `TrainerID` int DEFAULT NULL,
  `PlanName` varchar(100) DEFAULT NULL,
  `StartDate` date DEFAULT NULL,
  PRIMARY KEY (`PlanID`),
  KEY `MemberID` (`MemberID`),
  KEY `TrainerID` (`TrainerID`),
  CONSTRAINT `workoutplan_ibfk_1` FOREIGN KEY (`MemberID`) REFERENCES `member` (`MemberID`),
  CONSTRAINT `workoutplan_ibfk_2` FOREIGN KEY (`TrainerID`) REFERENCES `trainer` (`TrainerID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `workoutplan`
--

LOCK TABLES `workoutplan` WRITE;
/*!40000 ALTER TABLE `workoutplan` DISABLE KEYS */;
INSERT INTO `workoutplan` VALUES (1,1,1,'Weight Loss Plan','2025-07-01'),(2,2,2,'Muscle Gain Plan','2025-07-05');
/*!40000 ALTER TABLE `workoutplan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `dailymeallog`
--

/*!50001 DROP VIEW IF EXISTS `dailymeallog`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `dailymeallog` AS select `m`.`FullName` AS `FullName`,`nl`.`LogDate` AS `LogDate`,`md`.`MealType` AS `MealType`,`md`.`FoodItem` AS `FoodItem`,`md`.`Calories` AS `Calories` from ((`member` `m` join `nutritionlog` `nl` on((`m`.`MemberID` = `nl`.`MemberID`))) join `mealdetails` `md` on((`nl`.`LogID` = `md`.`LogID`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `memberprogresssummary`
--

/*!50001 DROP VIEW IF EXISTS `memberprogresssummary`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `memberprogresssummary` AS select `m`.`FullName` AS `FullName`,`pm`.`DateRecorded` AS `DateRecorded`,`pm`.`Weight` AS `Weight`,`pm`.`BodyFatPercentage` AS `BodyFatPercentage` from (`member` `m` join `progressmeasurement` `pm` on((`m`.`MemberID` = `pm`.`MemberID`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-02 23:38:08
