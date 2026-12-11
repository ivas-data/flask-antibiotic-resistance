-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: antibiotic_resistance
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
-- Table structure for table `antibiotic_chebi`
--

DROP TABLE IF EXISTS `antibiotic_chebi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `antibiotic_chebi` (
  `antibiotic_id` int NOT NULL,
  `chebi_id` varchar(24) NOT NULL,
  `chebi_name` varchar(120) NOT NULL,
  `molecular_formula` varchar(80) NOT NULL,
  `source_url` varchar(200) NOT NULL,
  PRIMARY KEY (`antibiotic_id`),
  CONSTRAINT `antibiotic_chebi_ibfk_1` FOREIGN KEY (`antibiotic_id`) REFERENCES `antibiotics` (`antibiotic_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `antibiotic_chebi`
--

LOCK TABLES `antibiotic_chebi` WRITE;
/*!40000 ALTER TABLE `antibiotic_chebi` DISABLE KEYS */;
INSERT INTO `antibiotic_chebi` VALUES (1,'CHEBI:6827','methicillin','C17H20N2O6S','https://www.ebi.ac.uk/chebi/CHEBI:6827'),(2,'CHEBI:43968','meropenem','C17H25N3O5S','https://www.ebi.ac.uk/chebi/CHEBI:43968'),(3,'CHEBI:471744','imipenem','C12H17N3O4S','https://www.ebi.ac.uk/chebi/CHEBI:471744'),(4,'CHEBI:29007','ceftriaxone','C18H18N8O7S3','https://www.ebi.ac.uk/chebi/CHEBI:29007'),(5,'CHEBI:100241','ciprofloxacin','C17H18FN3O3','https://www.ebi.ac.uk/chebi/CHEBI:100241'),(6,'CHEBI:28001','vancomycin','C66H75Cl2N9O24','https://www.ebi.ac.uk/chebi/CHEBI:28001');
/*!40000 ALTER TABLE `antibiotic_chebi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `antibiotics`
--

DROP TABLE IF EXISTS `antibiotics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `antibiotics` (
  `antibiotic_id` int NOT NULL,
  `antibiotic_name` varchar(100) NOT NULL,
  PRIMARY KEY (`antibiotic_id`),
  UNIQUE KEY `antibiotic_name` (`antibiotic_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `antibiotics`
--

LOCK TABLES `antibiotics` WRITE;
/*!40000 ALTER TABLE `antibiotics` DISABLE KEYS */;
INSERT INTO `antibiotics` VALUES (4,'Ceftriaxone'),(5,'Ciprofloxacin'),(3,'Imipenem'),(2,'Meropenem'),(1,'Methicillin'),(6,'Vancomycin');
/*!40000 ALTER TABLE `antibiotics` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hospitals`
--

DROP TABLE IF EXISTS `hospitals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hospitals` (
  `hospital_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `city` varchar(100) NOT NULL,
  `latitude` decimal(8,5) NOT NULL,
  `longitude` decimal(8,5) NOT NULL,
  PRIMARY KEY (`hospital_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hospitals`
--

LOCK TABLES `hospitals` WRITE;
/*!40000 ALTER TABLE `hospitals` DISABLE KEYS */;
INSERT INTO `hospitals` VALUES (1,'Demo Hospital Basel','Basel',47.56000,7.59000),(3,'Demo Hospital Zürich','Zürich',47.38000,8.54000),(5,'Demo Hospital St. Gallen','St. Gallen',47.42450,9.37670),(6,'Demo Hospital Luzern','Luzern',47.05020,8.30930),(7,'Demo Hospital Bern','Bern',46.94800,7.44740),(8,'Demo Hospital Genf','Genf',46.20440,6.14320),(9,'Demo Hospital Lugano','Lugano',46.00370,8.95110),(10,'Demo Hospital Chur','Chur',46.84990,9.53290);
/*!40000 ALTER TABLE `hospitals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `isolates`
--

DROP TABLE IF EXISTS `isolates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `isolates` (
  `isolate_id` int NOT NULL,
  `species_id` int NOT NULL,
  `sample_id` int NOT NULL,
  PRIMARY KEY (`isolate_id`),
  KEY `species_id` (`species_id`),
  KEY `sample_id` (`sample_id`),
  CONSTRAINT `isolates_ibfk_1` FOREIGN KEY (`species_id`) REFERENCES `species` (`species_id`),
  CONSTRAINT `isolates_ibfk_2` FOREIGN KEY (`sample_id`) REFERENCES `samples` (`sample_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `isolates`
--

LOCK TABLES `isolates` WRITE;
/*!40000 ALTER TABLE `isolates` DISABLE KEYS */;
INSERT INTO `isolates` VALUES (1,3,1),(2,2,3),(3,1,2),(4,1,4),(5,1,5),(6,3,6),(7,2,7),(8,1,8),(9,3,9),(10,2,10),(11,1,11),(12,3,12),(13,2,13),(16,2,16),(17,2,2),(18,5,5),(19,5,9),(20,6,11),(21,7,12),(22,3,13),(23,1,3),(24,6,4);
/*!40000 ALTER TABLE `isolates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patients`
--

DROP TABLE IF EXISTS `patients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patients` (
  `patient_id` int NOT NULL,
  `date_of_birth` date NOT NULL,
  `place_of_residence` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`patient_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patients`
--

LOCK TABLES `patients` WRITE;
/*!40000 ALTER TABLE `patients` DISABLE KEYS */;
INSERT INTO `patients` VALUES (1,'1987-12-14','Basel'),(2,'1996-07-02','Olten'),(3,'1975-05-19','Aarau'),(4,'1990-03-15','Basel'),(5,'1985-11-08','Olten'),(6,'1978-06-23','Aarau'),(7,'1992-09-10','Basel'),(8,'1967-01-29','Zurich'),(9,'2001-04-17','Bern'),(10,'1959-12-03','Luzern'),(11,'1988-08-21','Olten'),(14,'1982-05-06',NULL);
/*!40000 ALTER TABLE `patients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `resistance_test`
--

DROP TABLE IF EXISTS `resistance_test`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resistance_test` (
  `test_id` int NOT NULL,
  `isolate_id` int NOT NULL,
  `antibiotic_id` int NOT NULL,
  `test_date` date NOT NULL,
  `result` varchar(20) NOT NULL,
  PRIMARY KEY (`test_id`),
  KEY `isolate_id` (`isolate_id`),
  KEY `antibiotic_id` (`antibiotic_id`),
  CONSTRAINT `resistance_test_ibfk_1` FOREIGN KEY (`isolate_id`) REFERENCES `isolates` (`isolate_id`),
  CONSTRAINT `resistance_test_ibfk_2` FOREIGN KEY (`antibiotic_id`) REFERENCES `antibiotics` (`antibiotic_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `resistance_test`
--

LOCK TABLES `resistance_test` WRITE;
/*!40000 ALTER TABLE `resistance_test` DISABLE KEYS */;
INSERT INTO `resistance_test` VALUES (1,3,1,'2026-09-22','Resistant'),(2,1,3,'2026-10-05','Susceptible'),(3,2,2,'2026-09-12','Resistant'),(4,4,1,'2026-10-01','Resistant'),(5,5,1,'2026-10-02','Susceptible'),(6,6,2,'2026-10-03','Susceptible'),(7,6,3,'2026-10-03','Susceptible'),(8,7,2,'2026-10-04','Resistant'),(9,7,3,'2026-10-04','Resistant'),(10,8,1,'2026-10-05','Susceptible'),(11,9,2,'2026-10-06','Resistant'),(12,9,3,'2026-10-06','Susceptible'),(13,10,2,'2026-10-07','Susceptible'),(14,10,3,'2026-10-07','Susceptible'),(15,11,1,'2026-10-08','Resistant'),(16,12,2,'2026-10-09','Susceptible'),(17,12,3,'2026-10-09','Resistant'),(18,13,2,'2026-10-10','Resistant'),(19,13,3,'2026-10-10','Susceptible'),(20,16,2,'2026-10-12','Susceptible'),(21,17,2,'2026-12-07','Resistant'),(22,18,4,'2026-12-08','Resistant'),(23,18,5,'2026-12-08','Resistant'),(24,18,2,'2026-12-08','Susceptible'),(25,19,4,'2026-12-08','Susceptible'),(26,19,5,'2026-12-08','Susceptible'),(27,20,2,'2026-12-09','Resistant'),(28,20,3,'2026-12-09','Resistant'),(29,21,6,'2026-12-09','Resistant'),(30,22,4,'2026-12-09','Resistant'),(31,23,6,'2026-12-09','Susceptible'),(32,24,2,'2026-12-09','Resistant');
/*!40000 ALTER TABLE `resistance_test` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `samples`
--

DROP TABLE IF EXISTS `samples`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `samples` (
  `sample_id` int NOT NULL,
  `patient_id` int NOT NULL,
  `sample_origin` varchar(100) NOT NULL,
  `hospital_id` int DEFAULT NULL,
  PRIMARY KEY (`sample_id`),
  KEY `patient_id` (`patient_id`),
  KEY `fk_samples_hospital` (`hospital_id`),
  CONSTRAINT `fk_samples_hospital` FOREIGN KEY (`hospital_id`) REFERENCES `hospitals` (`hospital_id`),
  CONSTRAINT `samples_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `samples`
--

LOCK TABLES `samples` WRITE;
/*!40000 ALTER TABLE `samples` DISABLE KEYS */;
INSERT INTO `samples` VALUES (1,2,'Blood',1),(2,3,'Urine',3),(3,1,'Wound swab',1),(4,4,'Blood',3),(5,4,'Wound Swab',5),(6,5,'Urine',5),(7,6,'Blood',6),(8,7,'Wound Swab',6),(9,8,'Urine',7),(10,9,'Blood',7),(11,10,'Wound Swab',8),(12,11,'Urine',9),(13,4,'Blood',10),(16,14,'Wound Swab',10);
/*!40000 ALTER TABLE `samples` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `species`
--

DROP TABLE IF EXISTS `species`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `species` (
  `species_id` int NOT NULL,
  `species_name` varchar(100) NOT NULL,
  PRIMARY KEY (`species_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `species`
--

LOCK TABLES `species` WRITE;
/*!40000 ALTER TABLE `species` DISABLE KEYS */;
INSERT INTO `species` VALUES (1,'Staphylococcus aureus'),(2,'Pseudomonas aeruginosa'),(3,'Klebsiella pneumoniae'),(5,'Escherichia coli'),(6,'Acinetobacter baumannii'),(7,'Enterococcus faecium');
/*!40000 ALTER TABLE `species` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-11 12:37:55
