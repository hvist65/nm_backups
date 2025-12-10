-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: schema_dump_all_func
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Current Database: `schema_dump_all_func`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `schema_dump_all_func` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `schema_dump_all_func`;

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
INSERT INTO `auth_group` VALUES (1,'someerror');
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
INSERT INTO `auth_group_permissions` VALUES (2,1,21),(3,1,22),(4,1,23),(1,1,24);
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES (1,'Can add class',1,'add_class'),(2,'Can change class',1,'change_class'),(3,'Can delete class',1,'delete_class'),(4,'Can view class',1,'view_class'),(5,'Can add lesson',2,'add_lesson'),(6,'Can change lesson',2,'change_lesson'),(7,'Can delete lesson',2,'delete_lesson'),(8,'Can view lesson',2,'view_lesson'),(9,'Can add lesson_time',3,'add_lesson_time'),(10,'Can change lesson_time',3,'change_lesson_time'),(11,'Can delete lesson_time',3,'delete_lesson_time'),(12,'Can view lesson_time',3,'view_lesson_time'),(13,'Can add room',4,'add_room'),(14,'Can change room',4,'change_room'),(15,'Can delete room',4,'delete_room'),(16,'Can view room',4,'view_room'),(17,'Can add teacher',5,'add_teacher'),(18,'Can change teacher',5,'change_teacher'),(19,'Can delete teacher',5,'delete_teacher'),(20,'Can view teacher',5,'view_teacher'),(21,'Can add student',6,'add_student'),(22,'Can change student',6,'change_student'),(23,'Can delete student',6,'delete_student'),(24,'Can view student',6,'view_student'),(25,'Can add shedule',7,'add_shedule'),(26,'Can change shedule',7,'change_shedule'),(27,'Can delete shedule',7,'delete_shedule'),(28,'Can view shedule',7,'view_shedule'),(29,'Can add log entry',8,'add_logentry'),(30,'Can change log entry',8,'change_logentry'),(31,'Can delete log entry',8,'delete_logentry'),(32,'Can view log entry',8,'view_logentry'),(33,'Can add permission',9,'add_permission'),(34,'Can change permission',9,'change_permission'),(35,'Can delete permission',9,'delete_permission'),(36,'Can view permission',9,'view_permission'),(37,'Can add group',10,'add_group'),(38,'Can change group',10,'change_group'),(39,'Can delete group',10,'delete_group'),(40,'Can view group',10,'view_group'),(41,'Can add user',11,'add_user'),(42,'Can change user',11,'change_user'),(43,'Can delete user',11,'delete_user'),(44,'Can view user',11,'view_user'),(45,'Can add content type',12,'add_contenttype'),(46,'Can change content type',12,'change_contenttype'),(47,'Can delete content type',12,'delete_contenttype'),(48,'Can view content type',12,'view_contenttype'),(49,'Can add session',13,'add_session'),(50,'Can change session',13,'change_session'),(51,'Can delete session',13,'delete_session'),(52,'Can view session',13,'view_session');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user`
--

LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;
INSERT INTO `auth_user` VALUES (1,'pbkdf2_sha256$1000000$urcY90KhwTamNBby84YIBj$PhY2AQpo9BH1cPKE+LfG4FbUs8U8STlwk6sttcRJo3Y=','2025-11-21 09:47:49.723818',1,'admin','','','basarabdmytro@gmail.com',1,1,'2025-11-04 21:17:27.697649'),(2,'pbkdf2_sha256$600000$QhXGaUB9sjDGEsWeMlZCKl$Kv/3q8/liKB4uFerJd2KSX11w0mM45bI88kSu7uG4Sg=',NULL,0,'testadmin','','','',0,1,'2025-11-21 09:45:06.000000');
/*!40000 ALTER TABLE `auth_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_groups` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_groups`
--

