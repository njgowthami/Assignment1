-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: cric_buzz
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `allrounder_stats`
--

DROP TABLE IF EXISTS `allrounder_stats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `allrounder_stats` (
  `player_id` int NOT NULL AUTO_INCREMENT,
  `player_name` varchar(100) DEFAULT NULL,
  `format` varchar(10) DEFAULT NULL,
  `runs` int DEFAULT NULL,
  `wickets` int DEFAULT NULL,
  PRIMARY KEY (`player_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `allrounder_stats`
--

LOCK TABLES `allrounder_stats` WRITE;
/*!40000 ALTER TABLE `allrounder_stats` DISABLE KEYS */;
INSERT INTO `allrounder_stats` VALUES (1,'Shakib Al Hasan','ODI',7570,320),(2,'Sanath Jayasuriya','ODI',13430,300),(3,'Jacques Kallis','ODI',11579,273),(4,'Hardik Pandya','ODI',1800,86),(5,'Ben Stokes','ODI',3200,74),(6,'Jacques Kallis','Test',13289,292),(7,'Shakib Al Hasan','Test',4600,246),(8,'Ravindra Jadeja','Test',3200,280),(9,'Ben Stokes','Test',6000,197),(10,'Kapil Dev','Test',5248,434),(11,'Shakib Al Hasan','T20I',2551,149),(12,'Mohammad Nabi','T20I',2400,104),(13,'Sikandar Raza','T20I',2800,100),(14,'Hardik Pandya','T20I',1900,100),(15,'Glenn Maxwell','T20I',2500,60);
/*!40000 ALTER TABLE `allrounder_stats` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `batting_innings`
--

DROP TABLE IF EXISTS `batting_innings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `batting_innings` (
  `innings_id` int NOT NULL AUTO_INCREMENT,
  `player_name` varchar(100) DEFAULT NULL,
  `match_date` date DEFAULT NULL,
  `opponent` varchar(100) DEFAULT NULL,
  `format` varchar(10) DEFAULT NULL,
  `runs` int DEFAULT NULL,
  `balls_faced` int DEFAULT NULL,
  PRIMARY KEY (`innings_id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `batting_innings`
--

LOCK TABLES `batting_innings` WRITE;
/*!40000 ALTER TABLE `batting_innings` DISABLE KEYS */;
INSERT INTO `batting_innings` VALUES (1,'Virat Kohli','2022-01-19','South Africa','ODI',65,73),(2,'Virat Kohli','2022-08-28','Pakistan','T20I',35,34),(3,'Virat Kohli','2022-10-23','Pakistan','T20I',82,53),(4,'Virat Kohli','2023-01-15','Sri Lanka','ODI',113,87),(5,'Virat Kohli','2023-11-15','New Zealand','ODI',117,113),(6,'Virat Kohli','2024-01-03','South Africa','Test',76,121),(7,'Rohit Sharma','2022-03-27','Sri Lanka','Test',46,78),(8,'Rohit Sharma','2022-09-20','Australia','T20I',72,41),(9,'Rohit Sharma','2023-10-08','Australia','ODI',86,63),(10,'Rohit Sharma','2023-11-19','Australia','ODI',47,31),(11,'Rohit Sharma','2024-03-07','England','Test',103,162),(12,'Rohit Sharma','2024-06-09','Pakistan','T20I',52,41),(13,'Shubman Gill','2022-12-14','Bangladesh','Test',110,152),(14,'Shubman Gill','2023-01-18','New Zealand','ODI',208,149),(15,'Shubman Gill','2023-09-24','Australia','ODI',104,97),(16,'Shubman Gill','2024-02-05','England','Test',91,151),(17,'Shubman Gill','2024-06-15','Afghanistan','ODI',128,116),(18,'Shubman Gill','2024-11-20','South Africa','ODI',84,79),(19,'Joe Root','2022-06-15','New Zealand','Test',115,170),(20,'Joe Root','2022-07-12','India','ODI',72,68),(21,'Joe Root','2023-02-18','New Zealand','Test',95,149),(22,'Joe Root','2023-09-12','Ireland','ODI',68,64),(23,'Joe Root','2024-03-10','India','Test',122,199),(24,'Joe Root','2024-09-21','Australia','ODI',74,81),(25,'Babar Azam','2022-04-02','Australia','ODI',114,111),(26,'Babar Azam','2022-09-07','Afghanistan','T20I',66,48),(27,'Babar Azam','2023-05-05','New Zealand','ODI',107,117),(28,'Babar Azam','2023-12-29','Australia','Test',41,96),(29,'Babar Azam','2024-01-14','New Zealand','T20I',57,35),(30,'Babar Azam','2024-08-18','Bangladesh','Test',81,143);
/*!40000 ALTER TABLE `batting_innings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `batting_partnerships`
--

DROP TABLE IF EXISTS `batting_partnerships`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `batting_partnerships` (
  `partnership_id` int NOT NULL AUTO_INCREMENT,
  `match_date` date DEFAULT NULL,
  `format` enum('Test','ODI','T20I') DEFAULT NULL,
  `team_name` varchar(50) DEFAULT NULL,
  `player1` varchar(100) DEFAULT NULL,
  `batting_position1` int DEFAULT NULL,
  `player2` varchar(100) DEFAULT NULL,
  `batting_position2` int DEFAULT NULL,
  `partnership_runs` int DEFAULT NULL,
  PRIMARY KEY (`partnership_id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `batting_partnerships`
--

LOCK TABLES `batting_partnerships` WRITE;
/*!40000 ALTER TABLE `batting_partnerships` DISABLE KEYS */;
INSERT INTO `batting_partnerships` VALUES (1,'2024-01-18','ODI','India','Rohit Sharma',1,'Shubman Gill',2,143),(2,'2024-02-11','ODI','India','Rohit Sharma',1,'Shubman Gill',2,62),(3,'2024-03-15','ODI','India','Rohit Sharma',1,'Shubman Gill',2,118),(4,'2024-05-22','ODI','India','Rohit Sharma',1,'Shubman Gill',2,35),(5,'2024-08-18','ODI','India','Rohit Sharma',1,'Shubman Gill',2,97),(6,'2024-11-12','ODI','India','Rohit Sharma',1,'Shubman Gill',2,165),(7,'2024-01-22','ODI','India','Virat Kohli',3,'KL Rahul',4,121),(8,'2024-02-25','ODI','India','Virat Kohli',3,'KL Rahul',4,74),(9,'2024-04-18','ODI','India','Virat Kohli',3,'KL Rahul',4,56),(10,'2024-06-15','ODI','India','Virat Kohli',3,'KL Rahul',4,82),(11,'2024-09-05','ODI','India','Virat Kohli',3,'KL Rahul',4,44),(12,'2024-12-08','ODI','India','Virat Kohli',3,'KL Rahul',4,136),(13,'2024-01-10','Test','England','Zak Crawley',1,'Ben Duckett',2,83),(14,'2024-02-18','Test','England','Zak Crawley',1,'Ben Duckett',2,172),(15,'2024-03-20','Test','England','Zak Crawley',1,'Ben Duckett',2,59),(16,'2024-05-11','Test','England','Zak Crawley',1,'Ben Duckett',2,65),(17,'2024-07-30','Test','England','Zak Crawley',1,'Ben Duckett',2,102),(18,'2024-09-12','Test','England','Zak Crawley',1,'Ben Duckett',2,39);
/*!40000 ALTER TABLE `batting_partnerships` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `batting_performance`
--

DROP TABLE IF EXISTS `batting_performance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `batting_performance` (
  `performance_id` int NOT NULL AUTO_INCREMENT,
  `match_id` int DEFAULT NULL,
  `player_name` varchar(100) DEFAULT NULL,
  `team_name` varchar(100) DEFAULT NULL,
  `runs` int DEFAULT NULL,
  PRIMARY KEY (`performance_id`),
  KEY `match_id` (`match_id`),
  CONSTRAINT `batting_performance_ibfk_1` FOREIGN KEY (`match_id`) REFERENCES `cricket_matches` (`match_id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `batting_performance`
--

LOCK TABLES `batting_performance` WRITE;
/*!40000 ALTER TABLE `batting_performance` DISABLE KEYS */;
INSERT INTO `batting_performance` VALUES (1,1,'Virat Kohli','India',96),(2,1,'Shubman Gill','India',82),(3,1,'Rohit Sharma','India',61),(4,1,'Steve Smith','Australia',74),(5,1,'Marnus Labuschagne','Australia',55),(6,2,'Virat Kohli','India',87),(7,2,'KL Rahul','India',64),(8,2,'Joe Root','England',92),(9,2,'Jos Buttler','England',71),(10,3,'David Warner','Australia',105),(11,3,'Travis Head','Australia',63),(12,3,'Aiden Markram','South Africa',79),(13,3,'Heinrich Klaasen','South Africa',54),(14,4,'Babar Azam','Pakistan',91),(15,4,'Mohammad Rizwan','Pakistan',64),(16,4,'Kane Williamson','New Zealand',88),(17,4,'Daryl Mitchell','New Zealand',70),(18,5,'Virat Kohli','India',112),(19,5,'Rohit Sharma','India',58),(20,5,'Babar Azam','Pakistan',82),(21,5,'Mohammad Rizwan','Pakistan',67),(22,6,'Steve Smith','Australia',110),(23,6,'Travis Head','Australia',75),(24,6,'Joe Root','England',48);
/*!40000 ALTER TABLE `batting_performance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `batting_scorecard`
--

DROP TABLE IF EXISTS `batting_scorecard`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `batting_scorecard` (
  `innings_id` int NOT NULL,
  `batting_position` int NOT NULL,
  `player_name` varchar(100) DEFAULT NULL,
  `team_name` varchar(100) DEFAULT NULL,
  `runs` int DEFAULT NULL,
  PRIMARY KEY (`innings_id`,`batting_position`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `batting_scorecard`
--

LOCK TABLES `batting_scorecard` WRITE;
/*!40000 ALTER TABLE `batting_scorecard` DISABLE KEYS */;
INSERT INTO `batting_scorecard` VALUES (1,1,'Shubman Gill','India',128),(1,2,'Ishan Kishan','India',96),(1,3,'Virat Kohli','India',54),(1,4,'KL Rahul','India',18),(1,5,'Hardik Pandya','India',35),(1,6,'Ravindra Jadeja','India',12),(2,1,'David Warner','Australia',84),(2,2,'Travis Head','Australia',71),(2,3,'Steve Smith','Australia',45),(2,4,'Marnus Labuschagne','Australia',63),(2,5,'Glenn Maxwell','Australia',52),(3,1,'Ben Duckett','England',66),(3,2,'Zak Crawley','England',48),(3,3,'Joe Root','England',102),(3,4,'Harry Brook','England',95),(3,5,'Ben Stokes','England',41),(4,1,'Quinton de Kock','South Africa',115),(4,2,'Reeza Hendricks','South Africa',34),(4,3,'Aiden Markram','South Africa',82),(4,4,'Heinrich Klaasen','South Africa',57);
/*!40000 ALTER TABLE `batting_scorecard` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `batting_scores_top3_with_format`
--

DROP TABLE IF EXISTS `batting_scores_top3_with_format`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `batting_scores_top3_with_format` (
  `player_name` varchar(100) DEFAULT NULL,
  `format` varchar(10) DEFAULT NULL,
  `runs` int DEFAULT NULL,
  `balls` int DEFAULT NULL,
  `opposition` varchar(100) DEFAULT NULL,
  `match_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `batting_scores_top3_with_format`
--

LOCK TABLES `batting_scores_top3_with_format` WRITE;
/*!40000 ALTER TABLE `batting_scores_top3_with_format` DISABLE KEYS */;
INSERT INTO `batting_scores_top3_with_format` VALUES ('Brian Lara','Test',400,582,'England','2004-04-12'),('Matthew Hayden','Test',380,437,'Zimbabwe','2003-10-09'),('Mahela Jayawardene','Test',374,572,'South Africa','2006-07-27'),('Rohit Sharma','ODI',264,173,'Sri Lanka','2014-11-13'),('Martin Guptill','ODI',237,163,'West Indies','2015-03-21'),('Virender Sehwag','ODI',219,149,'West Indies','2011-12-08'),('Aaron Finch','T20I',172,76,'Zimbabwe','2018-07-03'),('Hazratullah Zazai','T20I',162,62,'Ireland','2019-02-23'),('Deepak Hooda','T20I',104,57,'Ireland','2022-06-28');
/*!40000 ALTER TABLE `batting_scores_top3_with_format` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bowling_performance`
--

DROP TABLE IF EXISTS `bowling_performance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bowling_performance` (
  `performance_id` int NOT NULL AUTO_INCREMENT,
  `player_name` varchar(100) DEFAULT NULL,
  `venue_name` varchar(150) DEFAULT NULL,
  `match_date` date DEFAULT NULL,
  `overs` decimal(3,1) DEFAULT NULL,
  `runs_conceded` int DEFAULT NULL,
  `wickets` int DEFAULT NULL,
  PRIMARY KEY (`performance_id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bowling_performance`
--

LOCK TABLES `bowling_performance` WRITE;
/*!40000 ALTER TABLE `bowling_performance` DISABLE KEYS */;
INSERT INTO `bowling_performance` VALUES (1,'Jasprit Bumrah','Narendra Modi Stadium','2025-01-15',10.0,38,4),(2,'Jasprit Bumrah','Narendra Modi Stadium','2025-03-20',10.0,42,3),(3,'Jasprit Bumrah','Narendra Modi Stadium','2025-06-05',9.0,35,5),(4,'Mohammed Siraj','Narendra Modi Stadium','2025-01-15',10.0,45,2),(5,'Mohammed Siraj','Narendra Modi Stadium','2025-03-20',9.0,48,3),(6,'Mohammed Siraj','Narendra Modi Stadium','2025-06-05',10.0,41,2),(7,'Mitchell Starc','Melbourne Cricket Ground','2025-02-10',10.0,44,4),(8,'Mitchell Starc','Melbourne Cricket Ground','2025-04-12',10.0,39,5),(9,'Mitchell Starc','Melbourne Cricket Ground','2025-05-18',10.0,46,2),(10,'Pat Cummins','Melbourne Cricket Ground','2025-02-10',10.0,40,3),(11,'Pat Cummins','Melbourne Cricket Ground','2025-04-12',10.0,36,4),(12,'Pat Cummins','Melbourne Cricket Ground','2025-05-18',9.0,37,3),(13,'Shaheen Afridi','Gaddafi Stadium','2025-01-05',10.0,41,4),(14,'Shaheen Afridi','Gaddafi Stadium','2025-02-18',10.0,35,3),(15,'Shaheen Afridi','Gaddafi Stadium','2025-05-01',10.0,38,5),(16,'Trent Boult','Basin Reserve','2025-01-20',10.0,43,4),(17,'Trent Boult','Basin Reserve','2025-03-15',10.0,47,2),(18,'Trent Boult','Basin Reserve','2025-06-01',10.0,39,3);
/*!40000 ALTER TABLE `bowling_performance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `completed_matches`
--

DROP TABLE IF EXISTS `completed_matches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `completed_matches` (
  `match_id` int NOT NULL AUTO_INCREMENT,
  `match_description` varchar(255) DEFAULT NULL,
  `team1` varchar(100) DEFAULT NULL,
  `team2` varchar(100) DEFAULT NULL,
  `winner` varchar(100) DEFAULT NULL,
  `victory_margin` varchar(50) DEFAULT NULL,
  `victory_type` varchar(20) DEFAULT NULL,
  `venue` varchar(150) DEFAULT NULL,
  `match_date` date DEFAULT NULL,
  PRIMARY KEY (`match_id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `completed_matches`
--

LOCK TABLES `completed_matches` WRITE;
/*!40000 ALTER TABLE `completed_matches` DISABLE KEYS */;
INSERT INTO `completed_matches` VALUES (1,'India vs Afghanistan 3rd ODI','India','Afghanistan','India','9 wickets','Wickets','MA Chidambaram Stadium, Chennai','2026-06-18'),(2,'India vs Afghanistan 2nd ODI','India','Afghanistan','India','170 runs','Runs','Ekana Stadium, Lucknow','2026-06-15'),(3,'India vs Afghanistan 1st ODI','India','Afghanistan','India','6 wickets','Wickets','Narendra Modi Stadium, Ahmedabad','2026-06-12'),(4,'Australia vs Bangladesh ODI','Australia','Bangladesh','Australia','1 wicket','Wickets','Shere Bangla Stadium, Dhaka','2026-06-10'),(5,'England vs New Zealand 2nd Test','England','New Zealand','New Zealand','6 wickets','Wickets','The Oval, London','2026-06-21'),(6,'West Indies vs Sri Lanka 3rd T20I','West Indies','Sri Lanka','West Indies','5 wickets','Wickets','Sabina Park, Kingston','2026-06-19'),(7,'Sri Lanka A vs India A Final','Sri Lanka A','India A','Sri Lanka A','Super Over','Tied','Rangiri Dambulla Stadium, Dambulla','2026-06-15'),(8,'England Women vs Scotland Women','England Women','Scotland Women','England Women','38 runs','Runs','Venue Unknown','2026-06-20'),(9,'Australia Women vs Netherlands Women','Australia Women','Netherlands Women','Australia Women','98 runs','Runs','Venue Unknown','2026-06-20'),(10,'Rwanda Women vs Nigeria Women','Rwanda Women','Nigeria Women','Rwanda Women','11 runs','Runs','Gahanga Stadium, Kigali','2026-06-19'),(11,'Brazil Women vs Malawi Women','Brazil Women','Malawi Women','Brazil Women','11 runs','Runs','Gahanga Stadium, Kigali','2026-06-18'),(12,'England vs New Zealand 1st Test','England','New Zealand','England','115 runs','Runs','Trent Bridge, Nottingham','2026-06-15'),(13,'Australia vs West Indies T20I','Australia','West Indies','Australia','6 wickets','Wickets','Melbourne Cricket Ground, Melbourne','2026-06-14'),(14,'Pakistan vs South Africa ODI','Pakistan','South Africa','Pakistan','22 runs','Runs','Lahore Stadium, Lahore','2026-06-13'),(15,'India Women vs South Africa Women','India Women','South Africa Women','India Women','7 wickets','Wickets','Bengaluru Stadium, Bengaluru','2026-06-18'),(16,'New Zealand vs England Warm-up','New Zealand','England','New Zealand','3 wickets','Wickets','Hamilton Ground, Hamilton','2026-06-12'),(17,'Sri Lanka vs Bangladesh ODI','Sri Lanka','Bangladesh','Sri Lanka','5 wickets','Wickets','Colombo Stadium, Colombo','2026-06-11'),(18,'Afghanistan vs Ireland ODI','Afghanistan','Ireland','Afghanistan','4 wickets','Wickets','Abu Dhabi Stadium, Abu Dhabi','2026-06-09'),(19,'South Africa vs West Indies ODI','South Africa','West Indies','South Africa','55 runs','Runs','Cape Town Stadium, Cape Town','2026-06-08'),(20,'India A vs Sri Lanka A 4th Match','India A','Sri Lanka A','Sri Lanka A','2 wickets','Wickets','Dambulla Stadium, Dambulla','2026-06-15');
/*!40000 ALTER TABLE `completed_matches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cricket_matches`
--

DROP TABLE IF EXISTS `cricket_matches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cricket_matches` (
  `match_id` int NOT NULL,
  `match_description` varchar(200) DEFAULT NULL,
  `team1` varchar(100) DEFAULT NULL,
  `team2` varchar(100) DEFAULT NULL,
  `winner` varchar(100) DEFAULT NULL,
  `victory_margin` int DEFAULT NULL,
  `victory_type` varchar(20) DEFAULT NULL,
  `match_date` date DEFAULT NULL,
  PRIMARY KEY (`match_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cricket_matches`
--

LOCK TABLES `cricket_matches` WRITE;
/*!40000 ALTER TABLE `cricket_matches` DISABLE KEYS */;
INSERT INTO `cricket_matches` VALUES (1,'India vs Australia ODI','India','Australia','India',18,'Runs','2025-11-12'),(2,'India vs England ODI','India','England','England',3,'Wickets','2025-10-25'),(3,'Australia vs South Africa ODI','Australia','South Africa','Australia',42,'Runs','2025-09-15'),(4,'Pakistan vs New Zealand ODI','Pakistan','New Zealand','New Zealand',2,'Wickets','2025-08-21'),(5,'India vs Pakistan ODI','India','Pakistan','India',6,'Wickets','2025-07-18'),(6,'England vs Australia ODI','England','Australia','Australia',65,'Runs','2025-06-11');
/*!40000 ALTER TABLE `cricket_matches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cricket_series_2024`
--

DROP TABLE IF EXISTS `cricket_series_2024`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cricket_series_2024` (
  `series_id` int NOT NULL AUTO_INCREMENT,
  `series_name` varchar(255) DEFAULT NULL,
  `format` varchar(20) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `host_country` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`series_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cricket_series_2024`
--

LOCK TABLES `cricket_series_2024` WRITE;
/*!40000 ALTER TABLE `cricket_series_2024` DISABLE KEYS */;
INSERT INTO `cricket_series_2024` VALUES (1,'ICC Men’s T20 World Cup 2024','T20','2024-06-01','2024-06-29','West Indies & USA'),(2,'IPL 2024','T20','2024-03-22','2024-05-26','India'),(3,'India tour of South Africa 2024','All-format','2024-12-10','2025-01-07','South Africa'),(4,'Australia tour of New Zealand 2024','Test','2024-02-29','2024-03-12','New Zealand'),(5,'England tour of India 2024','Test','2024-01-25','2024-03-11','India'),(6,'Pakistan Super League 2024','T20','2024-02-17','2024-03-18','Pakistan'),(7,'Sri Lanka Premier League 2024','T20','2024-07-01','2024-07-21','Sri Lanka'),(8,'Bangladesh tour of Sri Lanka 2024','ODI','2024-03-15','2024-04-05','Sri Lanka'),(9,'West Indies tour of England 2024','Test','2024-07-10','2024-07-30','England'),(10,'Asia Cup Qualifier 2024','ODI','2024-08-15','2024-09-10','UAE');
/*!40000 ALTER TABLE `cricket_series_2024` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cricket_venues`
--

DROP TABLE IF EXISTS `cricket_venues`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cricket_venues` (
  `venue_id` int NOT NULL AUTO_INCREMENT,
  `venue_name` varchar(150) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `country` varchar(100) DEFAULT NULL,
  `seating_capacity` int DEFAULT NULL,
  PRIMARY KEY (`venue_id`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cricket_venues`
--

LOCK TABLES `cricket_venues` WRITE;
/*!40000 ALTER TABLE `cricket_venues` DISABLE KEYS */;
INSERT INTO `cricket_venues` VALUES (41,'Narendra Modi Stadium','Ahmedabad','India',132000),(42,'Eden Gardens','Kolkata','India',68000),(43,'Shaheed Veer Narayan Singh Stadium','Raipur','India',65000),(44,'Rajiv Gandhi International Stadium','Hyderabad','India',55000),(45,'Greenfield International Stadium','Thiruvananthapuram','India',55000),(46,'MA Chidambaram Stadium','Chennai','India',50000),(47,'Ekana Cricket Stadium','Lucknow','India',50000),(48,'JSCA International Stadium','Ranchi','India',50000),(49,'Brabourne Stadium','Mumbai','India',20000),(50,'HPCA Stadium','Dharamsala','India',23000),(51,'Wankhede Stadium','Mumbai','India',33108),(52,'M Chinnaswamy Stadium','Bengaluru','India',32000),(53,'Sawai Mansingh Stadium','Jaipur','India',30000),(54,'Holkar Stadium','Indore','India',30000),(55,'Arun Jaitley Stadium','Delhi','India',41820),(56,'Barabati Stadium','Cuttack','India',45000),(57,'DY Patil Stadium','Navi Mumbai','India',55000),(58,'Gaddafi Stadium','Lahore','Pakistan',27000),(59,'R. Premadasa Stadium','Colombo','Sri Lanka',35000),(60,'The Oval','London','England',27500);
/*!40000 ALTER TABLE `cricket_venues` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `head_to_head_matches`
--

DROP TABLE IF EXISTS `head_to_head_matches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `head_to_head_matches` (
  `match_id` int NOT NULL AUTO_INCREMENT,
  `match_date` date DEFAULT NULL,
  `venue` varchar(100) DEFAULT NULL,
  `team1` varchar(50) DEFAULT NULL,
  `team2` varchar(50) DEFAULT NULL,
  `batting_first_team` varchar(50) DEFAULT NULL,
  `toss_winner` varchar(50) DEFAULT NULL,
  `toss_decision` enum('Bat','Bowl') DEFAULT NULL,
  `winner` varchar(50) DEFAULT NULL,
  `victory_type` enum('Runs','Wickets') DEFAULT NULL,
  `victory_margin` int DEFAULT NULL,
  PRIMARY KEY (`match_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `head_to_head_matches`
--

LOCK TABLES `head_to_head_matches` WRITE;
/*!40000 ALTER TABLE `head_to_head_matches` DISABLE KEYS */;
INSERT INTO `head_to_head_matches` VALUES (1,'2023-03-17','Wankhede Stadium','India','Australia','Australia','India','Bowl','India','Wickets',5),(2,'2023-03-19','ACA-VDCA Stadium','India','Australia','India','Australia','Bowl','Australia','Wickets',10),(3,'2023-03-22','MA Chidambaram Stadium','India','Australia','Australia','Australia','Bat','Australia','Runs',21),(4,'2023-09-22','Mohali Stadium','India','Australia','Australia','India','Bowl','India','Wickets',5),(5,'2023-09-24','Holkar Stadium','India','Australia','India','Australia','Bowl','India','Runs',99),(6,'2023-09-27','Rajkot Stadium','India','Australia','Australia','Australia','Bat','Australia','Runs',66),(7,'2024-02-10','Lord\'s','England','New Zealand','England','England','Bat','England','Runs',45),(8,'2024-02-13','The Oval','England','New Zealand','New Zealand','England','Bowl','New Zealand','Wickets',4),(9,'2024-02-16','Headingley','England','New Zealand','England','New Zealand','Bowl','England','Runs',35),(10,'2024-02-19','Old Trafford','England','New Zealand','New Zealand','New Zealand','Bat','New Zealand','Runs',18),(11,'2024-02-22','Edgbaston','England','New Zealand','England','England','Bat','England','Runs',52),(12,'2024-02-25','Trent Bridge','England','New Zealand','New Zealand','England','Bowl','England','Wickets',6);
/*!40000 ALTER TABLE `head_to_head_matches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ind_players`
--

DROP TABLE IF EXISTS `ind_players`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ind_players` (
  `pid` int DEFAULT NULL,
  `name` varchar(40) DEFAULT NULL,
  `role` varchar(20) DEFAULT NULL,
  `bat_style` varchar(30) DEFAULT NULL,
  `bowl_style` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ind_players`
--

LOCK TABLES `ind_players` WRITE;
/*!40000 ALTER TABLE `ind_players` DISABLE KEYS */;
INSERT INTO `ind_players` VALUES (1413,'Virat Kohli','Batsmen','Right-hand bat','Right-arm medium'),(576,'Rohit Sharma','Batsmen','Right-hand bat','Right-arm offbreak'),(1446,'Shikhar Dhawan','Batsmen','Left-hand bat','Right-arm offbreak'),(11808,'Shubman Gill','Batsmen','Right-hand bat','Right-arm offbreak'),(9428,'Shreyas Iyer','Batsmen','Right-hand bat','Right-arm offbreak'),(1836,'Manish Pandey','Batsmen','Right-hand bat','Right-arm medium'),(2195,'Mayank Agarwal','Batsmen','Right-arm bat',''),(12094,'Prithvi Shaw','Batsmen','Right-hand bat','Right-arm offbreak'),(1448,'Cheteshwar Pujara','Batsmen','Right-hand bat','Right-arm legbreak'),(1447,'Ajinkya Rahane','Batsmen','Right-hand bat','Right-arm medium'),(9647,'Hardik Pandya','All Rounder','Right-hand bat','Right-arm fast medium'),(8424,'Hanuma Vihari','All Rounder','Right-hand bat','Right-arm offbreak'),(587,'Ravindra Jadeja','All Rounder','Left-hand bat','Left-arm orthodox'),(1593,'Ravichandran Ashwin','All Rounder','Right-hand bat','Right-arm offbreak'),(8733,'KL Rahul','Wicket Keeper','Right-hand bat',''),(8271,'Sanju Samson','Wicket Keeper','Right-hand bat',''),(1465,'Wriddhiman Saha','Wicket Keeper','Right-hand bat',''),(10744,'Rishabh Pant','Wicket Keeper','Left-hand bat',''),(8292,'Kuldeep Yadav','Bowler','Left-hand bat','Left-arm chinaman'),(7910,'Yuzvendra Chahal','Bowler','Right-hand bat','Right-arm legbreak'),(9311,'Jasprit Bumrah','Bowler','Right-hand bat','Right-arm fast'),(9715,'Navdeep Saini','Bowler','Right-hand bat','Right-arm fast'),(8683,'Shardul Thakur','Bowler','Right-hand bat','Right-arm fast-medium'),(1858,'Umesh Yadav','Bowler','Right-hand bat','Right-arm fast'),(10808,'Mohammed Siraj','Bowler','Right-hand bat','Right-arm fast-medium'),(7909,'Mohammed Shami','Bowler','Right-hand bat','Right-arm fast-medium');
/*!40000 ALTER TABLE `ind_players` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `match_results`
--

DROP TABLE IF EXISTS `match_results`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `match_results` (
  `match_id` int NOT NULL AUTO_INCREMENT,
  `match_description` varchar(255) DEFAULT NULL,
  `team1` varchar(100) DEFAULT NULL,
  `team2` varchar(100) DEFAULT NULL,
  `winner` varchar(100) DEFAULT NULL,
  `venue_country` varchar(100) DEFAULT NULL,
  `match_date` date DEFAULT NULL,
  PRIMARY KEY (`match_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `match_results`
--

LOCK TABLES `match_results` WRITE;
/*!40000 ALTER TABLE `match_results` DISABLE KEYS */;
INSERT INTO `match_results` VALUES (1,'India vs Afghanistan 3rd ODI','India','Afghanistan','India','India','2026-06-18'),(2,'India vs Afghanistan 2nd ODI','India','Afghanistan','India','India','2026-06-15'),(3,'India vs Australia ODI','India','Australia','Australia','Australia','2026-06-12'),(4,'England vs New Zealand Test','England','New Zealand','New Zealand','England','2026-06-10'),(5,'England vs South Africa ODI','England','South Africa','England','South Africa','2026-06-08'),(6,'Pakistan vs Sri Lanka ODI','Pakistan','Sri Lanka','Pakistan','Pakistan','2026-06-07'),(7,'Pakistan vs Bangladesh T20I','Pakistan','Bangladesh','Bangladesh','UAE','2026-06-05'),(8,'Australia vs India T20I','Australia','India','India','Australia','2026-06-04'),(9,'Australia vs England ODI','Australia','England','Australia','England','2026-06-03'),(10,'South Africa vs New Zealand ODI','South Africa','New Zealand','New Zealand','South Africa','2026-06-02');
/*!40000 ALTER TABLE `match_results` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `match_toss_results`
--

DROP TABLE IF EXISTS `match_toss_results`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `match_toss_results` (
  `match_id` int NOT NULL AUTO_INCREMENT,
  `match_description` varchar(255) DEFAULT NULL,
  `match_date` date DEFAULT NULL,
  `team1` varchar(100) DEFAULT NULL,
  `team2` varchar(100) DEFAULT NULL,
  `toss_winner` varchar(100) DEFAULT NULL,
  `toss_decision` enum('Bat','Bowl') DEFAULT NULL,
  `match_winner` varchar(100) DEFAULT NULL,
  `venue` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`match_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `match_toss_results`
--

LOCK TABLES `match_toss_results` WRITE;
/*!40000 ALTER TABLE `match_toss_results` DISABLE KEYS */;
INSERT INTO `match_toss_results` VALUES (1,'India vs Australia ODI','2025-01-12','India','Australia','India','Bat','India','Wankhede Stadium'),(2,'India vs England ODI','2025-02-15','India','England','England','Bowl','England','Eden Gardens'),(3,'Australia vs New Zealand ODI','2025-03-08','Australia','New Zealand','Australia','Bat','New Zealand','MCG'),(4,'Pakistan vs South Africa ODI','2025-03-20','Pakistan','South Africa','South Africa','Bowl','South Africa','National Stadium'),(5,'Sri Lanka vs Bangladesh ODI','2025-04-02','Sri Lanka','Bangladesh','Sri Lanka','Bat','Sri Lanka','R. Premadasa Stadium'),(6,'West Indies vs England ODI','2025-04-15','West Indies','England','England','Bat','England','Kensington Oval'),(7,'India vs Pakistan Champions Trophy','2025-05-01','India','Pakistan','Pakistan','Bowl','India','Dubai International Stadium'),(8,'Australia vs South Africa ODI','2025-05-18','Australia','South Africa','Australia','Bowl','Australia','Adelaide Oval'),(9,'England vs New Zealand ODI','2025-06-10','England','New Zealand','England','Bat','England','Lord\'s'),(10,'India vs Sri Lanka ODI','2025-06-20','India','Sri Lanka','India','Bowl','India','Narendra Modi Stadium'),(11,'Bangladesh vs Afghanistan ODI','2025-07-05','Bangladesh','Afghanistan','Bangladesh','Bat','Afghanistan','Sher-e-Bangla Stadium'),(12,'Pakistan vs New Zealand ODI','2025-07-18','Pakistan','New Zealand','New Zealand','Bowl','New Zealand','Gaddafi Stadium');
/*!40000 ALTER TABLE `match_toss_results` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `odi_player_high_score`
--

DROP TABLE IF EXISTS `odi_player_high_score`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `odi_player_high_score` (
  `player_name` varchar(100) NOT NULL,
  `country` varchar(50) DEFAULT NULL,
  `matches` int DEFAULT NULL,
  `innings` int DEFAULT NULL,
  `runs` int DEFAULT NULL,
  `highest_score` varchar(10) DEFAULT NULL,
  `average` decimal(5,2) DEFAULT NULL,
  `strike_rate` decimal(6,2) DEFAULT NULL,
  `hundreds` int DEFAULT NULL,
  `fifties` int DEFAULT NULL,
  `format` varchar(10) DEFAULT 'ODI'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `odi_player_high_score`
--

LOCK TABLES `odi_player_high_score` WRITE;
/*!40000 ALTER TABLE `odi_player_high_score` DISABLE KEYS */;
INSERT INTO `odi_player_high_score` VALUES ('Sachin Tendulkar','India',463,452,18426,'200*',44.83,86.23,49,96,'ODI'),('Kumar Sangakkara','Sri Lanka',404,380,14234,'169',41.98,78.86,25,93,'ODI'),('Virat Kohli','India',302,290,14181,'183',58.18,93.54,51,74,'ODI'),('Ricky Ponting','Australia',375,365,13704,'164',42.03,80.39,30,82,'ODI'),('Sanath Jayasuriya','Sri Lanka',445,433,13430,'189',32.36,91.20,28,68,'ODI'),('Mahela Jayawardene','Sri Lanka',448,418,12650,'144',33.37,78.96,19,77,'ODI'),('Inzamam-ul-Haq','Pakistan',378,350,11739,'137*',39.53,74.24,10,83,'ODI'),('Jacques Kallis','South Africa',328,314,11579,'139',44.36,72.89,17,86,'ODI'),('Sourav Ganguly','India',311,300,11363,'183',41.02,73.70,22,72,'ODI'),('Rahul Dravid','India',344,318,10889,'153',39.16,71.24,12,83,'ODI'),('Brian Lara','West Indies',299,289,10405,'169',40.48,79.51,19,63,'ODI'),('Rohit Sharma','India',273,265,11168,'264',48.76,92.80,32,58,'ODI');
/*!40000 ALTER TABLE `odi_player_high_score` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_batting_yearly`
--

DROP TABLE IF EXISTS `player_batting_yearly`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `player_batting_yearly` (
  `record_id` int NOT NULL AUTO_INCREMENT,
  `player_name` varchar(100) DEFAULT NULL,
  `match_date` date DEFAULT NULL,
  `runs` int DEFAULT NULL,
  `balls_faced` int DEFAULT NULL,
  PRIMARY KEY (`record_id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_batting_yearly`
--

LOCK TABLES `player_batting_yearly` WRITE;
/*!40000 ALTER TABLE `player_batting_yearly` DISABLE KEYS */;
INSERT INTO `player_batting_yearly` VALUES (1,'Virat Kohli','2020-01-19',89,95),(2,'Virat Kohli','2020-02-05',52,60),(3,'Virat Kohli','2020-08-15',74,80),(4,'Virat Kohli','2020-11-20',91,84),(5,'Virat Kohli','2020-12-10',63,58),(6,'Virat Kohli','2021-01-18',66,74),(7,'Virat Kohli','2021-02-20',80,88),(8,'Virat Kohli','2021-06-12',47,52),(9,'Virat Kohli','2021-09-10',101,97),(10,'Virat Kohli','2021-12-15',72,69),(11,'Rohit Sharma','2022-01-15',78,82),(12,'Rohit Sharma','2022-03-12',110,105),(13,'Rohit Sharma','2022-06-08',45,39),(14,'Rohit Sharma','2022-08-19',96,101),(15,'Rohit Sharma','2022-11-22',71,66),(16,'Rohit Sharma','2023-01-18',83,79),(17,'Rohit Sharma','2023-03-25',65,61),(18,'Rohit Sharma','2023-06-17',121,113),(19,'Rohit Sharma','2023-09-12',54,48),(20,'Rohit Sharma','2023-11-05',89,84),(21,'Shubman Gill','2023-01-21',112,104),(22,'Shubman Gill','2023-02-15',76,68),(23,'Shubman Gill','2023-04-05',98,90),(24,'Shubman Gill','2023-08-12',63,59),(25,'Shubman Gill','2023-10-20',124,116),(26,'Shubman Gill','2024-01-18',82,75),(27,'Shubman Gill','2024-03-10',91,86),(28,'Shubman Gill','2024-05-14',58,52),(29,'Shubman Gill','2024-08-20',115,109),(30,'Shubman Gill','2024-11-01',74,70);
/*!40000 ALTER TABLE `player_batting_yearly` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_format_statistics`
--

DROP TABLE IF EXISTS `player_format_statistics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `player_format_statistics` (
  `stat_id` int NOT NULL AUTO_INCREMENT,
  `player_name` varchar(100) DEFAULT NULL,
  `format` enum('Test','ODI','T20I') DEFAULT NULL,
  `matches` int DEFAULT NULL,
  `innings` int DEFAULT NULL,
  `runs` int DEFAULT NULL,
  `batting_average` decimal(5,2) DEFAULT NULL,
  PRIMARY KEY (`stat_id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_format_statistics`
--

LOCK TABLES `player_format_statistics` WRITE;
/*!40000 ALTER TABLE `player_format_statistics` DISABLE KEYS */;
INSERT INTO `player_format_statistics` VALUES (1,'Virat Kohli','Test',123,210,9230,46.15),(2,'Virat Kohli','ODI',302,290,14181,57.88),(3,'Virat Kohli','T20I',125,117,4188,48.69),(4,'Rohit Sharma','Test',67,116,4302,40.58),(5,'Rohit Sharma','ODI',273,265,11168,48.35),(6,'Rohit Sharma','T20I',159,151,4231,32.80),(7,'Joe Root','Test',153,279,13006,50.80),(8,'Joe Root','ODI',180,171,6522,47.26),(9,'Joe Root','T20I',32,30,893,35.72),(10,'Kane Williamson','Test',105,186,9276,54.56),(11,'Kane Williamson','ODI',173,165,7037,49.20),(12,'Kane Williamson','T20I',93,90,2575,33.01),(13,'Babar Azam','Test',61,111,4235,45.54),(14,'Babar Azam','ODI',131,128,6235,56.18),(15,'Babar Azam','T20I',128,121,4223,41.82),(16,'Shubman Gill','Test',32,59,1893,35.05),(17,'Shubman Gill','ODI',55,55,2775,59.04),(18,'Shubman Gill','T20I',25,24,578,30.42),(19,'KL Rahul','Test',58,101,3257,33.57),(20,'KL Rahul','ODI',85,80,3043,49.08),(21,'KL Rahul','T20I',72,68,2265,37.13);
/*!40000 ALTER TABLE `player_format_statistics` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_format_stats`
--

DROP TABLE IF EXISTS `player_format_stats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `player_format_stats` (
  `player_id` int NOT NULL AUTO_INCREMENT,
  `player_name` varchar(100) DEFAULT NULL,
  `format` varchar(10) DEFAULT NULL,
  `runs` int DEFAULT NULL,
  `matches` int DEFAULT NULL,
  `dismissals` int DEFAULT NULL,
  PRIMARY KEY (`player_id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_format_stats`
--

LOCK TABLES `player_format_stats` WRITE;
/*!40000 ALTER TABLE `player_format_stats` DISABLE KEYS */;
INSERT INTO `player_format_stats` VALUES (1,'Virat Kohli','Test',8848,113,200),(2,'Virat Kohli','ODI',14181,302,260),(3,'Virat Kohli','T20I',4008,115,105),(4,'Rohit Sharma','Test',4301,59,100),(5,'Rohit Sharma','ODI',11168,265,230),(6,'Rohit Sharma','T20I',3974,151,140),(7,'KL Rahul','Test',3200,50,90),(8,'KL Rahul','ODI',2851,75,70),(9,'KL Rahul','T20I',2265,72,65),(10,'Ben Stokes','Test',6000,100,180),(11,'Ben Stokes','ODI',3200,105,95),(12,'Ben Stokes','T20I',900,45,40),(13,'Shakib Al Hasan','Test',4600,70,120),(14,'Shakib Al Hasan','ODI',7570,240,200),(15,'Shakib Al Hasan','T20I',2551,120,110),(16,'David Warner','Test',8786,112,190),(17,'David Warner','ODI',6000,150,120),(18,'David Warner','T20I',3000,100,95);
/*!40000 ALTER TABLE `player_format_stats` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_performance`
--

DROP TABLE IF EXISTS `player_performance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `player_performance` (
  `player_id` int NOT NULL AUTO_INCREMENT,
  `player_name` varchar(100) DEFAULT NULL,
  `format` enum('Test','ODI','T20I') DEFAULT NULL,
  `runs_scored` int DEFAULT NULL,
  `batting_average` decimal(5,2) DEFAULT NULL,
  `strike_rate` decimal(5,2) DEFAULT NULL,
  `wickets_taken` int DEFAULT NULL,
  `bowling_average` decimal(5,2) DEFAULT NULL,
  `economy_rate` decimal(4,2) DEFAULT NULL,
  `catches` int DEFAULT NULL,
  `stumpings` int DEFAULT NULL,
  `run_outs` int DEFAULT NULL,
  PRIMARY KEY (`player_id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_performance`
--

LOCK TABLES `player_performance` WRITE;
/*!40000 ALTER TABLE `player_performance` DISABLE KEYS */;
INSERT INTO `player_performance` VALUES (1,'Virat Kohli','ODI',14181,57.88,93.35,5,166.00,6.20,158,0,22),(2,'Rohit Sharma','ODI',11168,48.35,92.80,9,58.00,5.80,96,0,15),(3,'Shubman Gill','ODI',2775,59.04,101.50,0,0.00,0.00,32,0,6),(4,'Hardik Pandya','ODI',1900,34.50,111.80,91,35.40,5.55,45,0,10),(5,'Ravindra Jadeja','ODI',2806,32.60,85.70,220,36.00,4.90,74,0,18),(6,'Joe Root','Test',13006,50.80,57.90,70,45.20,2.90,205,0,12),(7,'Ravindra Jadeja','Test',3370,36.60,57.80,323,24.10,2.50,52,0,14),(8,'Ben Stokes','Test',6719,35.90,59.40,213,31.80,3.30,108,0,19),(9,'Pat Cummins','Test',1400,18.50,52.40,310,22.20,2.85,63,0,7),(10,'Suryakumar Yadav','T20I',2850,44.60,168.80,0,0.00,0.00,52,0,4),(11,'Hardik Pandya','T20I',1900,28.70,141.30,94,26.70,8.10,35,0,8),(12,'Rashid Khan','T20I',450,15.20,145.40,161,14.80,6.40,61,0,11),(13,'Jos Buttler','T20I',3600,35.60,146.50,0,0.00,0.00,79,24,10);
/*!40000 ALTER TABLE `player_performance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_quarterly_performance`
--

DROP TABLE IF EXISTS `player_quarterly_performance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `player_quarterly_performance` (
  `id` int NOT NULL AUTO_INCREMENT,
  `player_name` varchar(100) DEFAULT NULL,
  `match_date` date DEFAULT NULL,
  `runs` int DEFAULT NULL,
  `balls_faced` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_quarterly_performance`
--

LOCK TABLES `player_quarterly_performance` WRITE;
/*!40000 ALTER TABLE `player_quarterly_performance` DISABLE KEYS */;
INSERT INTO `player_quarterly_performance` VALUES (1,'Virat Kohli','2022-01-15',45,52),(2,'Virat Kohli','2022-02-10',78,61),(3,'Virat Kohli','2022-03-18',63,70),(4,'Virat Kohli','2022-05-22',34,40),(5,'Virat Kohli','2022-06-11',55,58),(6,'Virat Kohli','2022-07-09',92,88),(7,'Virat Kohli','2022-10-14',101,96),(8,'Virat Kohli','2022-11-20',67,60),(9,'Virat Kohli','2022-12-25',88,83),(10,'Virat Kohli','2023-01-12',72,66),(11,'Virat Kohli','2023-02-18',54,51),(12,'Virat Kohli','2023-03-22',39,44),(13,'Virat Kohli','2023-05-10',81,73),(14,'Virat Kohli','2023-06-15',96,90),(15,'Virat Kohli','2023-07-20',110,102),(16,'Virat Kohli','2023-10-11',42,49),(17,'Virat Kohli','2023-11-19',38,45),(18,'Virat Kohli','2023-12-28',65,59),(19,'Virat Kohli','2024-01-15',89,84),(20,'Virat Kohli','2024-02-20',73,70),(21,'Virat Kohli','2024-03-25',95,90),(22,'Rohit Sharma','2022-01-10',38,42),(23,'Rohit Sharma','2022-02-14',66,58),(24,'Rohit Sharma','2022-03-19',55,51),(25,'Rohit Sharma','2022-04-22',71,63),(26,'Rohit Sharma','2022-05-18',44,50),(27,'Rohit Sharma','2022-06-25',90,82),(28,'Rohit Sharma','2022-09-11',102,88),(29,'Rohit Sharma','2022-10-16',47,53),(30,'Rohit Sharma','2022-11-23',80,74),(31,'Rohit Sharma','2023-01-08',62,59),(32,'Rohit Sharma','2023-02-14',75,70),(33,'Rohit Sharma','2023-03-20',41,48),(34,'Rohit Sharma','2023-05-18',88,79),(35,'Rohit Sharma','2023-06-22',95,87),(36,'Rohit Sharma','2023-07-28',110,98),(37,'Rohit Sharma','2023-10-14',53,60),(38,'Rohit Sharma','2023-11-18',46,52),(39,'Rohit Sharma','2023-12-24',39,44),(40,'Rohit Sharma','2024-01-12',84,76),(41,'Rohit Sharma','2024-02-16',91,85),(42,'Rohit Sharma','2024-03-21',77,72);
/*!40000 ALTER TABLE `player_quarterly_performance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_recent_innings`
--

DROP TABLE IF EXISTS `player_recent_innings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `player_recent_innings` (
  `innings_id` int NOT NULL AUTO_INCREMENT,
  `player_name` varchar(100) DEFAULT NULL,
  `match_date` date DEFAULT NULL,
  `opponent` varchar(100) DEFAULT NULL,
  `format` enum('Test','ODI','T20I') DEFAULT NULL,
  `runs` int DEFAULT NULL,
  `balls_faced` int DEFAULT NULL,
  PRIMARY KEY (`innings_id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_recent_innings`
--

LOCK TABLES `player_recent_innings` WRITE;
/*!40000 ALTER TABLE `player_recent_innings` DISABLE KEYS */;
INSERT INTO `player_recent_innings` VALUES (1,'Virat Kohli','2025-01-05','Australia','ODI',92,94),(2,'Virat Kohli','2025-01-18','England','ODI',73,70),(3,'Virat Kohli','2025-02-02','New Zealand','ODI',55,61),(4,'Virat Kohli','2025-02-20','Pakistan','ODI',101,96),(5,'Virat Kohli','2025-03-01','South Africa','ODI',67,59),(6,'Virat Kohli','2025-03-18','Australia','ODI',88,81),(7,'Virat Kohli','2025-04-05','England','ODI',43,52),(8,'Virat Kohli','2025-04-20','Sri Lanka','ODI',76,69),(9,'Virat Kohli','2025-05-10','Bangladesh','ODI',58,55),(10,'Virat Kohli','2025-05-28','Pakistan','ODI',112,101),(11,'Rohit Sharma','2025-01-03','Australia','ODI',45,39),(12,'Rohit Sharma','2025-01-17','England','ODI',87,72),(13,'Rohit Sharma','2025-02-01','New Zealand','ODI',62,55),(14,'Rohit Sharma','2025-02-21','Pakistan','ODI',16,21),(15,'Rohit Sharma','2025-03-03','South Africa','ODI',93,88),(16,'Rohit Sharma','2025-03-18','Australia','ODI',72,60),(17,'Rohit Sharma','2025-04-06','England','ODI',29,34),(18,'Rohit Sharma','2025-04-22','Sri Lanka','ODI',103,95),(19,'Rohit Sharma','2025-05-12','Bangladesh','ODI',66,63),(20,'Rohit Sharma','2025-05-30','Pakistan','ODI',81,69),(21,'Shubman Gill','2025-01-08','Australia','ODI',118,109),(22,'Shubman Gill','2025-01-22','England','ODI',91,84),(23,'Shubman Gill','2025-02-05','New Zealand','ODI',54,58),(24,'Shubman Gill','2025-02-24','Pakistan','ODI',74,63),(25,'Shubman Gill','2025-03-08','South Africa','ODI',61,60),(26,'Shubman Gill','2025-03-23','Australia','ODI',95,82),(27,'Shubman Gill','2025-04-09','England','ODI',102,96),(28,'Shubman Gill','2025-04-25','Sri Lanka','ODI',84,77),(29,'Shubman Gill','2025-05-15','Bangladesh','ODI',69,66),(30,'Shubman Gill','2025-05-31','Pakistan','ODI',125,111);
/*!40000 ALTER TABLE `player_recent_innings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recent_odi_matches`
--

DROP TABLE IF EXISTS `recent_odi_matches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recent_odi_matches` (
  `match_id` int NOT NULL AUTO_INCREMENT,
  `match_description` varchar(255) DEFAULT NULL,
  `team1` varchar(100) DEFAULT NULL,
  `team2` varchar(100) DEFAULT NULL,
  `venue` varchar(150) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `match_date` date DEFAULT NULL,
  `result` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`match_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recent_odi_matches`
--

LOCK TABLES `recent_odi_matches` WRITE;
/*!40000 ALTER TABLE `recent_odi_matches` DISABLE KEYS */;
INSERT INTO `recent_odi_matches` VALUES (1,'3rd ODI: India vs Afghanistan','India','Afghanistan','MA Chidambaram Stadium','Chennai','2026-06-18','India won by 9 wickets'),(2,'2nd ODI: India vs Afghanistan','India','Afghanistan','Ekana Stadium','Lucknow','2026-06-15','India won by 170 runs'),(3,'1st ODI: India vs Afghanistan','India','Afghanistan','Narendra Modi Stadium','Ahmedabad','2026-06-12','India won by 6 wickets'),(4,'ODI: Australia vs Bangladesh','Australia','Bangladesh','Shere Bangla Stadium','Dhaka','2026-06-10','Australia won by 1 wicket'),(5,'ODI: England vs New Zealand','England','New Zealand','The Oval','London','2026-06-08','New Zealand won by 253 runs'),(6,'Test: New Zealand vs England','New Zealand','England','Trent Bridge','Nottingham','2026-06-21','New Zealand won by 6 wickets'),(7,'ODI: Sri Lanka A vs Afghanistan A','Sri Lanka A','Afghanistan A','Rangiri Dambulla Stadium','Dambulla','2026-06-19','Sri Lanka A won'),(8,'T20: Belgium vs Hungary','Belgium','Hungary','Moara Vlasiei Ground','Ilfov','2026-06-20','Belgium won by 87 runs'),(9,'ODI: Australia Women vs India Women','Australia Women','India Women','Allan Border Field','Brisbane','2026-06-24','Australia Women won by 6 wickets'),(10,'Test: England vs South Africa','England','South Africa','Lord’s Cricket Ground','London','2026-06-17','England won by 5 wickets');
/*!40000 ALTER TABLE `recent_odi_matches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `team_match_results`
--

DROP TABLE IF EXISTS `team_match_results`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `team_match_results` (
  `match_id` int DEFAULT NULL,
  `team_name` varchar(100) DEFAULT NULL,
  `opponent` varchar(100) DEFAULT NULL,
  `result` varchar(20) DEFAULT NULL,
  `match_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `team_match_results`
--

LOCK TABLES `team_match_results` WRITE;
/*!40000 ALTER TABLE `team_match_results` DISABLE KEYS */;
INSERT INTO `team_match_results` VALUES (1,'India','Afghanistan','Won','2026-06-18'),(2,'India','Afghanistan','Won','2026-06-15'),(3,'India','Afghanistan','Won','2026-06-12'),(4,'Australia','Bangladesh','Won','2026-06-10'),(5,'Australia','England','Lost','2026-06-08'),(6,'Australia','New Zealand','Won','2026-06-05'),(7,'England','New Zealand','Lost','2026-06-08'),(8,'England','South Africa','Won','2026-06-03'),(9,'England','India','Lost','2026-05-30'),(10,'New Zealand','England','Won','2026-06-08'),(11,'New Zealand','Sri Lanka','Won','2026-06-01'),(12,'South Africa','England','Lost','2026-06-03'),(13,'South Africa','Pakistan','Won','2026-05-28'),(14,'Pakistan','South Africa','Lost','2026-05-28'),(15,'Pakistan','Sri Lanka','Won','2026-05-25');
/*!40000 ALTER TABLE `team_match_results` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-23 19:34:23
