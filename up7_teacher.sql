-- MySQL dump 10.13  Distrib 8.4.6, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: up7_teacher
-- ------------------------------------------------------
-- Server version	8.4.6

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
-- Table structure for table `cohorts`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cohorts` (
  `cohort_id` int unsigned NOT NULL,
  `group_code` varchar(16) NOT NULL,
  `level_name` varchar(30) NOT NULL,
  PRIMARY KEY (`cohort_id`),
  UNIQUE KEY `group_code` (`group_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cohorts`
--

/*!40000 ALTER TABLE `cohorts` DISABLE KEYS */;
INSERT INTO `cohorts` VALUES (1,'ПР-21','Базовый'),(2,'ИС-22','Продвинутый'),(3,'ДЗ-23','Базовый'),(4,'СК-24','Вводный');
/*!40000 ALTER TABLE `cohorts` ENABLE KEYS */;

--
-- Table structure for table `courses`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `courses` (
  `course_id` int unsigned NOT NULL,
  `course_title` varchar(90) NOT NULL,
  `assessment` varchar(25) NOT NULL,
  PRIMARY KEY (`course_id`),
  UNIQUE KEY `course_title` (`course_title`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `courses`
--

/*!40000 ALTER TABLE `courses` DISABLE KEYS */;
INSERT INTO `courses` VALUES (11,'Основы проектирования','Зачёт'),(12,'Работа с данными','Экзамен'),(13,'Визуальная коммуникация','Зачёт'),(14,'Цифровая грамотность','Зачёт');
/*!40000 ALTER TABLE `courses` ENABLE KEYS */;

--
-- Table structure for table `lesson_resources`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lesson_resources` (
  `lesson_id` int unsigned NOT NULL,
  `resource_id` int unsigned NOT NULL,
  `show_order` tinyint unsigned NOT NULL,
  PRIMARY KEY (`lesson_id`,`resource_id`),
  UNIQUE KEY `lesson_id` (`lesson_id`,`show_order`),
  KEY `resource_id` (`resource_id`),
  CONSTRAINT `lesson_resources_ibfk_1` FOREIGN KEY (`lesson_id`) REFERENCES `lessons` (`lesson_id`),
  CONSTRAINT `lesson_resources_ibfk_2` FOREIGN KEY (`resource_id`) REFERENCES `resources` (`resource_id`),
  CONSTRAINT `lesson_resources_chk_1` CHECK ((`show_order` between 1 and 30))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lesson_resources`
--

/*!40000 ALTER TABLE `lesson_resources` DISABLE KEYS */;
INSERT INTO `lesson_resources` VALUES (101,21,1),(101,22,2),(102,21,1),(102,23,2),(103,24,1),(104,25,1),(105,23,1),(106,26,1),(106,25,2);
/*!40000 ALTER TABLE `lesson_resources` ENABLE KEYS */;

--
-- Table structure for table `lessons`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lessons` (
  `lesson_id` int unsigned NOT NULL,
  `cohort_id` int unsigned NOT NULL,
  `course_id` int unsigned NOT NULL,
  `starts_at` datetime NOT NULL,
  `topic` varchar(130) NOT NULL,
  `minutes_planned` smallint unsigned NOT NULL DEFAULT '45',
  PRIMARY KEY (`lesson_id`),
  UNIQUE KEY `cohort_id` (`cohort_id`,`starts_at`),
  KEY `course_id` (`course_id`),
  CONSTRAINT `lessons_ibfk_1` FOREIGN KEY (`cohort_id`) REFERENCES `cohorts` (`cohort_id`),
  CONSTRAINT `lessons_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`),
  CONSTRAINT `lessons_chk_1` CHECK ((`minutes_planned` between 15 and 180))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lessons`
--

/*!40000 ALTER TABLE `lessons` DISABLE KEYS */;
INSERT INTO `lessons` VALUES (101,1,11,'2026-12-07 09:00:00','Разбор технического задания',45),(102,2,12,'2026-12-07 12:00:00','Запросы к набору данных',90),(103,3,13,'2026-12-08 10:00:00','Композиция презентации',45),(104,1,11,'2026-12-09 09:00:00','Защита макета',60),(105,2,12,'2026-12-10 12:00:00','Разбор статистики',90),(106,3,13,'2026-12-11 10:00:00','Визуализация диаграмм',60);
/*!40000 ALTER TABLE `lessons` ENABLE KEYS */;

--
-- Table structure for table `online_rooms`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `online_rooms` (
  `lesson_id` int unsigned NOT NULL,
  `platform` varchar(45) NOT NULL,
  `room_label` varchar(40) NOT NULL,
  PRIMARY KEY (`lesson_id`),
  UNIQUE KEY `room_label` (`room_label`),
  CONSTRAINT `online_rooms_ibfk_1` FOREIGN KEY (`lesson_id`) REFERENCES `lessons` (`lesson_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `online_rooms`
--

/*!40000 ALTER TABLE `online_rooms` DISABLE KEYS */;
INSERT INTO `online_rooms` VALUES (101,'Учебный портал','Демо-комната А'),(102,'Видеокласс','Демо-комната Б'),(104,'Учебный портал','Демо-комната В'),(106,'Видеокласс','Демо-комната Г');
/*!40000 ALTER TABLE `online_rooms` ENABLE KEYS */;

--
-- Table structure for table `resources`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resources` (
  `resource_id` int unsigned NOT NULL,
  `title` varchar(120) NOT NULL,
  `kind` varchar(16) NOT NULL,
  PRIMARY KEY (`resource_id`),
  UNIQUE KEY `title` (`title`),
  CONSTRAINT `resources_chk_1` CHECK ((`kind` in (_utf8mb4'slides',_utf8mb4'handout',_utf8mb4'worksheet')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `resources`
--

/*!40000 ALTER TABLE `resources` DISABLE KEYS */;
INSERT INTO `resources` VALUES (21,'Как читать условие проекта','slides'),(22,'Чек-лист разбора задания','handout'),(23,'Учебная таблица измерений','worksheet'),(24,'Строим понятный слайд','slides'),(25,'Шаблон обратной связи','handout'),(26,'Диаграмма или таблица','slides'),(99,'Тестовая карточка для удаления','handout');
/*!40000 ALTER TABLE `resources` ENABLE KEYS */;

--
-- Temporary view structure for view `v_lesson_agenda`
--

SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_lesson_agenda` AS SELECT 
 1 AS `lesson_id`,
 1 AS `starts_at`,
 1 AS `group_code`,
 1 AS `course_title`,
 1 AS `topic`,
 1 AS `minutes_planned`,
 1 AS `platform`,
 1 AS `room_label`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `v_lesson_agenda`
--

/*!50001 DROP VIEW IF EXISTS `v_lesson_agenda`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY INVOKER */
/*!50001 VIEW `v_lesson_agenda` AS select `l`.`lesson_id` AS `lesson_id`,`l`.`starts_at` AS `starts_at`,`g`.`group_code` AS `group_code`,`c`.`course_title` AS `course_title`,`l`.`topic` AS `topic`,`l`.`minutes_planned` AS `minutes_planned`,`o`.`platform` AS `platform`,`o`.`room_label` AS `room_label` from (((`lessons` `l` join `cohorts` `g` on((`g`.`cohort_id` = `l`.`cohort_id`))) join `courses` `c` on((`c`.`course_id` = `l`.`course_id`))) left join `online_rooms` `o` on((`o`.`lesson_id` = `l`.`lesson_id`))) */;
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

-- Dump completed on 2026-12-18 20:22:21