LOCK TABLES `auth_user_groups` WRITE;
/*!40000 ALTER TABLE `auth_user_groups` DISABLE KEYS */;
INSERT INTO `auth_user_groups` VALUES (1,2,1);
/*!40000 ALTER TABLE `auth_user_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_user_permissions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_user_permissions`
--

LOCK TABLES `auth_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `auth_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
INSERT INTO `django_admin_log` VALUES (1,'2025-11-21 09:06:26.994215','1','someerror',1,'[{\"added\": {}}]',10,1),(2,'2025-11-21 09:45:06.914301','2','testadmin',1,'[{\"added\": {}}]',11,1),(3,'2025-11-21 09:46:08.255396','2','testadmin',2,'[{\"changed\": {\"fields\": [\"Groups\"]}}]',11,1),(4,'2025-11-21 09:48:02.957460','1','someerror',2,'[]',10,1);
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES (8,'admin','logentry'),(10,'auth','group'),(9,'auth','permission'),(11,'auth','user'),(12,'contenttypes','contenttype'),(1,'main','class'),(2,'main','lesson'),(3,'main','lesson_time'),(4,'main','room'),(7,'main','shedule'),(6,'main','student'),(5,'main','teacher'),(13,'sessions','session');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'contenttypes','0001_initial','2025-10-23 19:24:42.165483'),(2,'auth','0001_initial','2025-10-23 19:24:42.677582'),(3,'admin','0001_initial','2025-10-23 19:24:42.844650'),(4,'admin','0002_logentry_remove_auto_add','2025-10-23 19:24:42.854484'),(5,'admin','0003_logentry_add_action_flag_choices','2025-10-23 19:24:42.861728'),(6,'contenttypes','0002_remove_content_type_name','2025-10-23 19:24:42.970051'),(7,'auth','0002_alter_permission_name_max_length','2025-10-23 19:24:43.040102'),(8,'auth','0003_alter_user_email_max_length','2025-10-23 19:24:43.065357'),(9,'auth','0004_alter_user_username_opts','2025-10-23 19:24:43.087406'),(10,'auth','0005_alter_user_last_login_null','2025-10-23 19:24:43.148610'),(11,'auth','0006_require_contenttypes_0002','2025-10-23 19:24:43.148610'),(12,'auth','0007_alter_validators_add_error_messages','2025-10-23 19:24:43.164284'),(13,'auth','0008_alter_user_username_max_length','2025-10-23 19:24:43.231866'),(14,'auth','0009_alter_user_last_name_max_length','2025-10-23 19:24:43.308520'),(15,'auth','0010_alter_group_name_max_length','2025-10-23 19:24:43.339822'),(16,'auth','0011_update_proxy_permissions','2025-10-23 19:24:43.352317'),(17,'auth','0012_alter_user_first_name_max_length','2025-10-23 19:24:43.415309'),(18,'main','0001_initial','2025-10-23 19:24:43.991134'),(19,'main','0002_class_name','2025-10-23 19:24:44.039826'),(20,'sessions','0001_initial','2025-10-23 19:24:44.071179'),(21,'main','0003_alter_student_class_id','2025-11-16 17:04:15.100259');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
INSERT INTO `django_session` VALUES ('8kk0lanq821i66jm511h3fhzkni1dqwj','.eJxVjMEOwiAQRP-FsyHuFij16L3fQHZZlKqBpLQn47_bJj3oZQ7z3sxbBVqXHNaW5jCJuihQp9-OKT5T2YE8qNyrjrUs88R6V_RBmx6rpNf1cP8OMrW8rVFosGw5ee8xOgaLvcczQWfJDeAhSn9jSd5EFMPObAEogi52hI7U5wvduzfz:1vGOQ5:FjWLOT9Xp3Y0IU7KFxELiS0tRIXMSEjeoa_D--b3BW0','2025-11-18 21:18:25.009116'),('qqchbutl1gc1l2nfdz6htu0m50tckid4','.eJxVjMEOwiAQRP-FsyHuFij16L3fQHZZlKqBpLQn47_bJj3oZQ7z3sxbBVqXHNaW5jCJuihQp9-OKT5T2YE8qNyrjrUs88R6V_RBmx6rpNf1cP8OMrW8rVFosGw5ee8xOgaLvcczQWfJDeAhSn9jSd5EFMPObAEogi52hI7U5wvduzfz:1vGOS8:EUM18tj9iOTHFCc7i_-CNTwRd7RPUCKAM0ne3EYWMr0','2025-11-18 21:20:32.826088');
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `extracurricular_session`
--

DROP TABLE IF EXISTS `extracurricular_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `extracurricular_session` (
  `id` int NOT NULL,
  `name` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `extracurricular_session`
--

LOCK TABLES `extracurricular_session` WRITE;
/*!40000 ALTER TABLE `extracurricular_session` DISABLE KEYS */;
/*!40000 ALTER TABLE `extracurricular_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `main_class`
--

DROP TABLE IF EXISTS `main_class`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `main_class` (
  `id` int NOT NULL AUTO_INCREMENT,
  `number_of_students` int DEFAULT NULL,
  `average_mark` int DEFAULT NULL,
  `name` varchar(20) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `main_class`
--

LOCK TABLES `main_class` WRITE;
/*!40000 ALTER TABLE `main_class` DISABLE KEYS */;
INSERT INTO `main_class` VALUES (20,28,9,'11-А'),(22,30,0,'11A'),(23,30,0,'11A'),(24,30,0,'11A'),(27,25,-1,'10A'),(28,25,100,'10A'),(29,4,5,'9A'),(30,4,5,'12A'),(31,400,5,'12A'),(32,400,5,'12A'),(34,500,5,'12A');
/*!40000 ALTER TABLE `main_class` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `check_average_mark` BEFORE INSERT ON `main_class` FOR EACH ROW BEGIN
    IF NEW.average_mark > 100 OR NEW.average_mark < 0 THEN
        SET NEW.average_mark = -1;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `main_lesson`
--

DROP TABLE IF EXISTS `main_lesson`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `main_lesson` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `credits` int NOT NULL,
  `term` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `main_lesson`
--

LOCK TABLES `main_lesson` WRITE;
/*!40000 ALTER TABLE `main_lesson` DISABLE KEYS */;
INSERT INTO `main_lesson` VALUES (1,'fiziks',6,100),(2,'fiziks',6,100);
/*!40000 ALTER TABLE `main_lesson` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `main_lesson_time`
--

DROP TABLE IF EXISTS `main_lesson_time`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `main_lesson_time` (
  `id` int NOT NULL AUTO_INCREMENT,
  `start_time` time(6) NOT NULL,
  `end_time` time(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `main_lesson_time`
--

LOCK TABLES `main_lesson_time` WRITE;
/*!40000 ALTER TABLE `main_lesson_time` DISABLE KEYS */;
/*!40000 ALTER TABLE `main_lesson_time` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `main_room`
--

DROP TABLE IF EXISTS `main_room`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `main_room` (
  `id` int NOT NULL AUTO_INCREMENT,
  `number_of_room` int NOT NULL,
  `floor` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `main_room`
--

LOCK TABLES `main_room` WRITE;
/*!40000 ALTER TABLE `main_room` DISABLE KEYS */;
INSERT INTO `main_room` VALUES (14,215,2),(15,215,2),(16,215,2),(17,215,2),(18,215,2),(19,215,2),(20,215,2),(21,244,1);
/*!40000 ALTER TABLE `main_room` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `main_shedule`
--

DROP TABLE IF EXISTS `main_shedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `main_shedule` (
  `id` int NOT NULL AUTO_INCREMENT,
  `day` varchar(20) NOT NULL,
  `class_id_id` int NOT NULL,
  `lesson_id_id` int NOT NULL,
  `room_id_id` int NOT NULL,
  `teacher_id_id` int NOT NULL,
  `time_id_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `main_shedule_class_id_id_e6a43cf7_fk_main_class_id` (`class_id_id`),
  KEY `main_shedule_lesson_id_id_51007bef_fk_main_lesson_id` (`lesson_id_id`),
  KEY `main_shedule_room_id_id_71df7815_fk_main_room_id` (`room_id_id`),
  KEY `main_shedule_teacher_id_id_660de3e0_fk_main_teacher_id` (`teacher_id_id`),
  KEY `main_shedule_time_id_id_aeb2e459_fk_main_lesson_time_id` (`time_id_id`),
  CONSTRAINT `main_shedule_class_id_id_e6a43cf7_fk_main_class_id` FOREIGN KEY (`class_id_id`) REFERENCES `main_class` (`id`),
  CONSTRAINT `main_shedule_lesson_id_id_51007bef_fk_main_lesson_id` FOREIGN KEY (`lesson_id_id`) REFERENCES `main_lesson` (`id`),
  CONSTRAINT `main_shedule_room_id_id_71df7815_fk_main_room_id` FOREIGN KEY (`room_id_id`) REFERENCES `main_room` (`id`),
  CONSTRAINT `main_shedule_teacher_id_id_660de3e0_fk_main_teacher_id` FOREIGN KEY (`teacher_id_id`) REFERENCES `main_teacher` (`id`),
  CONSTRAINT `main_shedule_time_id_id_aeb2e459_fk_main_lesson_time_id` FOREIGN KEY (`time_id_id`) REFERENCES `main_lesson_time` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `main_shedule`
--

LOCK TABLES `main_shedule` WRITE;
/*!40000 ALTER TABLE `main_shedule` DISABLE KEYS */;
/*!40000 ALTER TABLE `main_shedule` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `main_student`
--

DROP TABLE IF EXISTS `main_student`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `main_student` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `surname` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `class_id_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `student_index` (`class_id_id`),
  CONSTRAINT `main_student_class_id_id_b6b26f1f_fk_main_class_id` FOREIGN KEY (`class_id_id`) REFERENCES `main_class` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `main_student`
--

LOCK TABLES `main_student` WRITE;
/*!40000 ALTER TABLE `main_student` DISABLE KEYS */;
INSERT INTO `main_student` VALUES (2,'oligan','Fiodos','0987','fira@gmail',23),(3,'oligan','olegovich','0988832896','bbb@gmail.com',23),(4,'Oleeeeeeeeeg','Olegovich','099331122','test@gmail.com',23),(5,'Oleg','Olegovichtt','0988832896','bbb@gmail.com',23),(6,'oleg','olegovich','0988832896','bbb@gmail.com',29),(7,'oleg','olegovich','0988832896','bbb@gmail.com',29),(8,'oleg','olegovich','0988832896','bbb@gmail.com',29),(12,'Andrii','Fir','0986','and@gmail',29),(13,'Ara','Fiodos','0987','fira@gmail',29),(14,'Andrii','Fir','0986','and@gmail',29),(15,'Ara','Fiodos','0987','fira@gmail',29),(16,'Andrii','Fir','0986','and@gmail',29),(17,'Ara','Fiodos','0987','fira@gmail',29),(18,'Andrii','Fir','0986','and@gmail',29),(19,'Ara','Fiodos','0987','fira@gmail',29),(22,'ivan','shevchenko',NULL,'adsd',29),(23,'ivan','shevchenko',NULL,'adsd',29),(24,'ivan','shevchenko',NULL,'adsd',29),(27,'IVAN','SHEVCHENKO',NULL,'adsd',29);
/*!40000 ALTER TABLE `main_student` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `Upper_name_surname` BEFORE INSERT ON `main_student` FOR EACH ROW begin 
	set new.name = upper(new.name);
	set new.surname = upper(new.surname);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `main_teacher`
--

DROP TABLE IF EXISTS `main_teacher`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `main_teacher` (
  `id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `class_id_id` int NOT NULL,
  `own_room_id_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `main_teacher_class_id_id_9987a5b4_fk_main_class_id` (`class_id_id`),
  KEY `main_teacher_own_room_id_id_82e2db93_fk_main_room_id` (`own_room_id_id`),
  CONSTRAINT `main_teacher_class_id_id_9987a5b4_fk_main_class_id` FOREIGN KEY (`class_id_id`) REFERENCES `main_class` (`id`),
  CONSTRAINT `main_teacher_own_room_id_id_82e2db93_fk_main_room_id` FOREIGN KEY (`own_room_id_id`) REFERENCES `main_room` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `main_teacher`
--

LOCK TABLES `main_teacher` WRITE;
/*!40000 ALTER TABLE `main_teacher` DISABLE KEYS */;
INSERT INTO `main_teacher` VALUES (2,'Ivan','Ivanov','0501234567','ivan@mail.com',23,NULL),(3,'Ivan','Ivanov','0501234567','ivan@mail.com',23,NULL);
/*!40000 ALTER TABLE `main_teacher` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `teacher_has_room` AFTER UPDATE ON `main_teacher` FOR EACH ROW BEGIN
    IF own_room_id_id = null THEN
        Update main_teacher set own_room_id_id = 1 where first_name = 'Ivan';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `student_extracurricular_session`
--

DROP TABLE IF EXISTS `student_extracurricular_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_extracurricular_session` (
  `student_id` int NOT NULL,
  `extra_session_id` int NOT NULL,
  PRIMARY KEY (`student_id`,`extra_session_id`),
  KEY `extra_session_id` (`extra_session_id`),
  CONSTRAINT `student_extracurricular_session_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `main_student` (`id`) ON DELETE CASCADE,
  CONSTRAINT `student_extracurricular_session_ibfk_2` FOREIGN KEY (`extra_session_id`) REFERENCES `extracurricular_session` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_extracurricular_session`
--

LOCK TABLES `student_extracurricular_session` WRITE;
/*!40000 ALTER TABLE `student_extracurricular_session` DISABLE KEYS */;
/*!40000 ALTER TABLE `student_extracurricular_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'schema_dump_all_func'
--

--
-- Dumping routines for database 'schema_dump_all_func'
--
/*!50003 DROP FUNCTION IF EXISTS `averagemark` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `averagemark`() RETURNS int
    DETERMINISTIC
BEGIN
    DECLARE num INT;
    SELECT AVG(average_mark) INTO num FROM main_class;
    RETURN num;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `get_non_high_school` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `get_non_high_school`() RETURNS int
    DETERMINISTIC
BEGIN
    DECLARE num INT;
    SELECT COUNT(s.id)
    INTO num
    FROM main_student s
    JOIN main_class c ON s.class_id_id = c.id
    WHERE c.name NOT LIKE '%11%' AND c.name NOT LIKE '%12%';
    
    RETURN num;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `forcursor` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `forcursor`()
begin
  DECLARE done INT DEFAULT FALSE;
declare a varchar(20);
declare b varchar(20);
declare class varchar(20);
DECLARE students_n_s cursor for select main_student.name,surname,main_class.name from main_student join main_class on main_student.class_id_id = main_class.id;
declare continue handler for not found set done = true; 

open students_n_s;
read_loop:loop
fetch students_n_s into a,b,class;
select concat(a," ",b) as after_concat, class;
if done then
leave read_loop;
 end if;
 end loop;
close students_n_s;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insertclass` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `insertclass`(
    IN name_ VARCHAR(100),
    IN stcount INT,
    IN av_mark INT
)
BEGIN
    INSERT INTO main_class (name, number_of_students, average_mark)
    VALUES (name_, stcount, av_mark);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Current Database: `courses`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `courses` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `courses`;

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES (1,'Can add log entry',1,'add_logentry'),(2,'Can change log entry',1,'change_logentry'),(3,'Can delete log entry',1,'delete_logentry'),(4,'Can view log entry',1,'view_logentry'),(5,'Can add permission',2,'add_permission'),(6,'Can change permission',2,'change_permission'),(7,'Can delete permission',2,'delete_permission'),(8,'Can view permission',2,'view_permission'),(9,'Can add group',3,'add_group'),(10,'Can change group',3,'change_group'),(11,'Can delete group',3,'delete_group'),(12,'Can view group',3,'view_group'),(13,'Can add user',4,'add_user'),(14,'Can change user',4,'change_user'),(15,'Can delete user',4,'delete_user'),(16,'Can view user',4,'view_user'),(17,'Can add content type',5,'add_contenttype'),(18,'Can change content type',5,'change_contenttype'),(19,'Can delete content type',5,'delete_contenttype'),(20,'Can view content type',5,'view_contenttype'),(21,'Can add session',6,'add_session'),(22,'Can change session',6,'change_session'),(23,'Can delete session',6,'delete_session'),(24,'Can view session',6,'view_session'),(25,'Can add certificate',7,'add_certificate'),(26,'Can change certificate',7,'change_certificate'),(27,'Can delete certificate',7,'delete_certificate'),(28,'Can view certificate',7,'view_certificate'),(29,'Can add classroom',8,'add_classroom'),(30,'Can change classroom',8,'change_classroom'),(31,'Can delete classroom',8,'delete_classroom'),(32,'Can view classroom',8,'view_classroom'),(33,'Can add course',9,'add_course'),(34,'Can change course',9,'change_course'),(35,'Can delete course',9,'delete_course'),(36,'Can view course',9,'view_course'),(37,'Can add enrollment',10,'add_enrollment'),(38,'Can change enrollment',10,'change_enrollment'),(39,'Can delete enrollment',10,'delete_enrollment'),(40,'Can view enrollment',10,'view_enrollment'),(41,'Can add payment',11,'add_payment'),(42,'Can change payment',11,'change_payment'),(43,'Can delete payment',11,'delete_payment'),(44,'Can view payment',11,'view_payment'),(45,'Can add schedule',12,'add_schedule'),(46,'Can change schedule',12,'change_schedule'),(47,'Can delete schedule',12,'delete_schedule'),(48,'Can view schedule',12,'view_schedule'),(49,'Can add student',13,'add_student'),(50,'Can change student',13,'change_student'),(51,'Can delete student',13,'delete_student'),(52,'Can view student',13,'view_student'),(53,'Can add teacher',14,'add_teacher'),(54,'Can change teacher',14,'change_teacher'),(55,'Can delete teacher',14,'delete_teacher'),(56,'Can view teacher',14,'view_teacher');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user`
--

LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_groups`
--

LOCK TABLES `auth_user_groups` WRITE;
/*!40000 ALTER TABLE `auth_user_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_user_permissions`
--

LOCK TABLES `auth_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `auth_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES (1,'admin','logentry'),(3,'auth','group'),(2,'auth','permission'),(4,'auth','user'),(5,'contenttypes','contenttype'),(7,'itcourses_app','certificate'),(8,'itcourses_app','classroom'),(9,'itcourses_app','course'),(10,'itcourses_app','enrollment'),(11,'itcourses_app','payment'),(12,'itcourses_app','schedule'),(13,'itcourses_app','student'),(14,'itcourses_app','teacher'),(6,'sessions','session');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'contenttypes','0001_initial','2025-12-05 11:28:57.694996'),(2,'auth','0001_initial','2025-12-05 11:28:58.582598'),(3,'admin','0001_initial','2025-12-05 11:28:58.783044'),(4,'admin','0002_logentry_remove_auto_add','2025-12-05 11:28:58.792708'),(5,'admin','0003_logentry_add_action_flag_choices','2025-12-05 11:28:58.801312'),(6,'contenttypes','0002_remove_content_type_name','2025-12-05 11:28:58.929924'),(7,'auth','0002_alter_permission_name_max_length','2025-12-05 11:28:59.026641'),(8,'auth','0003_alter_user_email_max_length','2025-12-05 11:28:59.066438'),(9,'auth','0004_alter_user_username_opts','2025-12-05 11:28:59.078888'),(10,'auth','0005_alter_user_last_login_null','2025-12-05 11:28:59.158143'),(11,'auth','0006_require_contenttypes_0002','2025-12-05 11:28:59.162102'),(12,'auth','0007_alter_validators_add_error_messages','2025-12-05 11:28:59.175135'),(13,'auth','0008_alter_user_username_max_length','2025-12-05 11:28:59.270980'),(14,'auth','0009_alter_user_last_name_max_length','2025-12-05 11:28:59.365261'),(15,'auth','0010_alter_group_name_max_length','2025-12-05 11:28:59.390571'),(16,'auth','0011_update_proxy_permissions','2025-12-05 11:28:59.404364'),(17,'auth','0012_alter_user_first_name_max_length','2025-12-05 11:28:59.521754'),(18,'itcourses_app','0001_initial','2025-12-05 11:28:59.535144'),(19,'sessions','0001_initial','2025-12-05 11:28:59.578700');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'courses'
--

--
-- Dumping routines for database 'courses'
--

--
-- Current Database: `shedule_dump`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `shedule_dump` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `shedule_dump`;

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
INSERT INTO `auth_group` VALUES (1,'someerror');
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
INSERT INTO `auth_group_permissions` VALUES (2,1,21),(3,1,22),(4,1,23),(1,1,24);
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES (1,'Can add class',1,'add_class'),(2,'Can change class',1,'change_class'),(3,'Can delete class',1,'delete_class'),(4,'Can view class',1,'view_class'),(5,'Can add lesson',2,'add_lesson'),(6,'Can change lesson',2,'change_lesson'),(7,'Can delete lesson',2,'delete_lesson'),(8,'Can view lesson',2,'view_lesson'),(9,'Can add lesson_time',3,'add_lesson_time'),(10,'Can change lesson_time',3,'change_lesson_time'),(11,'Can delete lesson_time',3,'delete_lesson_time'),(12,'Can view lesson_time',3,'view_lesson_time'),(13,'Can add room',4,'add_room'),(14,'Can change room',4,'change_room'),(15,'Can delete room',4,'delete_room'),(16,'Can view room',4,'view_room'),(17,'Can add teacher',5,'add_teacher'),(18,'Can change teacher',5,'change_teacher'),(19,'Can delete teacher',5,'delete_teacher'),(20,'Can view teacher',5,'view_teacher'),(21,'Can add student',6,'add_student'),(22,'Can change student',6,'change_student'),(23,'Can delete student',6,'delete_student'),(24,'Can view student',6,'view_student'),(25,'Can add shedule',7,'add_shedule'),(26,'Can change shedule',7,'change_shedule'),(27,'Can delete shedule',7,'delete_shedule'),(28,'Can view shedule',7,'view_shedule'),(29,'Can add log entry',8,'add_logentry'),(30,'Can change log entry',8,'change_logentry'),(31,'Can delete log entry',8,'delete_logentry'),(32,'Can view log entry',8,'view_logentry'),(33,'Can add permission',9,'add_permission'),(34,'Can change permission',9,'change_permission'),(35,'Can delete permission',9,'delete_permission'),(36,'Can view permission',9,'view_permission'),(37,'Can add group',10,'add_group'),(38,'Can change group',10,'change_group'),(39,'Can delete group',10,'delete_group'),(40,'Can view group',10,'view_group'),(41,'Can add user',11,'add_user'),(42,'Can change user',11,'change_user'),(43,'Can delete user',11,'delete_user'),(44,'Can view user',11,'view_user'),(45,'Can add content type',12,'add_contenttype'),(46,'Can change content type',12,'change_contenttype'),(47,'Can delete content type',12,'delete_contenttype'),(48,'Can view content type',12,'view_contenttype'),(49,'Can add session',13,'add_session'),(50,'Can change session',13,'change_session'),(51,'Can delete session',13,'delete_session'),(52,'Can view session',13,'view_session');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user`
--

LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;
INSERT INTO `auth_user` VALUES (1,'pbkdf2_sha256$1000000$urcY90KhwTamNBby84YIBj$PhY2AQpo9BH1cPKE+LfG4FbUs8U8STlwk6sttcRJo3Y=','2025-11-21 09:47:49.723818',1,'admin','','','basarabdmytro@gmail.com',1,1,'2025-11-04 21:17:27.697649'),(2,'pbkdf2_sha256$600000$QhXGaUB9sjDGEsWeMlZCKl$Kv/3q8/liKB4uFerJd2KSX11w0mM45bI88kSu7uG4Sg=',NULL,0,'testadmin','','','',0,1,'2025-11-21 09:45:06.000000');
/*!40000 ALTER TABLE `auth_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_groups` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_groups`
--

LOCK TABLES `auth_user_groups` WRITE;
/*!40000 ALTER TABLE `auth_user_groups` DISABLE KEYS */;
INSERT INTO `auth_user_groups` VALUES (1,2,1);
/*!40000 ALTER TABLE `auth_user_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_user_permissions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_user_permissions`
--

LOCK TABLES `auth_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `auth_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
INSERT INTO `django_admin_log` VALUES (1,'2025-11-21 09:06:26.994215','1','someerror',1,'[{\"added\": {}}]',10,1),(2,'2025-11-21 09:45:06.914301','2','testadmin',1,'[{\"added\": {}}]',11,1),(3,'2025-11-21 09:46:08.255396','2','testadmin',2,'[{\"changed\": {\"fields\": [\"Groups\"]}}]',11,1),(4,'2025-11-21 09:48:02.957460','1','someerror',2,'[]',10,1);
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES (8,'admin','logentry'),(10,'auth','group'),(9,'auth','permission'),(11,'auth','user'),(12,'contenttypes','contenttype'),(1,'main','class'),(2,'main','lesson'),(3,'main','lesson_time'),(4,'main','room'),(7,'main','shedule'),(6,'main','student'),(5,'main','teacher'),(13,'sessions','session');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'contenttypes','0001_initial','2025-10-23 19:24:42.165483'),(2,'auth','0001_initial','2025-10-23 19:24:42.677582'),(3,'admin','0001_initial','2025-10-23 19:24:42.844650'),(4,'admin','0002_logentry_remove_auto_add','2025-10-23 19:24:42.854484'),(5,'admin','0003_logentry_add_action_flag_choices','2025-10-23 19:24:42.861728'),(6,'contenttypes','0002_remove_content_type_name','2025-10-23 19:24:42.970051'),(7,'auth','0002_alter_permission_name_max_length','2025-10-23 19:24:43.040102'),(8,'auth','0003_alter_user_email_max_length','2025-10-23 19:24:43.065357'),(9,'auth','0004_alter_user_username_opts','2025-10-23 19:24:43.087406'),(10,'auth','0005_alter_user_last_login_null','2025-10-23 19:24:43.148610'),(11,'auth','0006_require_contenttypes_0002','2025-10-23 19:24:43.148610'),(12,'auth','0007_alter_validators_add_error_messages','2025-10-23 19:24:43.164284'),(13,'auth','0008_alter_user_username_max_length','2025-10-23 19:24:43.231866'),(14,'auth','0009_alter_user_last_name_max_length','2025-10-23 19:24:43.308520'),(15,'auth','0010_alter_group_name_max_length','2025-10-23 19:24:43.339822'),(16,'auth','0011_update_proxy_permissions','2025-10-23 19:24:43.352317'),(17,'auth','0012_alter_user_first_name_max_length','2025-10-23 19:24:43.415309'),(18,'main','0001_initial','2025-10-23 19:24:43.991134'),(19,'main','0002_class_name','2025-10-23 19:24:44.039826'),(20,'sessions','0001_initial','2025-10-23 19:24:44.071179'),(21,'main','0003_alter_student_class_id','2025-11-16 17:04:15.100259');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
INSERT INTO `django_session` VALUES ('8kk0lanq821i66jm511h3fhzkni1dqwj','.eJxVjMEOwiAQRP-FsyHuFij16L3fQHZZlKqBpLQn47_bJj3oZQ7z3sxbBVqXHNaW5jCJuihQp9-OKT5T2YE8qNyrjrUs88R6V_RBmx6rpNf1cP8OMrW8rVFosGw5ee8xOgaLvcczQWfJDeAhSn9jSd5EFMPObAEogi52hI7U5wvduzfz:1vGOQ5:FjWLOT9Xp3Y0IU7KFxELiS0tRIXMSEjeoa_D--b3BW0','2025-11-18 21:18:25.009116'),('qqchbutl1gc1l2nfdz6htu0m50tckid4','.eJxVjMEOwiAQRP-FsyHuFij16L3fQHZZlKqBpLQn47_bJj3oZQ7z3sxbBVqXHNaW5jCJuihQp9-OKT5T2YE8qNyrjrUs88R6V_RBmx6rpNf1cP8OMrW8rVFosGw5ee8xOgaLvcczQWfJDeAhSn9jSd5EFMPObAEogi52hI7U5wvduzfz:1vGOS8:EUM18tj9iOTHFCc7i_-CNTwRd7RPUCKAM0ne3EYWMr0','2025-11-18 21:20:32.826088');
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `extracurricular_session`
--

DROP TABLE IF EXISTS `extracurricular_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `extracurricular_session` (
  `id` int NOT NULL,
  `name` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `extracurricular_session`
--

LOCK TABLES `extracurricular_session` WRITE;
/*!40000 ALTER TABLE `extracurricular_session` DISABLE KEYS */;
/*!40000 ALTER TABLE `extracurricular_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `main_class`
--

DROP TABLE IF EXISTS `main_class`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `main_class` (
  `id` int NOT NULL AUTO_INCREMENT,
  `number_of_students` int DEFAULT NULL,
  `average_mark` int DEFAULT NULL,
  `name` varchar(20) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `main_class`
--

LOCK TABLES `main_class` WRITE;
/*!40000 ALTER TABLE `main_class` DISABLE KEYS */;
INSERT INTO `main_class` VALUES (20,28,9,'11-А'),(22,30,0,'11A'),(23,30,0,'11A'),(24,30,0,'11A'),(27,25,-1,'10A'),(28,25,100,'10A'),(29,4,5,'9A'),(30,4,5,'12A'),(31,400,5,'12A'),(32,400,5,'12A'),(34,500,5,'12A');
/*!40000 ALTER TABLE `main_class` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `check_average_mark` BEFORE INSERT ON `main_class` FOR EACH ROW BEGIN
    IF NEW.average_mark > 100 OR NEW.average_mark < 0 THEN
        SET NEW.average_mark = -1;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `main_lesson`
--

DROP TABLE IF EXISTS `main_lesson`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `main_lesson` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `credits` int NOT NULL,
  `term` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `main_lesson`
--

LOCK TABLES `main_lesson` WRITE;
/*!40000 ALTER TABLE `main_lesson` DISABLE KEYS */;
INSERT INTO `main_lesson` VALUES (1,'fiziks',6,100),(2,'fiziks',6,100);
/*!40000 ALTER TABLE `main_lesson` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `main_lesson_time`
--

DROP TABLE IF EXISTS `main_lesson_time`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `main_lesson_time` (
  `id` int NOT NULL AUTO_INCREMENT,
  `start_time` time(6) NOT NULL,
  `end_time` time(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `main_lesson_time`
--

LOCK TABLES `main_lesson_time` WRITE;
/*!40000 ALTER TABLE `main_lesson_time` DISABLE KEYS */;
/*!40000 ALTER TABLE `main_lesson_time` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `main_room`
--

DROP TABLE IF EXISTS `main_room`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `main_room` (
  `id` int NOT NULL AUTO_INCREMENT,
  `number_of_room` int NOT NULL,
  `floor` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `main_room`
--

LOCK TABLES `main_room` WRITE;
/*!40000 ALTER TABLE `main_room` DISABLE KEYS */;
INSERT INTO `main_room` VALUES (14,215,2),(15,215,2),(16,215,2),(17,215,2),(18,215,2),(19,215,2),(20,215,2),(21,244,1);
/*!40000 ALTER TABLE `main_room` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `main_shedule`
--

DROP TABLE IF EXISTS `main_shedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `main_shedule` (
  `id` int NOT NULL AUTO_INCREMENT,
  `day` varchar(20) NOT NULL,
  `class_id_id` int NOT NULL,
  `lesson_id_id` int NOT NULL,
  `room_id_id` int NOT NULL,
  `teacher_id_id` int NOT NULL,
  `time_id_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `main_shedule_class_id_id_e6a43cf7_fk_main_class_id` (`class_id_id`),
  KEY `main_shedule_lesson_id_id_51007bef_fk_main_lesson_id` (`lesson_id_id`),
  KEY `main_shedule_room_id_id_71df7815_fk_main_room_id` (`room_id_id`),
  KEY `main_shedule_teacher_id_id_660de3e0_fk_main_teacher_id` (`teacher_id_id`),
  KEY `main_shedule_time_id_id_aeb2e459_fk_main_lesson_time_id` (`time_id_id`),
  CONSTRAINT `main_shedule_class_id_id_e6a43cf7_fk_main_class_id` FOREIGN KEY (`class_id_id`) REFERENCES `main_class` (`id`),
  CONSTRAINT `main_shedule_lesson_id_id_51007bef_fk_main_lesson_id` FOREIGN KEY (`lesson_id_id`) REFERENCES `main_lesson` (`id`),
  CONSTRAINT `main_shedule_room_id_id_71df7815_fk_main_room_id` FOREIGN KEY (`room_id_id`) REFERENCES `main_room` (`id`),
  CONSTRAINT `main_shedule_teacher_id_id_660de3e0_fk_main_teacher_id` FOREIGN KEY (`teacher_id_id`) REFERENCES `main_teacher` (`id`),
  CONSTRAINT `main_shedule_time_id_id_aeb2e459_fk_main_lesson_time_id` FOREIGN KEY (`time_id_id`) REFERENCES `main_lesson_time` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `main_shedule`
--

LOCK TABLES `main_shedule` WRITE;
/*!40000 ALTER TABLE `main_shedule` DISABLE KEYS */;
/*!40000 ALTER TABLE `main_shedule` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `main_student`
--

DROP TABLE IF EXISTS `main_student`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `main_student` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `surname` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `class_id_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `student_index` (`class_id_id`),
  CONSTRAINT `main_student_class_id_id_b6b26f1f_fk_main_class_id` FOREIGN KEY (`class_id_id`) REFERENCES `main_class` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `main_student`
--

LOCK TABLES `main_student` WRITE;
/*!40000 ALTER TABLE `main_student` DISABLE KEYS */;
INSERT INTO `main_student` VALUES (2,'oligan','Fiodos','0987','fira@gmail',23),(3,'oligan','olegovich','0988832896','bbb@gmail.com',23),(4,'Oleeeeeeeeeg','Olegovich','099331122','test@gmail.com',23),(5,'Oleg','Olegovichtt','0988832896','bbb@gmail.com',23),(6,'oleg','olegovich','0988832896','bbb@gmail.com',29),(7,'oleg','olegovich','0988832896','bbb@gmail.com',29),(8,'oleg','olegovich','0988832896','bbb@gmail.com',29),(12,'Andrii','Fir','0986','and@gmail',29),(13,'Ara','Fiodos','0987','fira@gmail',29),(14,'Andrii','Fir','0986','and@gmail',29),(15,'Ara','Fiodos','0987','fira@gmail',29),(16,'Andrii','Fir','0986','and@gmail',29),(17,'Ara','Fiodos','0987','fira@gmail',29),(18,'Andrii','Fir','0986','and@gmail',29),(19,'Ara','Fiodos','0987','fira@gmail',29),(22,'ivan','shevchenko',NULL,'adsd',29),(23,'ivan','shevchenko',NULL,'adsd',29),(24,'ivan','shevchenko',NULL,'adsd',29),(27,'IVAN','SHEVCHENKO',NULL,'adsd',29);
/*!40000 ALTER TABLE `main_student` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `Upper_name_surname` BEFORE INSERT ON `main_student` FOR EACH ROW begin 
	set new.name = upper(new.name);
	set new.surname = upper(new.surname);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `main_teacher`
--

DROP TABLE IF EXISTS `main_teacher`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `main_teacher` (
  `id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `class_id_id` int NOT NULL,
  `own_room_id_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `main_teacher_class_id_id_9987a5b4_fk_main_class_id` (`class_id_id`),
  KEY `main_teacher_own_room_id_id_82e2db93_fk_main_room_id` (`own_room_id_id`),
  CONSTRAINT `main_teacher_class_id_id_9987a5b4_fk_main_class_id` FOREIGN KEY (`class_id_id`) REFERENCES `main_class` (`id`),
  CONSTRAINT `main_teacher_own_room_id_id_82e2db93_fk_main_room_id` FOREIGN KEY (`own_room_id_id`) REFERENCES `main_room` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `main_teacher`
--

LOCK TABLES `main_teacher` WRITE;
/*!40000 ALTER TABLE `main_teacher` DISABLE KEYS */;
INSERT INTO `main_teacher` VALUES (2,'Ivan','Ivanov','0501234567','ivan@mail.com',23,NULL),(3,'Ivan','Ivanov','0501234567','ivan@mail.com',23,NULL);
/*!40000 ALTER TABLE `main_teacher` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `teacher_has_room` AFTER UPDATE ON `main_teacher` FOR EACH ROW BEGIN
    IF own_room_id_id = null THEN
        Update main_teacher set own_room_id_id = 1 where first_name = 'Ivan';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `student_extracurricular_session`
--

DROP TABLE IF EXISTS `student_extracurricular_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_extracurricular_session` (
  `student_id` int NOT NULL,
  `extra_session_id` int NOT NULL,
  PRIMARY KEY (`student_id`,`extra_session_id`),
  KEY `extra_session_id` (`extra_session_id`),
  CONSTRAINT `student_extracurricular_session_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `main_student` (`id`) ON DELETE CASCADE,
  CONSTRAINT `student_extracurricular_session_ibfk_2` FOREIGN KEY (`extra_session_id`) REFERENCES `extracurricular_session` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_extracurricular_session`
--

LOCK TABLES `student_extracurricular_session` WRITE;
/*!40000 ALTER TABLE `student_extracurricular_session` DISABLE KEYS */;
/*!40000 ALTER TABLE `student_extracurricular_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'shedule_dump'
--

--
-- Dumping routines for database 'shedule_dump'
--

--
-- Current Database: `delivery_db`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `delivery_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `delivery_db`;

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES (1,'Can add courier',1,'add_courier'),(2,'Can change courier',1,'change_courier'),(3,'Can delete courier',1,'delete_courier'),(4,'Can view courier',1,'view_courier'),(5,'Can add customer',2,'add_customer'),(6,'Can change customer',2,'change_customer'),(7,'Can delete customer',2,'delete_customer'),(8,'Can view customer',2,'view_customer'),(9,'Can add delivery order',3,'add_deliveryorder'),(10,'Can change delivery order',3,'change_deliveryorder'),(11,'Can delete delivery order',3,'delete_deliveryorder'),(12,'Can view delivery order',3,'view_deliveryorder'),(13,'Can add log entry',4,'add_logentry'),(14,'Can change log entry',4,'change_logentry'),(15,'Can delete log entry',4,'delete_logentry'),(16,'Can view log entry',4,'view_logentry'),(17,'Can add permission',5,'add_permission'),(18,'Can change permission',5,'change_permission'),(19,'Can delete permission',5,'delete_permission'),(20,'Can view permission',5,'view_permission'),(21,'Can add group',6,'add_group'),(22,'Can change group',6,'change_group'),(23,'Can delete group',6,'delete_group'),(24,'Can view group',6,'view_group'),(25,'Can add user',7,'add_user'),(26,'Can change user',7,'change_user'),(27,'Can delete user',7,'delete_user'),(28,'Can view user',7,'view_user'),(29,'Can add content type',8,'add_contenttype'),(30,'Can change content type',8,'change_contenttype'),(31,'Can delete content type',8,'delete_contenttype'),(32,'Can view content type',8,'view_contenttype'),(33,'Can add session',9,'add_session'),(34,'Can change session',9,'change_session'),(35,'Can delete session',9,'delete_session'),(36,'Can view session',9,'view_session');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user`
--

LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;
INSERT INTO `auth_user` VALUES (1,'pbkdf2_sha256$1000000$cNV081MoVe1Zmdjp8kEbsG$mbVC+kZNSFZ/mNOM6sqXpsRAXGtaJCITXyqIv/gYbtE=','2025-12-06 18:57:34.522800',1,'admin','','','basarabdmytro@gmail.com',1,1,'2025-12-05 20:08:04.741875');
/*!40000 ALTER TABLE `auth_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_groups`
--

LOCK TABLES `auth_user_groups` WRITE;
/*!40000 ALTER TABLE `auth_user_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_user_permissions`
--

LOCK TABLES `auth_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `auth_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `core_courier`
--

DROP TABLE IF EXISTS `core_courier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `core_courier` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `vehicle` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `core_courier`
--

LOCK TABLES `core_courier` WRITE;
/*!40000 ALTER TABLE `core_courier` DISABLE KEYS */;
/*!40000 ALTER TABLE `core_courier` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `core_customer`
--

DROP TABLE IF EXISTS `core_customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `core_customer` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `core_customer`
--

LOCK TABLES `core_customer` WRITE;
/*!40000 ALTER TABLE `core_customer` DISABLE KEYS */;
/*!40000 ALTER TABLE `core_customer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `core_deliveryorder`
--

DROP TABLE IF EXISTS `core_deliveryorder`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `core_deliveryorder` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `address` varchar(200) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `courier_id` bigint NOT NULL,
  `customer_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `core_deliveryorder_courier_id_3fc412bd_fk_core_courier_id` (`courier_id`),
  KEY `core_deliveryorder_customer_id_7b5fb33e_fk_core_customer_id` (`customer_id`),
  CONSTRAINT `core_deliveryorder_courier_id_3fc412bd_fk_core_courier_id` FOREIGN KEY (`courier_id`) REFERENCES `core_courier` (`id`),
  CONSTRAINT `core_deliveryorder_customer_id_7b5fb33e_fk_core_customer_id` FOREIGN KEY (`customer_id`) REFERENCES `core_customer` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `core_deliveryorder`
--

LOCK TABLES `core_deliveryorder` WRITE;
/*!40000 ALTER TABLE `core_deliveryorder` DISABLE KEYS */;
/*!40000 ALTER TABLE `core_deliveryorder` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
INSERT INTO `django_admin_log` VALUES (1,'2025-12-06 19:02:31.222626','2','barab',1,'[{\"added\": {}}]',1,1);
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES (4,'admin','logentry'),(6,'auth','group'),(5,'auth','permission'),(7,'auth','user'),(8,'contenttypes','contenttype'),(1,'core','courier'),(2,'core','customer'),(3,'core','deliveryorder'),(9,'sessions','session');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'contenttypes','0001_initial','2025-12-05 11:25:40.795023'),(2,'auth','0001_initial','2025-12-05 11:25:41.748565'),(3,'admin','0001_initial','2025-12-05 11:25:42.034824'),(4,'admin','0002_logentry_remove_auto_add','2025-12-05 11:25:42.048904'),(5,'admin','0003_logentry_add_action_flag_choices','2025-12-05 11:25:42.061695'),(6,'contenttypes','0002_remove_content_type_name','2025-12-05 11:25:42.254872'),(7,'auth','0002_alter_permission_name_max_length','2025-12-05 11:25:42.338193'),(8,'auth','0003_alter_user_email_max_length','2025-12-05 11:25:42.373193'),(9,'auth','0004_alter_user_username_opts','2025-12-05 11:25:42.383738'),(10,'auth','0005_alter_user_last_login_null','2025-12-05 11:25:42.485901'),(11,'auth','0006_require_contenttypes_0002','2025-12-05 11:25:42.489736'),(12,'auth','0007_alter_validators_add_error_messages','2025-12-05 11:25:42.500510'),(13,'auth','0008_alter_user_username_max_length','2025-12-05 11:25:42.584347'),(14,'auth','0009_alter_user_last_name_max_length','2025-12-05 11:25:42.682332'),(15,'auth','0010_alter_group_name_max_length','2025-12-05 11:25:42.708943'),(16,'auth','0011_update_proxy_permissions','2025-12-05 11:25:42.718625'),(17,'auth','0012_alter_user_first_name_max_length','2025-12-05 11:25:42.801881'),(18,'core','0001_initial','2025-12-05 11:25:42.997021'),(19,'sessions','0001_initial','2025-12-05 11:25:43.048246');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
INSERT INTO `django_session` VALUES ('i0t27ivrr6bgjjztnz2bq0cbmr1szp4e','.eJxVjL0OwjAQg98lM4p6zT8je58huiRXUkCJ1LQT4t1JpQ4gL5b92W_mcd-y3xutfknsyoBdfrOA8UnlKNIDy73yWMu2LoEfCD_bxqea6HU72b-DjC33tTVdghSiJYBg45xIaJzFYCxGN0gy3WunpTRpBHAKOhNUclGCHiX7fAHdBjdZ:1vRxTK:HuzKzNFrxBL3CfJyz_qg-pdL_AmmDe7RcUiGp8ADdRc','2025-12-20 18:57:34.537824');
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'delivery_db'
--

--
-- Dumping routines for database 'delivery_db'
--

--
-- Current Database: `shedule`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `shedule` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `shedule`;

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
INSERT INTO `auth_group` VALUES (1,'someerror');
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
INSERT INTO `auth_group_permissions` VALUES (2,1,21),(3,1,22),(4,1,23),(1,1,24);
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES (1,'Can add class',1,'add_class'),(2,'Can change class',1,'change_class'),(3,'Can delete class',1,'delete_class'),(4,'Can view class',1,'view_class'),(5,'Can add lesson',2,'add_lesson'),(6,'Can change lesson',2,'change_lesson'),(7,'Can delete lesson',2,'delete_lesson'),(8,'Can view lesson',2,'view_lesson'),(9,'Can add lesson_time',3,'add_lesson_time'),(10,'Can change lesson_time',3,'change_lesson_time'),(11,'Can delete lesson_time',3,'delete_lesson_time'),(12,'Can view lesson_time',3,'view_lesson_time'),(13,'Can add room',4,'add_room'),(14,'Can change room',4,'change_room'),(15,'Can delete room',4,'delete_room'),(16,'Can view room',4,'view_room'),(17,'Can add teacher',5,'add_teacher'),(18,'Can change teacher',5,'change_teacher'),(19,'Can delete teacher',5,'delete_teacher'),(20,'Can view teacher',5,'view_teacher'),(21,'Can add student',6,'add_student'),(22,'Can change student',6,'change_student'),(23,'Can delete student',6,'delete_student'),(24,'Can view student',6,'view_student'),(25,'Can add shedule',7,'add_shedule'),(26,'Can change shedule',7,'change_shedule'),(27,'Can delete shedule',7,'delete_shedule'),(28,'Can view shedule',7,'view_shedule'),(29,'Can add log entry',8,'add_logentry'),(30,'Can change log entry',8,'change_logentry'),(31,'Can delete log entry',8,'delete_logentry'),(32,'Can view log entry',8,'view_logentry'),(33,'Can add permission',9,'add_permission'),(34,'Can change permission',9,'change_permission'),(35,'Can delete permission',9,'delete_permission'),(36,'Can view permission',9,'view_permission'),(37,'Can add group',10,'add_group'),(38,'Can change group',10,'change_group'),(39,'Can delete group',10,'delete_group'),(40,'Can view group',10,'view_group'),(41,'Can add user',11,'add_user'),(42,'Can change user',11,'change_user'),(43,'Can delete user',11,'delete_user'),(44,'Can view user',11,'view_user'),(45,'Can add content type',12,'add_contenttype'),(46,'Can change content type',12,'change_contenttype'),(47,'Can delete content type',12,'delete_contenttype'),(48,'Can view content type',12,'view_contenttype'),(49,'Can add session',13,'add_session'),(50,'Can change session',13,'change_session'),(51,'Can delete session',13,'delete_session'),(52,'Can view session',13,'view_session');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user`
--

LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;
INSERT INTO `auth_user` VALUES (1,'pbkdf2_sha256$1000000$urcY90KhwTamNBby84YIBj$PhY2AQpo9BH1cPKE+LfG4FbUs8U8STlwk6sttcRJo3Y=','2025-11-21 09:47:49.723818',1,'admin','','','basarabdmytro@gmail.com',1,1,'2025-11-04 21:17:27.697649'),(2,'pbkdf2_sha256$600000$QhXGaUB9sjDGEsWeMlZCKl$Kv/3q8/liKB4uFerJd2KSX11w0mM45bI88kSu7uG4Sg=',NULL,0,'testadmin','','','',0,1,'2025-11-21 09:45:06.000000');
/*!40000 ALTER TABLE `auth_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_groups` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_groups`
--

LOCK TABLES `auth_user_groups` WRITE;
/*!40000 ALTER TABLE `auth_user_groups` DISABLE KEYS */;
INSERT INTO `auth_user_groups` VALUES (1,2,1);
/*!40000 ALTER TABLE `auth_user_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_user_permissions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_user_permissions`
--

LOCK TABLES `auth_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `auth_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
INSERT INTO `django_admin_log` VALUES (1,'2025-11-21 09:06:26.994215','1','someerror',1,'[{\"added\": {}}]',10,1),(2,'2025-11-21 09:45:06.914301','2','testadmin',1,'[{\"added\": {}}]',11,1),(3,'2025-11-21 09:46:08.255396','2','testadmin',2,'[{\"changed\": {\"fields\": [\"Groups\"]}}]',11,1),(4,'2025-11-21 09:48:02.957460','1','someerror',2,'[]',10,1);
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES (8,'admin','logentry'),(10,'auth','group'),(9,'auth','permission'),(11,'auth','user'),(12,'contenttypes','contenttype'),(1,'main','class'),(2,'main','lesson'),(3,'main','lesson_time'),(4,'main','room'),(7,'main','shedule'),(6,'main','student'),(5,'main','teacher'),(13,'sessions','session');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'contenttypes','0001_initial','2025-10-23 19:24:42.165483'),(2,'auth','0001_initial','2025-10-23 19:24:42.677582'),(3,'admin','0001_initial','2025-10-23 19:24:42.844650'),(4,'admin','0002_logentry_remove_auto_add','2025-10-23 19:24:42.854484'),(5,'admin','0003_logentry_add_action_flag_choices','2025-10-23 19:24:42.861728'),(6,'contenttypes','0002_remove_content_type_name','2025-10-23 19:24:42.970051'),(7,'auth','0002_alter_permission_name_max_length','2025-10-23 19:24:43.040102'),(8,'auth','0003_alter_user_email_max_length','2025-10-23 19:24:43.065357'),(9,'auth','0004_alter_user_username_opts','2025-10-23 19:24:43.087406'),(10,'auth','0005_alter_user_last_login_null','2025-10-23 19:24:43.148610'),(11,'auth','0006_require_contenttypes_0002','2025-10-23 19:24:43.148610'),(12,'auth','0007_alter_validators_add_error_messages','2025-10-23 19:24:43.164284'),(13,'auth','0008_alter_user_username_max_length','2025-10-23 19:24:43.231866'),(14,'auth','0009_alter_user_last_name_max_length','2025-10-23 19:24:43.308520'),(15,'auth','0010_alter_group_name_max_length','2025-10-23 19:24:43.339822'),(16,'auth','0011_update_proxy_permissions','2025-10-23 19:24:43.352317'),(17,'auth','0012_alter_user_first_name_max_length','2025-10-23 19:24:43.415309'),(18,'main','0001_initial','2025-10-23 19:24:43.991134'),(19,'main','0002_class_name','2025-10-23 19:24:44.039826'),(20,'sessions','0001_initial','2025-10-23 19:24:44.071179'),(21,'main','0003_alter_student_class_id','2025-11-16 17:04:15.100259');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
INSERT INTO `django_session` VALUES ('8kk0lanq821i66jm511h3fhzkni1dqwj','.eJxVjMEOwiAQRP-FsyHuFij16L3fQHZZlKqBpLQn47_bJj3oZQ7z3sxbBVqXHNaW5jCJuihQp9-OKT5T2YE8qNyrjrUs88R6V_RBmx6rpNf1cP8OMrW8rVFosGw5ee8xOgaLvcczQWfJDeAhSn9jSd5EFMPObAEogi52hI7U5wvduzfz:1vGOQ5:FjWLOT9Xp3Y0IU7KFxELiS0tRIXMSEjeoa_D--b3BW0','2025-11-18 21:18:25.009116'),('qqchbutl1gc1l2nfdz6htu0m50tckid4','.eJxVjMEOwiAQRP-FsyHuFij16L3fQHZZlKqBpLQn47_bJj3oZQ7z3sxbBVqXHNaW5jCJuihQp9-OKT5T2YE8qNyrjrUs88R6V_RBmx6rpNf1cP8OMrW8rVFosGw5ee8xOgaLvcczQWfJDeAhSn9jSd5EFMPObAEogi52hI7U5wvduzfz:1vGOS8:EUM18tj9iOTHFCc7i_-CNTwRd7RPUCKAM0ne3EYWMr0','2025-11-18 21:20:32.826088');
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `extracurricular_session`
--

DROP TABLE IF EXISTS `extracurricular_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `extracurricular_session` (
  `id` int NOT NULL,
  `name` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `extracurricular_session`
--

LOCK TABLES `extracurricular_session` WRITE;
/*!40000 ALTER TABLE `extracurricular_session` DISABLE KEYS */;
/*!40000 ALTER TABLE `extracurricular_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `main_class`
--

DROP TABLE IF EXISTS `main_class`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `main_class` (
  `id` int NOT NULL AUTO_INCREMENT,
  `number_of_students` int DEFAULT NULL,
  `average_mark` int DEFAULT NULL,
  `name` varchar(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `classname_index` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `main_class`
--

LOCK TABLES `main_class` WRITE;
/*!40000 ALTER TABLE `main_class` DISABLE KEYS */;
INSERT INTO `main_class` VALUES (20,28,9,'11-А'),(22,30,0,'11A'),(23,30,0,'11A'),(24,30,0,'11A'),(27,25,-1,'10A'),(28,25,100,'10A'),(29,4,5,'9A'),(30,4,5,'12A'),(31,400,5,'12A'),(32,400,5,'12A'),(34,500,5,'12A');
/*!40000 ALTER TABLE `main_class` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `check_average_mark` BEFORE INSERT ON `main_class` FOR EACH ROW BEGIN
    IF NEW.average_mark > 100 OR NEW.average_mark < 0 THEN
        SET NEW.average_mark = -1;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `main_lesson`
--

DROP TABLE IF EXISTS `main_lesson`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `main_lesson` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `credits` int NOT NULL,
  `term` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `main_lesson`
--

LOCK TABLES `main_lesson` WRITE;
/*!40000 ALTER TABLE `main_lesson` DISABLE KEYS */;
INSERT INTO `main_lesson` VALUES (1,'fiziks',6,100),(2,'fiziks',6,100);
/*!40000 ALTER TABLE `main_lesson` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `main_lesson_time`
--

DROP TABLE IF EXISTS `main_lesson_time`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `main_lesson_time` (
  `id` int NOT NULL AUTO_INCREMENT,
  `start_time` time(6) NOT NULL,
  `end_time` time(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `main_lesson_time`
--

LOCK TABLES `main_lesson_time` WRITE;
/*!40000 ALTER TABLE `main_lesson_time` DISABLE KEYS */;
/*!40000 ALTER TABLE `main_lesson_time` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `main_room`
--

DROP TABLE IF EXISTS `main_room`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `main_room` (
  `id` int NOT NULL AUTO_INCREMENT,
  `number_of_room` int NOT NULL,
  `floor` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `main_room`
--

LOCK TABLES `main_room` WRITE;
/*!40000 ALTER TABLE `main_room` DISABLE KEYS */;
INSERT INTO `main_room` VALUES (14,215,2),(15,215,2),(16,215,2),(17,215,2),(18,215,2),(19,215,2),(20,215,2),(21,244,1);
/*!40000 ALTER TABLE `main_room` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `main_shedule`
--

DROP TABLE IF EXISTS `main_shedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `main_shedule` (
  `id` int NOT NULL AUTO_INCREMENT,
  `day` varchar(20) NOT NULL,
  `class_id_id` int NOT NULL,
  `lesson_id_id` int NOT NULL,
  `room_id_id` int NOT NULL,
  `teacher_id_id` int NOT NULL,
  `time_id_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `main_shedule_class_id_id_e6a43cf7_fk_main_class_id` (`class_id_id`),
  KEY `main_shedule_lesson_id_id_51007bef_fk_main_lesson_id` (`lesson_id_id`),
  KEY `main_shedule_room_id_id_71df7815_fk_main_room_id` (`room_id_id`),
  KEY `main_shedule_teacher_id_id_660de3e0_fk_main_teacher_id` (`teacher_id_id`),
  KEY `main_shedule_time_id_id_aeb2e459_fk_main_lesson_time_id` (`time_id_id`),
  CONSTRAINT `main_shedule_class_id_id_e6a43cf7_fk_main_class_id` FOREIGN KEY (`class_id_id`) REFERENCES `main_class` (`id`),
  CONSTRAINT `main_shedule_lesson_id_id_51007bef_fk_main_lesson_id` FOREIGN KEY (`lesson_id_id`) REFERENCES `main_lesson` (`id`),
  CONSTRAINT `main_shedule_room_id_id_71df7815_fk_main_room_id` FOREIGN KEY (`room_id_id`) REFERENCES `main_room` (`id`),
  CONSTRAINT `main_shedule_teacher_id_id_660de3e0_fk_main_teacher_id` FOREIGN KEY (`teacher_id_id`) REFERENCES `main_teacher` (`id`),
  CONSTRAINT `main_shedule_time_id_id_aeb2e459_fk_main_lesson_time_id` FOREIGN KEY (`time_id_id`) REFERENCES `main_lesson_time` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `main_shedule`
--

LOCK TABLES `main_shedule` WRITE;
/*!40000 ALTER TABLE `main_shedule` DISABLE KEYS */;
/*!40000 ALTER TABLE `main_shedule` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `main_student`
--

DROP TABLE IF EXISTS `main_student`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `main_student` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `surname` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `class_id_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `student_index` (`class_id_id`),
  CONSTRAINT `main_student_class_id_id_b6b26f1f_fk_main_class_id` FOREIGN KEY (`class_id_id`) REFERENCES `main_class` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `main_student`
--

LOCK TABLES `main_student` WRITE;
/*!40000 ALTER TABLE `main_student` DISABLE KEYS */;
INSERT INTO `main_student` VALUES (2,'oligan','Fiodos','0987','fira@gmail',23),(3,'oligan','olegovich','0988832896','bbb@gmail.com',23),(5,'fvf','f','ff','ff',20),(6,'oleg','olegovich','0988832896','bbb@gmail.com',29),(7,'oleg','olegovich','0988832896','bbb@gmail.com',29),(8,'oleg','olegovich','0988832896','bbb@gmail.com',29),(12,'Andrii','Fir','0986','and@gmail',29),(13,'Ara','Fiodos','0987','fira@gmail',29),(14,'Andrii','Fir','0986','and@gmail',29),(15,'Ara','Fiodos','0987','fira@gmail',29),(16,'Andrii','Fir','0986','and@gmail',29),(17,'Ara','Fiodos','0987','fira@gmail',29),(18,'Andrii','Fir','0986','and@gmail',29),(19,'Ara','Fiodos','0987','fira@gmail',29),(22,'ivan','shevchenko',NULL,'adsd',29),(23,'ivan','shevchenko',NULL,'adsd',29),(24,'ivan','shevchenko',NULL,'adsd',29),(27,'testtttt','SHEVCHENKO',NULL,'adsd',29),(31,'OLIGAN','FFF','0988832896','basarabdmytro@gmail.com',20);
/*!40000 ALTER TABLE `main_student` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `Upper_name_surname` BEFORE INSERT ON `main_student` FOR EACH ROW begin 
	set new.name = upper(new.name);
	set new.surname = upper(new.surname);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `main_teacher`
--

DROP TABLE IF EXISTS `main_teacher`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `main_teacher` (
  `id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `class_id_id` int NOT NULL,
  `own_room_id_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `main_teacher_class_id_id_9987a5b4_fk_main_class_id` (`class_id_id`),
  KEY `main_teacher_own_room_id_id_82e2db93_fk_main_room_id` (`own_room_id_id`),
  CONSTRAINT `main_teacher_class_id_id_9987a5b4_fk_main_class_id` FOREIGN KEY (`class_id_id`) REFERENCES `main_class` (`id`),
  CONSTRAINT `main_teacher_own_room_id_id_82e2db93_fk_main_room_id` FOREIGN KEY (`own_room_id_id`) REFERENCES `main_room` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `main_teacher`
--

LOCK TABLES `main_teacher` WRITE;
/*!40000 ALTER TABLE `main_teacher` DISABLE KEYS */;
INSERT INTO `main_teacher` VALUES (2,'Ivan','Ivanov','0501234567','ivan@mail.com',23,NULL),(3,'Ivan','Ivanov','0501234567','ivan@mail.com',23,NULL),(4,'Ivan','Ivanov','0501234567','ivan@mail.com',23,NULL);
/*!40000 ALTER TABLE `main_teacher` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `teacher_has_room` AFTER UPDATE ON `main_teacher` FOR EACH ROW BEGIN
    IF own_room_id_id = null THEN
        Update main_teacher set own_room_id_id = 1 where first_name = 'Ivan';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `student_extracurricular_session`
--

DROP TABLE IF EXISTS `student_extracurricular_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_extracurricular_session` (
  `student_id` int NOT NULL,
  `extra_session_id` int NOT NULL,
  PRIMARY KEY (`student_id`,`extra_session_id`),
  KEY `extra_session_id` (`extra_session_id`),
  CONSTRAINT `student_extracurricular_session_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `main_student` (`id`) ON DELETE CASCADE,
  CONSTRAINT `student_extracurricular_session_ibfk_2` FOREIGN KEY (`extra_session_id`) REFERENCES `extracurricular_session` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_extracurricular_session`
--

LOCK TABLES `student_extracurricular_session` WRITE;
/*!40000 ALTER TABLE `student_extracurricular_session` DISABLE KEYS */;
/*!40000 ALTER TABLE `student_extracurricular_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'shedule'
--

--
-- Dumping routines for database 'shedule'
--
/*!50003 DROP FUNCTION IF EXISTS `averagemark` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `averagemark`() RETURNS int
    DETERMINISTIC
BEGIN
    DECLARE num INT;
    SELECT AVG(average_mark) INTO num FROM main_class;
    RETURN num;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `get_non_high_school` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `get_non_high_school`() RETURNS int
    DETERMINISTIC
BEGIN
    DECLARE num INT;
    SELECT COUNT(s.id)
    INTO num
    FROM main_student s
    JOIN main_class c ON s.class_id_id = c.id
    WHERE c.name NOT LIKE '%11%' AND c.name NOT LIKE '%12%';
    
    RETURN num;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `forcursor` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `forcursor`()
begin
  DECLARE done INT DEFAULT FALSE;
declare a varchar(20);
declare b varchar(20);
declare class varchar(20);
DECLARE students_n_s cursor for select main_student.name,surname,main_class.name from main_student join main_class on main_student.class_id_id = main_class.id;
declare continue handler for not found set done = true; 

open students_n_s;
read_loop:loop
fetch students_n_s into a,b,class;
select concat(a," ",b) as after_concat, class;
if done then
leave read_loop;
 end if;
 end loop;
close students_n_s;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insertclass` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `insertclass`(
    IN name_ VARCHAR(100),
    IN stcount INT,
    IN av_mark INT
)
BEGIN
    INSERT INTO main_class (name, number_of_students, average_mark)
    VALUES (name_, stcount, av_mark);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-10 17:07:29
