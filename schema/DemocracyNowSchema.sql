-- MySQL dump 10.13  Distrib 8.0.19, for Win64 (x86_64)
--
-- Host: localhost    Database: democracynow_v1
-- ------------------------------------------------------
-- Server version	8.4.11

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
-- Table structure for table `article`
--

DROP TABLE IF EXISTS `article`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `article` (
  `articleID` int NOT NULL AUTO_INCREMENT,
  `episodeID` int DEFAULT NULL,
  `articleURL` varchar(200) DEFAULT NULL,
  `articleTitle` varchar(200) DEFAULT NULL,
  `publishDate` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`articleID`),
  KEY `episodeID` (`episodeID`),
  CONSTRAINT `article_ibfk_1` FOREIGN KEY (`episodeID`) REFERENCES `episode` (`episodeID`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `collection`
--

DROP TABLE IF EXISTS `collection`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `collection` (
  `collectionID` int NOT NULL AUTO_INCREMENT,
  `preservationID` int DEFAULT NULL,
  `storageID` int DEFAULT NULL,
  `collectionDescription` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`collectionID`),
  KEY `preservationID` (`preservationID`),
  KEY `storageID` (`storageID`),
  CONSTRAINT `collection_ibfk_1` FOREIGN KEY (`preservationID`) REFERENCES `preservation_copy` (`preservationID`),
  CONSTRAINT `collection_ibfk_2` FOREIGN KEY (`storageID`) REFERENCES `storage_location` (`storageID`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `contribution`
--

DROP TABLE IF EXISTS `contribution`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contribution` (
  `personID` int NOT NULL,
  `episodeID` int NOT NULL,
  `roleID` int DEFAULT NULL,
  PRIMARY KEY (`personID`,`episodeID`),
  KEY `episodeID` (`episodeID`),
  KEY `roleID` (`roleID`),
  CONSTRAINT `contribution_ibfk_1` FOREIGN KEY (`personID`) REFERENCES `person` (`personID`),
  CONSTRAINT `contribution_ibfk_2` FOREIGN KEY (`episodeID`) REFERENCES `episode` (`episodeID`),
  CONSTRAINT `contribution_ibfk_3` FOREIGN KEY (`roleID`) REFERENCES `work_role` (`roleID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Temporary view structure for view `credits`
--

DROP TABLE IF EXISTS `credits`;
/*!50001 DROP VIEW IF EXISTS `credits`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `credits` AS SELECT 
 1 AS `episodeTitle`,
 1 AS `firstName`,
 1 AS `lastName`,
 1 AS `roleTitle`,
 1 AS `roleDescription`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `department`
--

DROP TABLE IF EXISTS `department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `department` (
  `departmentID` int NOT NULL AUTO_INCREMENT,
  `departmentName` varchar(40) DEFAULT NULL,
  `departmentDescription` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`departmentID`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `employee`
--

DROP TABLE IF EXISTS `employee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee` (
  `personID` int NOT NULL,
  `hireDate` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`personID`),
  CONSTRAINT `employee_ibfk_1` FOREIGN KEY (`personID`) REFERENCES `person` (`personID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `episode`
--

DROP TABLE IF EXISTS `episode`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `episode` (
  `episodeID` int NOT NULL AUTO_INCREMENT,
  `episodeTitle` varchar(40) DEFAULT NULL,
  `broadcastDate` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`episodeID`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `add_timestamp` AFTER INSERT ON `episode` FOR EACH ROW BEGIN
INSERT INTO episode_log (episodeID, update_timestamp)
VALUES (NEW.episodeID, CURRENT_TIMESTAMP);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `episode_asset`
--

DROP TABLE IF EXISTS `episode_asset`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `episode_asset` (
  `episodeID` int NOT NULL AUTO_INCREMENT,
  `collectionID` int DEFAULT NULL,
  `timecodeStart` varchar(10) DEFAULT NULL,
  `timecodeEnd` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`episodeID`),
  KEY `collectionID` (`collectionID`),
  CONSTRAINT `episode_asset_ibfk_1` FOREIGN KEY (`episodeID`) REFERENCES `episode` (`episodeID`),
  CONSTRAINT `episode_asset_ibfk_2` FOREIGN KEY (`collectionID`) REFERENCES `collection` (`collectionID`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `episode_log`
--

DROP TABLE IF EXISTS `episode_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `episode_log` (
  `episodeID` int NOT NULL,
  `update_timestamp` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`episodeID`),
  CONSTRAINT `episode_log_ibfk_1` FOREIGN KEY (`episodeID`) REFERENCES `episode` (`episodeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `episode_subject`
--

DROP TABLE IF EXISTS `episode_subject`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `episode_subject` (
  `episodeID` int NOT NULL,
  `identifierLCSH` varchar(20) NOT NULL,
  PRIMARY KEY (`episodeID`,`identifierLCSH`),
  KEY `identifierLCSH` (`identifierLCSH`),
  CONSTRAINT `episode_subject_ibfk_1` FOREIGN KEY (`episodeID`) REFERENCES `episode` (`episodeID`),
  CONSTRAINT `episode_subject_ibfk_2` FOREIGN KEY (`identifierLCSH`) REFERENCES `subject_heading` (`identifierLCSH`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hardware_type`
--

DROP TABLE IF EXISTS `hardware_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hardware_type` (
  `hardwareID` int NOT NULL AUTO_INCREMENT,
  `maximumSpace` varchar(50) DEFAULT NULL,
  `medium` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`hardwareID`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `location`
--

DROP TABLE IF EXISTS `location`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `location` (
  `locationID` int NOT NULL AUTO_INCREMENT,
  `country` varchar(50) DEFAULT NULL,
  `state_municipality` varchar(50) DEFAULT NULL,
  `City_town` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`locationID`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `person`
--

DROP TABLE IF EXISTS `person`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `person` (
  `personID` int NOT NULL AUTO_INCREMENT,
  `firstName` varchar(40) DEFAULT NULL,
  `lastName` varchar(40) DEFAULT NULL,
  `email` varchar(40) DEFAULT NULL,
  `phoneNumber` varchar(40) DEFAULT NULL,
  PRIMARY KEY (`personID`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `preservation_copy`
--

DROP TABLE IF EXISTS `preservation_copy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `preservation_copy` (
  `preservationID` int NOT NULL AUTO_INCREMENT,
  `hardwareID` int DEFAULT NULL,
  `dateWritten` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`preservationID`),
  KEY `hardwareID` (`hardwareID`),
  CONSTRAINT `preservation_copy_ibfk_1` FOREIGN KEY (`hardwareID`) REFERENCES `hardware_type` (`hardwareID`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `raw_camera_footage`
--

DROP TABLE IF EXISTS `raw_camera_footage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `raw_camera_footage` (
  `rcfFileName` varchar(100) NOT NULL,
  `vendorID` int DEFAULT NULL,
  `locationID` int DEFAULT NULL,
  `collectionID` int DEFAULT NULL,
  `storageID` int DEFAULT NULL,
  `formatPhysical` varchar(50) DEFAULT NULL,
  `formatDigital` varchar(50) DEFAULT NULL,
  `formatDuration` varchar(50) DEFAULT NULL,
  `formatEncoding` varchar(50) DEFAULT NULL,
  `dateFilmed` varchar(10) DEFAULT NULL,
  `footageDescription` varchar(500) DEFAULT NULL,
  `fileSizeKB` int DEFAULT NULL,
  PRIMARY KEY (`rcfFileName`),
  KEY `vendorID` (`vendorID`),
  KEY `locationID` (`locationID`),
  KEY `collectionID` (`collectionID`),
  KEY `storageID` (`storageID`),
  CONSTRAINT `raw_camera_footage_ibfk_1` FOREIGN KEY (`vendorID`) REFERENCES `vendor` (`vendorID`),
  CONSTRAINT `raw_camera_footage_ibfk_2` FOREIGN KEY (`locationID`) REFERENCES `location` (`locationID`),
  CONSTRAINT `raw_camera_footage_ibfk_3` FOREIGN KEY (`collectionID`) REFERENCES `collection` (`collectionID`),
  CONSTRAINT `raw_camera_footage_ibfk_4` FOREIGN KEY (`storageID`) REFERENCES `storage_location` (`storageID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `storage_location`
--

DROP TABLE IF EXISTS `storage_location`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `storage_location` (
  `storageID` int NOT NULL AUTO_INCREMENT,
  `hardwareID` int DEFAULT NULL,
  `storageDescription` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`storageID`),
  KEY `hardwareID` (`hardwareID`),
  CONSTRAINT `storage_location_ibfk_1` FOREIGN KEY (`hardwareID`) REFERENCES `hardware_type` (`hardwareID`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `subject_heading`
--

DROP TABLE IF EXISTS `subject_heading`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `subject_heading` (
  `identifierLCSH` varchar(20) NOT NULL,
  `subjectName` varchar(60) DEFAULT NULL,
  PRIMARY KEY (`identifierLCSH`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `transcript`
--

DROP TABLE IF EXISTS `transcript`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transcript` (
  `transcriptID` int NOT NULL AUTO_INCREMENT,
  `rcfFileName` varchar(50) DEFAULT NULL,
  `storageID` int DEFAULT NULL,
  `transcriptFileName` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`transcriptID`),
  KEY `rcfFileName` (`rcfFileName`),
  KEY `storageID` (`storageID`),
  CONSTRAINT `transcript_ibfk_1` FOREIGN KEY (`rcfFileName`) REFERENCES `raw_camera_footage` (`rcfFileName`),
  CONSTRAINT `transcript_ibfk_2` FOREIGN KEY (`storageID`) REFERENCES `storage_location` (`storageID`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `vendor`
--

DROP TABLE IF EXISTS `vendor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendor` (
  `vendorID` int NOT NULL AUTO_INCREMENT,
  `organizationTitle` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`vendorID`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `work`
--

DROP TABLE IF EXISTS `work`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `work` (
  `personID` int NOT NULL,
  `departmentID` int NOT NULL,
  `roleID` int DEFAULT NULL,
  PRIMARY KEY (`personID`,`departmentID`),
  KEY `departmentID` (`departmentID`),
  KEY `roleID` (`roleID`),
  CONSTRAINT `work_ibfk_1` FOREIGN KEY (`personID`) REFERENCES `person` (`personID`),
  CONSTRAINT `work_ibfk_2` FOREIGN KEY (`departmentID`) REFERENCES `department` (`departmentID`),
  CONSTRAINT `work_ibfk_3` FOREIGN KEY (`roleID`) REFERENCES `work_role` (`roleID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `work_role`
--

DROP TABLE IF EXISTS `work_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `work_role` (
  `roleID` int NOT NULL AUTO_INCREMENT,
  `roleTitle` varchar(40) DEFAULT NULL,
  `roleDescription` varchar(600) DEFAULT NULL,
  PRIMARY KEY (`roleID`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping routines for database 'democracynow_v1'
--

--
-- Final view structure for view `credits`
--

/*!50001 DROP VIEW IF EXISTS `credits`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `credits` AS select `e`.`episodeTitle` AS `episodeTitle`,`p`.`firstName` AS `firstName`,`p`.`lastName` AS `lastName`,`w`.`roleTitle` AS `roleTitle`,`w`.`roleDescription` AS `roleDescription` from (((`contribution` `c` join `episode` `e` on((`e`.`episodeID` = `c`.`episodeID`))) join `person` `p` on((`p`.`personID` = `c`.`personID`))) join `work_role` `w` on((`w`.`roleID` = `c`.`roleID`))) */;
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

-- Dump completed on 2026-12-09 13:54:11
