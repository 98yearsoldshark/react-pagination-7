Enter password: 
-- MySQL dump 10.13  Distrib 8.0.27, for Linux (x86_64)
--
-- Host: localhost    Database: cxsj_0628_for_build
-- ------------------------------------------------------
-- Server version	8.0.27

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
-- Table structure for table `classes`
--

DROP TABLE IF EXISTS `classes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `classes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` text,
  `class_code` varchar(10) NOT NULL,
  `teacher_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `class_code` (`class_code`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `classes`
--

LOCK TABLES `classes` WRITE;
/*!40000 ALTER TABLE `classes` DISABLE KEYS */;
INSERT INTO `classes` VALUES (1,'try1-zzz','123','CLVDTW',3,'2025-04-02 02:36:28','2025-04-02 02:36:28'),(2,'try2-zzz','','CNDKGT',3,'2025-04-02 06:17:37','2025-04-02 06:17:37'),(3,'232324','','7CGR8J',5,'2025-04-15 16:09:34','2025-04-15 16:09:34');
/*!40000 ALTER TABLE `classes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `community_account_delete_requests`
--

DROP TABLE IF EXISTS `community_account_delete_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `community_account_delete_requests` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `teacher_id` int NOT NULL,
  `previous_roles` text NOT NULL,
  `request_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  `processed_time` timestamp NULL DEFAULT NULL,
  `processed_by` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `teacher_id` (`teacher_id`),
  KEY `status` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `community_account_delete_requests`
--

LOCK TABLES `community_account_delete_requests` WRITE;
/*!40000 ALTER TABLE `community_account_delete_requests` DISABLE KEYS */;
INSERT INTO `community_account_delete_requests` VALUES (1,29,18,'[\"assistant\"]','2025-04-30 13:56:39','approved','2025-04-30 14:07:49',6),(2,28,17,'[\"assistant\"]','2025-04-30 14:13:07','approved','2025-04-30 14:13:28',6);
/*!40000 ALTER TABLE `community_account_delete_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `community_apple_coins`
--

DROP TABLE IF EXISTS `community_apple_coins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `community_apple_coins` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `current_amount` int DEFAULT '0',
  `total_collected` int DEFAULT '0',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `community_apple_coins`
--

LOCK TABLES `community_apple_coins` WRITE;
/*!40000 ALTER TABLE `community_apple_coins` DISABLE KEYS */;
INSERT INTO `community_apple_coins` VALUES (1,8,111,1113,'2025-04-03 04:47:04'),(2,7,0,0,'2025-04-03 04:50:42'),(3,9,0,0,'2025-04-04 05:17:30'),(4,10,0,0,'2025-04-04 06:11:35'),(5,12,4,5,'2025-04-14 10:59:01'),(6,21,108,131,'2025-05-28 04:42:34');
/*!40000 ALTER TABLE `community_apple_coins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `community_comments`
--

DROP TABLE IF EXISTS `community_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `community_comments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `post_id` int NOT NULL,
  `user_id` int NOT NULL,
  `parent_id` int DEFAULT NULL,
  `content` text NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `post_id` (`post_id`),
  KEY `user_id` (`user_id`),
  KEY `parent_id` (`parent_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `community_comments`
--

LOCK TABLES `community_comments` WRITE;
/*!40000 ALTER TABLE `community_comments` DISABLE KEYS */;
INSERT INTO `community_comments` VALUES (1,1,8,NULL,'123','2025-04-03 04:45:44'),(2,1,8,1,'123','2025-04-03 04:45:49'),(3,4,21,NULL,'sb\n','2025-04-09 05:35:19'),(4,1,21,2,'12','2025-04-09 05:35:30'),(5,12,21,NULL,'12','2025-04-15 05:12:58'),(6,12,21,NULL,'6','2025-04-15 11:39:44'),(7,13,21,NULL,'333','2025-04-18 14:20:19'),(8,13,21,7,'666','2025-04-18 14:20:25'),(9,13,21,8,'1','2025-04-18 15:11:06'),(10,1,21,4,'13','2025-04-19 14:08:12'),(11,1,21,2,'123','2025-04-19 14:08:20');
/*!40000 ALTER TABLE `community_comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `community_friend_requests`
--

DROP TABLE IF EXISTS `community_friend_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `community_friend_requests` (
  `id` int NOT NULL AUTO_INCREMENT,
  `sender_id` int NOT NULL,
  `receiver_id` int NOT NULL,
  `message` varchar(255) DEFAULT NULL,
  `nickname` varchar(50) DEFAULT NULL,
  `status` enum('pending','accepted','rejected') DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `sender_id` (`sender_id`),
  KEY `receiver_id` (`receiver_id`),
  KEY `status` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `community_friend_requests`
--

LOCK TABLES `community_friend_requests` WRITE;
/*!40000 ALTER TABLE `community_friend_requests` DISABLE KEYS */;
INSERT INTO `community_friend_requests` VALUES (1,7,8,'hi老毕登','101小号','accepted','2025-04-03 07:04:44'),(2,21,7,'','','pending','2025-05-28 04:42:57');
/*!40000 ALTER TABLE `community_friend_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `community_friendships`
--

DROP TABLE IF EXISTS `community_friendships`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `community_friendships` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `friend_id` int NOT NULL,
  `nickname` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`,`friend_id`),
  KEY `friend_id` (`friend_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `community_friendships`
--

LOCK TABLES `community_friendships` WRITE;
/*!40000 ALTER TABLE `community_friendships` DISABLE KEYS */;
INSERT INTO `community_friendships` VALUES (1,8,7,'101小号','2025-04-03 07:05:47');
/*!40000 ALTER TABLE `community_friendships` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `community_interactions`
--

DROP TABLE IF EXISTS `community_interactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `community_interactions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `post_id` int NOT NULL,
  `type` enum('like','favorite','coin','recommend') NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`,`post_id`,`type`),
  KEY `post_id` (`post_id`),
  KEY `type` (`type`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `community_interactions`
--

LOCK TABLES `community_interactions` WRITE;
/*!40000 ALTER TABLE `community_interactions` DISABLE KEYS */;
INSERT INTO `community_interactions` VALUES (1,8,1,'like','2025-04-03 04:44:58'),(2,8,1,'recommend','2025-04-03 04:45:52'),(3,8,1,'favorite','2025-04-03 04:45:56'),(5,8,1,'coin','2025-04-03 04:47:04'),(6,7,1,'recommend','2025-04-03 04:51:01'),(7,7,1,'like','2025-04-03 04:51:05'),(8,7,2,'like','2025-04-03 04:51:25'),(9,10,3,'like','2025-04-04 06:13:11'),(10,10,3,'recommend','2025-04-04 06:13:14'),(11,12,3,'like','2025-04-04 11:24:40'),(12,12,1,'recommend','2025-04-04 11:24:44'),(13,21,4,'like','2025-04-09 05:35:09'),(14,21,4,'recommend','2025-04-09 05:35:12'),(15,21,5,'like','2025-04-09 05:37:24'),(17,21,5,'recommend','2025-04-09 05:37:28'),(18,12,8,'like','2025-04-12 01:20:08'),(19,21,9,'like','2025-04-13 04:56:18'),(20,21,9,'recommend','2025-04-13 04:56:21'),(21,21,9,'coin','2025-04-13 04:56:23'),(22,21,11,'like','2025-04-13 04:57:16'),(23,21,10,'like','2025-04-13 04:57:17'),(25,21,10,'coin','2025-04-13 04:57:19'),(26,21,11,'recommend','2025-04-13 04:57:21'),(27,21,11,'coin','2025-04-13 04:57:26'),(28,21,12,'like','2025-04-15 05:12:50'),(29,21,12,'favorite','2025-04-15 05:12:52'),(30,21,12,'coin','2025-04-15 05:12:53'),(31,21,12,'recommend','2025-04-15 05:12:55'),(32,21,13,'like','2025-04-18 14:20:10'),(33,21,13,'favorite','2025-04-18 14:20:12'),(34,21,13,'coin','2025-04-18 14:20:13'),(35,21,13,'recommend','2025-04-18 14:20:14');
/*!40000 ALTER TABLE `community_interactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `community_notifications`
--

DROP TABLE IF EXISTS `community_notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `community_notifications` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `type` varchar(50) NOT NULL,
  `content` text NOT NULL,
  `related_id` int DEFAULT NULL,
  `is_read` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `type` (`type`),
  KEY `is_read` (`is_read`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `community_notifications`
--

LOCK TABLES `community_notifications` WRITE;
/*!40000 ALTER TABLE `community_notifications` DISABLE KEYS */;
INSERT INTO `community_notifications` VALUES (1,8,'interaction_recommend','有人推荐了你的帖子',1,1,'2025-04-03 04:51:01'),(2,8,'interaction_like','有人点赞了你的帖子',1,1,'2025-04-03 04:51:05'),(3,8,'friend_request','收到一条新的好友申请',1,1,'2025-04-03 07:04:44'),(4,7,'friend_accepted','你的好友申请已被接受',8,0,'2025-04-03 07:05:47'),(5,7,'interaction_like','有人点赞了你的帖子',3,0,'2025-04-04 06:13:11'),(6,7,'interaction_recommend','有人推荐了你的帖子',3,0,'2025-04-04 06:13:14'),(7,7,'interaction_like','有人点赞了你的帖子',3,0,'2025-04-04 11:24:40'),(8,8,'interaction_recommend','有人推荐了你的帖子',1,0,'2025-04-04 11:24:44'),(9,8,'role_assigned','您被授予了助教角色，已自动为您创建教师端助教账号',5,0,'2025-04-06 04:54:53'),(10,21,'role_assigned','您被授予了助教角色，已自动为您创建教师端助教账号',5,1,'2025-04-06 07:30:16'),(11,22,'role_assigned','您被授予了助教角色，已自动为您创建教师端助教账号',6,0,'2025-04-08 01:32:47'),(12,17,'role_assigned','您被授予了助教角色，已自动为您创建教师端助教账号',6,0,'2025-04-08 01:32:56'),(13,10,'interaction_like','有人点赞了你的帖子',4,0,'2025-04-09 05:35:09'),(14,10,'interaction_recommend','有人推荐了你的帖子',4,0,'2025-04-09 05:35:12'),(15,10,'comment','有人评论了你的帖子',4,0,'2025-04-09 05:35:19'),(16,8,'comment','有人评论了你的帖子',1,0,'2025-04-09 05:35:30'),(17,8,'comment','有人回复了你的评论',4,0,'2025-04-09 05:35:30'),(18,8,'report','有用户举报了一篇帖子，原因：你是人吗',5,0,'2025-04-09 05:37:38'),(19,12,'report','有用户举报了一篇帖子，原因：你是人吗',5,1,'2025-04-09 05:37:38'),(20,17,'report','有用户举报了一篇帖子，原因：你是人吗',5,0,'2025-04-09 05:37:38'),(21,21,'report','有用户举报了一篇帖子，原因：你是人吗',5,1,'2025-04-09 05:37:38'),(22,22,'report','有用户举报了一篇帖子，原因：你是人吗',5,0,'2025-04-09 05:37:38'),(23,8,'comment','有人评论了你的帖子',1,0,'2025-04-19 14:08:12'),(24,8,'comment','有人评论了你的帖子',1,0,'2025-04-19 14:08:20'),(25,8,'comment','有人回复了你的评论',11,0,'2025-04-19 14:08:20'),(26,24,'role_assigned','您被授予了学生角色',6,0,'2025-04-30 11:35:48'),(27,24,'role_assigned','您被授予了助教角色，已自动为您创建教师端账号',6,0,'2025-04-30 11:35:48'),(28,24,'role_assigned','您被授予了教师角色，使用您现有的教师端账号',6,0,'2025-04-30 12:28:00'),(29,29,'role_removed','您的助教角色已被移除',6,0,'2025-04-30 13:56:40'),(30,29,'role_assigned','您被授予了学生角色',6,0,'2025-04-30 13:56:41'),(31,29,'account_deleted','您的教师端账号已被删除',6,0,'2025-04-30 14:07:49'),(32,28,'role_removed','您的助教角色已被移除',6,0,'2025-04-30 14:13:07'),(33,28,'role_assigned','您被授予了学生角色',6,0,'2025-04-30 14:13:08'),(34,28,'account_deleted','您的教师端账号已被删除',6,0,'2025-04-30 14:13:28'),(35,7,'friend_request','收到一条新的好友申请',2,0,'2025-05-28 04:42:57');
/*!40000 ALTER TABLE `community_notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `community_post_questions`
--

DROP TABLE IF EXISTS `community_post_questions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `community_post_questions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `post_id` int NOT NULL,
  `question_type` enum('image','latex') NOT NULL,
  `question_id` int DEFAULT NULL,
  `question_path` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `post_id` (`post_id`),
  KEY `question_id` (`question_id`),
  KEY `question_path` (`question_path`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `community_post_questions`
--

LOCK TABLES `community_post_questions` WRITE;
/*!40000 ALTER TABLE `community_post_questions` DISABLE KEYS */;
INSERT INTO `community_post_questions` VALUES (1,6,'latex',5,'prtsc/线性代数/大一/2019/A卷/20250320T115848','2025-04-11 00:37:48'),(2,7,'image',NULL,'/prtsc/线性代数/大一/2019/A卷/20250319T154706','2025-04-11 00:44:29'),(3,8,'latex',5,'prtsc/线性代数/大一/2019/A卷/20250320T115848','2025-04-11 00:45:06'),(4,9,'image',NULL,'/prtsc/线性代数/大一/2019/A卷/20250319T154706','2025-04-13 04:56:14'),(5,10,'image',NULL,'/prtsc/线性代数/大一/2019/A卷/20250319T155002','2025-04-13 04:56:47'),(6,11,'image',NULL,'/prtsc/线性代数/大一/2019/A卷/20250320T115800','2025-04-13 04:57:13'),(7,12,'latex',10,'latex/线性代数/大一/2019/A卷/20250320T152010','2025-04-15 05:12:22'),(8,13,'image',NULL,'/prtsc/电磁场/大一/2019/A卷/20250418T200144','2025-04-18 14:20:06');
/*!40000 ALTER TABLE `community_post_questions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `community_posts`
--

DROP TABLE IF EXISTS `community_posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `community_posts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `category` varchar(50) NOT NULL,
  `visibility` enum('public','friends_only','teacher_hidden') DEFAULT 'public',
  `is_anonymous` tinyint(1) DEFAULT '0',
  `status` enum('pending','approved','rejected') DEFAULT 'approved',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `has_sensitive_content` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `category` (`category`),
  KEY `created_at` (`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `community_posts`
--

LOCK TABLES `community_posts` WRITE;
/*!40000 ALTER TABLE `community_posts` DISABLE KEYS */;
INSERT INTO `community_posts` VALUES (1,8,'11111','121','question','public',0,'approved','2025-04-03 04:35:26','2025-04-12 04:43:25',1),(2,7,'222222','2222','study','public',1,'approved','2025-04-03 04:51:18','2025-04-03 04:51:18',0),(3,7,'12345','121212121藏族自治州正在做','question','public',0,'approved','2025-04-03 04:53:39','2025-04-03 04:53:39',0),(4,10,'33333wsw','2323241984','question','public',0,'approved','2025-04-04 06:13:35','2025-04-04 06:13:35',0),(5,21,'33333','3333','question','public',1,'approved','2025-04-09 05:36:08','2025-04-09 05:36:08',0),(6,12,'44444','引用题目','question','public',0,'approved','2025-04-11 00:37:48','2025-04-11 00:37:48',0),(7,12,'55555','引用尝试2','question','public',0,'approved','2025-04-11 00:44:29','2025-04-12 04:43:25',1),(8,12,'66666','引用尝试2-2','question','public',0,'approved','2025-04-11 00:45:06','2025-04-11 00:45:06',0),(9,21,'12345','12','question','public',0,'approved','2025-04-13 04:56:14','2025-04-13 04:56:14',0),(10,21,'12345','123','question','public',0,'approved','2025-04-13 04:56:47','2025-04-13 04:56:47',0),(11,21,'123241','123','question','public',0,'approved','2025-04-13 04:57:13','2025-04-13 04:57:13',0),(12,21,'12313','123','question','public',0,'approved','2025-04-15 05:12:22','2025-04-15 05:12:22',0),(13,21,'231413','13','question','public',0,'approved','2025-04-18 14:20:06','2025-04-18 14:20:06',0);
/*!40000 ALTER TABLE `community_posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `community_private_messages`
--

DROP TABLE IF EXISTS `community_private_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `community_private_messages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `sender_id` int NOT NULL,
  `receiver_id` int NOT NULL,
  `content` text NOT NULL,
  `is_read` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `sender_id` (`sender_id`),
  KEY `receiver_id` (`receiver_id`),
  KEY `created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `community_private_messages`
--

LOCK TABLES `community_private_messages` WRITE;
/*!40000 ALTER TABLE `community_private_messages` DISABLE KEYS */;
/*!40000 ALTER TABLE `community_private_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `community_question_apples`
--

DROP TABLE IF EXISTS `community_question_apples`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `community_question_apples` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `question_id` int NOT NULL,
  `question_type` enum('image','latex') NOT NULL,
  `apples_count` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `created_date` date GENERATED ALWAYS AS (cast(`created_at` as date)) STORED,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`,`created_date`),
  KEY `question_id` (`question_id`,`question_type`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `community_question_apples`
--

LOCK TABLES `community_question_apples` WRITE;
/*!40000 ALTER TABLE `community_question_apples` DISABLE KEYS */;
INSERT INTO `community_question_apples` (`id`, `user_id`, `question_id`, `question_type`, `apples_count`, `created_at`) VALUES (1,21,574973995,'image',4,'2025-04-12 09:14:13'),(2,21,574973995,'image',1,'2025-04-12 09:15:17'),(3,21,574973995,'image',1,'2025-04-12 09:18:16'),(4,21,574973995,'image',1,'2025-04-12 09:18:22'),(5,21,574973995,'image',5,'2025-04-12 09:25:07'),(6,21,10,'latex',5,'2025-04-12 09:28:47'),(7,21,10,'latex',3,'2025-04-12 09:29:13'),(8,21,9,'latex',5,'2025-04-12 09:29:43'),(9,21,9,'latex',1,'2025-04-12 09:30:04'),(10,21,891515627,'image',5,'2025-04-12 09:37:18'),(11,21,891515627,'image',3,'2025-04-12 09:38:20'),(12,21,574950935,'image',3,'2025-04-12 09:38:26'),(13,21,574973995,'image',3,'2025-04-12 09:38:30'),(14,21,574950935,'image',5,'2025-04-12 09:54:35'),(15,21,574950935,'image',5,'2025-04-12 09:57:34'),(22,21,574950935,'image',5,'2025-04-12 10:06:41'),(23,21,574950935,'image',1,'2025-04-12 10:07:26'),(24,21,891515627,'image',5,'2025-04-13 06:20:28'),(25,21,5,'latex',4,'2025-04-13 06:48:13'),(26,21,891515627,'image',5,'2025-04-13 06:49:43'),(27,21,891515627,'image',5,'2025-04-13 06:57:12'),(28,21,891515627,'image',5,'2025-04-13 07:15:58'),(29,12,891515627,'image',5,'2025-04-14 10:59:01'),(30,21,10,'latex',4,'2025-04-15 05:12:06'),(31,21,5,'latex',4,'2025-04-16 05:44:57'),(32,21,13,'latex',5,'2025-04-18 05:25:13'),(33,21,12,'latex',3,'2025-04-18 05:25:18'),(34,21,87247728,'latex',5,'2025-04-18 07:06:21'),(35,21,87247728,'latex',4,'2025-04-18 07:11:16'),(36,21,13,'latex',4,'2025-04-18 07:30:17'),(37,21,1780638797,'image',2,'2025-04-18 07:39:55'),(38,21,1780638797,'image',2,'2025-04-18 07:53:04'),(39,21,1780638797,'image',3,'2025-04-18 07:53:38'),(40,21,1780638797,'image',3,'2025-04-18 08:13:01'),(41,21,1780638797,'image',3,'2025-04-18 08:35:58'),(42,21,1804556199,'image',4,'2025-04-18 15:13:02'),(43,21,1804556199,'image',3,'2025-04-18 15:13:15'),(44,21,1804556199,'image',4,'2025-05-01 13:02:32'),(45,21,16,'latex',4,'2025-05-01 14:19:28'),(46,21,891515627,'image',4,'2025-05-18 07:09:09');
/*!40000 ALTER TABLE `community_question_apples` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `community_reports`
--

DROP TABLE IF EXISTS `community_reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `community_reports` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `post_id` int DEFAULT NULL,
  `comment_id` int DEFAULT NULL,
  `reason` text NOT NULL,
  `status` enum('pending','processed','ignored') DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `post_id` (`post_id`),
  KEY `comment_id` (`comment_id`),
  KEY `status` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `community_reports`
--

LOCK TABLES `community_reports` WRITE;
/*!40000 ALTER TABLE `community_reports` DISABLE KEYS */;
INSERT INTO `community_reports` VALUES (1,21,5,NULL,'你是人吗','pending','2025-04-09 05:37:38');
/*!40000 ALTER TABLE `community_reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `community_user_limits`
--

DROP TABLE IF EXISTS `community_user_limits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `community_user_limits` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `posts_today` int DEFAULT '0',
  `comments_today` int DEFAULT '0',
  `friend_requests_today` int DEFAULT '0',
  `last_reset_date` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `community_user_limits`
--

LOCK TABLES `community_user_limits` WRITE;
/*!40000 ALTER TABLE `community_user_limits` DISABLE KEYS */;
INSERT INTO `community_user_limits` VALUES (1,8,1,1,0,'2025-04-03'),(2,7,1,0,1,'2025-04-03'),(3,10,1,0,0,'2025-04-04'),(4,21,1,1,1,'2025-05-28'),(5,12,1,0,0,'2025-04-11');
/*!40000 ALTER TABLE `community_user_limits` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `community_user_roles`
--

DROP TABLE IF EXISTS `community_user_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `community_user_roles` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `role` enum('super_admin','admin','assistant','teacher','student') DEFAULT 'student',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `teacher_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`,`role`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `community_user_roles`
--

LOCK TABLES `community_user_roles` WRITE;
/*!40000 ALTER TABLE `community_user_roles` DISABLE KEYS */;
INSERT INTO `community_user_roles` VALUES (3,12,'super_admin','2025-04-04 11:16:28',6),(4,12,'admin','2025-04-06 04:18:12',6),(5,0,'teacher','2025-04-06 04:32:27',5),(6,8,'assistant','2025-04-06 04:54:53',11),(7,21,'assistant','2025-04-06 07:30:16',12),(8,22,'assistant','2025-04-08 01:32:47',12),(9,17,'assistant','2025-04-08 01:32:56',11),(10,24,'student','2025-04-30 11:35:48',13),(11,24,'assistant','2025-04-30 11:35:48',13),(12,24,'teacher','2025-04-30 12:27:59',13),(13,25,'assistant','2025-04-30 13:02:32',14),(15,26,'assistant','2025-04-30 13:08:44',15),(17,27,'assistant','2025-04-30 13:13:48',16);
/*!40000 ALTER TABLE `community_user_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `latex_questions`
--

DROP TABLE IF EXISTS `latex_questions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `latex_questions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `latex_path` varchar(255) NOT NULL,
  `subject` varchar(50) NOT NULL,
  `grade` varchar(20) NOT NULL,
  `year` varchar(10) NOT NULL,
  `type` varchar(20) NOT NULL,
  `folder_name` varchar(50) NOT NULL,
  `correct_answer` varchar(50) NOT NULL,
  `note` text,
  `latex_code` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_latex_path` (`latex_path`),
  KEY `idx_year` (`year`),
  KEY `idx_subject` (`subject`),
  KEY `idx_type` (`type`),
  KEY `idx_grade` (`grade`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `latex_questions`
--

LOCK TABLES `latex_questions` WRITE;
/*!40000 ALTER TABLE `latex_questions` DISABLE KEYS */;
INSERT INTO `latex_questions` VALUES (1,'prtsc/线性代数/大一/2019/A卷/20250319T154310','线性代数','大一','2019','A卷','20250319T154310','A','122','122','2025-03-19 15:43:10','2025-03-19 15:43:10'),(2,'prtsc/线性代数/大一/2019/A卷/20250319T155015','线性代数','大一','2019','A卷','20250319T155015','111','123','123','2025-03-19 15:50:15','2025-03-19 15:50:15'),(3,'prtsc/线性代数/大一/2021/A卷/20250319T155118','线性代数','大一','2021','A卷','20250319T155118','hhh','100','100/？‘“','2025-03-19 15:51:18','2025-03-19 15:51:18'),(4,'prtsc/线性代数/大一/2019/A卷/20250320T114110','线性代数','大一','2019','A卷','20250320T114110','B','','\\begin{align*}\r\n    &\\text{6. 下面关于时变电磁场位函数的描述中，错误的是（）}\\\\\r\n    &\\text{A.} & \\vec{B} &= \\nabla \\times \\vec{A} \\\\\r\n    &\\text{B.} & -\\nabla \\varphi &= \\vec{E} \\\\\r\n    &\\text{C.} & \\mu\\varepsilon\\frac{\\partial \\varphi}{\\partial t} + \\nabla \\cdot \\vec{A} &= 0 \\\\\r\n    &\\text{D.} & -\\nabla \\varphi &= \\vec{E} + \\frac{\\partial \\vec{A}}{\\partial t}\r\n\\end{align*}','2025-03-20 11:41:10','2025-03-20 11:41:10'),(5,'prtsc/线性代数/大一/2019/A卷/20250320T115848','线性代数','大一','2019','A卷','20250320T115848','D','','\\begin{align*}\r\n    &\\text{4. 下面表达式中不属于本构方程的是（）} \\\\\r\n    &\\text{A.} & \\vec{D} &= \\varepsilon \\vec{E} \\\\\r\n    &\\text{B.} & \\vec{J} &= \\sigma \\vec{E} \\\\\r\n    &\\text{C.} & \\mu \\vec{H} &= \\vec{B} \\\\\r\n    &\\text{D.} & \\nabla \\cdot \\vec{J} &= -\\frac{\\partial \\rho}{\\partial t}\r\n\\end{align*}','2025-03-20 11:58:48','2025-03-20 11:58:48'),(6,'latex/线性代数/大一/2022/A卷/20250320T143744','线性代数','大一','2022','A卷','20250320T143744','B','22','\\\\begin{align*} &\\\\text{4. 下面表达式中不属于本构方程的是（D）} \\\\\\\\ &\\\\text{A.} & \\\\vec{D} &= \\\\varepsilon \\\\vec{E} \\\\\\\\ &\\\\text{B.} & \\\\vec{J} &= \\\\sigma \\\\vec{E} \\\\\\\\ &\\\\text{C.} & \\\\mu \\\\vec{H} &= \\\\vec{B} \\\\\\\\ &\\\\text{D.} & \\\\nabla \\\\cdot \\\\vec{J} &= -\\\\frac{\\\\partial \\\\rho}{\\\\partial t} \\\\end{align*}  `;\r\n','2025-03-20 14:37:44','2025-04-15 04:39:38'),(7,'latex/线性代数/大一/2019/A卷/20250320T151047','线性代数','大一','2019','A卷','20250320T151047','2310','2310','2310','2025-03-20 15:10:47','2025-04-15 04:39:38'),(8,'latex/线性代数/大一/2019/A卷/20250320T151453','线性代数','大一','2019','A卷','20250320T151453','2324','2324','2324','2025-03-20 15:14:53','2025-03-20 15:14:53'),(9,'latex/线性代数/大一/2019/A卷/20250320T151711','线性代数','大一','2019','A卷','20250320T151711','1332','2','133-2','2025-03-20 15:17:11','2025-04-19 06:44:54'),(10,'latex/线性代数/大一/2019/A卷/20250320T152010','线性代数','大一','2019','A卷','20250320T152010','121','','121','2025-03-20 15:20:10','2025-03-20 15:20:10'),(11,'latex/数学分析/大一/2019/A卷/20250412T141954','数学分析','大一','2019','A卷','20250412T141954','A',NULL,'\\begin{aligned} &\\text{🆔11--4.下面表达式中不属于本构方程的是（  ）} \\\\   &\\text{A.} \\quad \\vec{D} = \\varepsilon \\vec{E} \\\\   &\\text{B.} \\quad \\vec{J} = \\sigma \\vec{E} \\\\   &\\text{C.} \\quad \\mu \\vec{H} = \\vec{B} \\\\   &\\text{D.} \\quad \\nabla \\cdot \\vec{J} = -\\frac{\\partial \\rho}{\\partial t} \\end{aligned}','2025-04-12 06:19:54','2025-04-19 06:31:27'),(12,'latex/电磁场/大一/2019/A卷/20250412T142023','电磁场','大一','2019','A卷','20250412T142023','A',NULL,'\\begin{aligned} &\\text{4.下面表达式中不属于本构方程的是（ ）} \\\\ &\\text{A.} \\quad \\vec{D} = \\varepsilon \\vec{E} \\\\ &\\text{B.} \\quad \\vec{J} = \\sigma \\vec{E} \\\\ &\\text{C.} \\quad \\mu \\vec{H} = \\vec{B} \\\\ &\\text{D.} \\quad \\nabla \\cdot \\vec{J} = -\\frac{\\partial \\rho}{\\partial t} \\end{aligned}','2025-04-12 06:20:23','2025-05-13 12:56:09'),(13,'latex/电磁场/大一/2019/A卷/20250412T142359','电磁场','大一','2019','A卷','20250412T142359','A',NULL,'\\begin{aligned} &\\text{4.下面表达式中不属于本构方程的是（ ）} \\\\ &\\text{A.} \\quad \\vec{D} = \\varepsilon \\vec{E} \\\\ &\\text{B.} \\quad \\vec{J} = \\sigma \\vec{E} \\\\ &\\text{C.} \\quad \\mu \\vec{H} = \\vec{B} \\\\ &\\text{D.} \\quad \\nabla \\cdot \\vec{J} = -\\frac{\\partial \\rho}{\\partial t} \\end{aligned}','2025-04-12 06:23:59','2025-04-19 06:47:42'),(14,'latex/电磁场/大一/2019/A卷/20250419T220627','电磁场','大一','2019','A卷','20250419T220627','C','1213123131','哇哇哇','2025-04-19 14:06:27','2025-04-19 14:06:27'),(15,'latex/线性代数/大一/2019/A卷/20250421T214126','线性代数','大一','2019','A卷','20250421T214126','B','12','\\begin{aligned} &\\text{4.如图，已知P是\\(\\triangle\\)ABC边AB上的一点，连接CP.以下条件中不能判定\\(\\triangle\\)ACP\\(\\triangle\\)ABC的是() }\\\\ &\\text{A.} \\angle ACP = \\angle B \\\\ &\\text{B.} \\angle APC = \\angle ACB \\\\ &\\text{C.} AC^{2} = AP·AB \\\\ &\\text{D.} \\frac{AC}{CP} = \\frac{AB}{BC} \\end{aligned}','2025-04-21 13:41:27','2025-04-21 13:41:27'),(16,'latex/线性代数/大一/2021/B卷/20250501T221842','线性代数','大一','2021','B卷','20250501T221842','C','123','\\begin{aligned} &\\text{4.下面表达式中不属于本构方程的是（）} \\\\ &\\text{A.} \\quad \\vec{D} = \\varepsilon \\vec{E}, \\\\ &\\text{B.} \\quad \\vec{J} = \\sigma \\vec{E}, \\\\ &\\text{C.} \\quad \\mu \\vec{H} = \\vec{B}, \\\\ &\\text{D.} \\quad \\nabla \\cdot \\vec{J} = -\\frac{\\partial \\rho}{\\partial t} \\end{aligned}','2025-05-01 14:18:42','2025-05-01 14:18:42'),(17,'latex/线性代数/大一/2019/A卷/20250502T234156','线性代数','大一','2019','A卷','20250502T234156','A','关于上传latex功能验证','关于上传latex功能验证','2025-05-02 15:41:56','2025-05-02 15:41:56'),(18,'latex/线性代数/大一/2019/A卷/20250502T234307','线性代数','大一','2019','A卷','20250502T234307','A','关于上传latex功能验证','关于上传latex功能验证','2025-05-02 15:43:07','2025-05-02 15:43:07');
/*!40000 ALTER TABLE `latex_questions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_classes`
--

DROP TABLE IF EXISTS `student_classes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_classes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL,
  `class_id` int NOT NULL,
  `join_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `student_class_unique` (`student_id`,`class_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_classes`
--

LOCK TABLES `student_classes` WRITE;
/*!40000 ALTER TABLE `student_classes` DISABLE KEYS */;
INSERT INTO `student_classes` VALUES (1,8,1,'2025-04-02 06:05:30'),(2,8,2,'2025-04-02 06:18:04');
/*!40000 ALTER TABLE `student_classes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `students`
--

DROP TABLE IF EXISTS `students`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `students` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `student_id` varchar(50) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `school` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `register_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `last_login_time` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `students`
--

LOCK TABLES `students` WRITE;
/*!40000 ALTER TABLE `students` DISABLE KEYS */;
/*!40000 ALTER TABLE `students` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `teacher_id_counts`
--

DROP TABLE IF EXISTS `teacher_id_counts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teacher_id_counts` (
  `teacher_id` varchar(50) NOT NULL,
  `register_count` int DEFAULT '1',
  `last_register_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`teacher_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teacher_id_counts`
--

LOCK TABLES `teacher_id_counts` WRITE;
/*!40000 ALTER TABLE `teacher_id_counts` DISABLE KEYS */;
INSERT INTO `teacher_id_counts` VALUES ('2023210100',3,'2025-04-02 01:52:40'),('2023210101',1,'2025-04-02 02:23:45'),('232324',1,'2025-04-05 06:03:31'),('2323241984',1,'2025-04-04 05:37:27'),('ADMIN001',4,'2025-04-06 04:14:26'),('TA101',1,'2025-04-06 04:54:52'),('TA104',1,'2025-04-06 07:30:15'),('TA106',1,'2025-04-30 11:35:47'),('TA107151170',1,'2025-04-30 13:02:31'),('TA108',1,'2025-04-30 13:08:44'),('TA109',1,'2025-04-30 13:13:48'),('TA110',1,'2025-04-30 13:21:46'),('TA111',1,'2025-04-30 13:53:05');
/*!40000 ALTER TABLE `teacher_id_counts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `teachers`
--

DROP TABLE IF EXISTS `teachers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teachers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `gender` enum('男','女') DEFAULT '男',
  `teacher_id` varchar(50) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `wechat` varchar(100) DEFAULT NULL,
  `school` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `register_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `last_login_time` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teachers`
--

LOCK TABLES `teachers` WRITE;
/*!40000 ALTER TABLE `teachers` DISABLE KEYS */;
INSERT INTO `teachers` VALUES (1,'张岩松','男','2023210100',NULL,NULL,NULL,'北京邮电大学','$2b$10$tXcbKWxm7RPznL2WiqkjGuJ0bVo1jCH.B6elj15f6BKgjLa.PdCIu','2025-03-28 12:18:51','2025-03-28 12:18:53'),(2,'zys','男','2023210100','string','string','string','string','$2b$10$dBCYInH9ove6r4PQEn4OqO2iXhswjDWpfSbXKagBGQu7q1tMAsTM2','2025-03-28 12:20:30',NULL),(3,'zzz','男','2023210100',NULL,NULL,NULL,'but','$2b$10$13/uRGIKktVUqzo0A8Njbe5XbglxA0NkWQLeEB6oI2xuA0xIrUkkq','2025-04-02 01:52:40','2025-04-02 02:29:55'),(4,'zzz1','男','2023210101',NULL,NULL,NULL,'zzz1','$2b$10$HRdU1Td46M5eEVBDriRKlOvYa.ZK9C4AYDcvzf2CqTqL2mwHT3JpK','2025-04-02 02:23:45','2025-04-02 02:23:47'),(5,'汪士伟','男','2323241984',NULL,NULL,NULL,'ddlx','$2b$10$gP1cWH6S2Hu6wNyZAqcLQOX/BiAGxxy1oFDi2zpKYVCxCWYDNiLnS','2025-04-04 05:37:27','2025-05-28 05:19:05'),(6,'系统管理员','男','ADMIN001','','admin@community.system','','系统','$2b$10$R4dfCSM/2mFX1IfsGXl66e.cy46Y59eb81/NlPn1csUdJmsFmyYJS','2025-04-04 11:16:28','2025-05-31 09:37:29'),(7,'汪士伟2','男','232324',NULL,NULL,NULL,'213','$2b$10$vuxbxHnhIaVu4fI4mMcjc.fcQnVAjSKGfVti3ErNvac5XV.pnXkgC','2025-04-05 06:03:31','2025-04-05 06:03:52'),(8,'系统管理员','男','ADMIN001','','admin@community.system','','系统','$2b$10$NNISeOUAB.gf8t0gglASDuqIpHRLpQQyC6K7l7e4W8sY.BLsA8oyu','2025-04-05 10:42:49',NULL),(9,'系统管理员','男','ADMIN001','','admin@community.system','','系统','$2b$10$QjoBFeOO7Nc6zgHCJoGlEuB.ADWcl9qISqHn2VAczN2E156UFIkCS','2025-04-05 11:47:19',NULL),(10,'系统管理员','男','ADMIN001','','admin@community.system','','系统','$2b$10$0kPQx6mC5yBwj5GL/BuU6eHWeCttpdP64kwY7MUxGyfw//gdfPL7.','2025-04-06 04:14:26',NULL),(11,'张岩松','男','TA101','','101@qq.com','','bypt','$2b$10$1.bRAMgHsRBbhnKRKurOYO2mN/gm.1eUq5XdJXG6o41vOyU9bAXhi','2025-04-06 04:54:53','2025-04-10 02:09:02'),(12,'张岩松','男','TA104','','104@qq.com','','bupt','$2b$10$tD2WvTfU.iQlkxRU0SyaeeDr1B5U3r.bDy9XGcJLmcAYal/4P32Hy','2025-04-06 07:30:15','2025-04-16 07:25:14'),(13,'TA-106',NULL,'TA106',NULL,'TA106temp@qq.com',NULL,'1bupt','$2b$10$gZTnen9JiUzBDIrW.ddOXuBTpn12GHHpG.FuRJhyIekCEipIYb.5G','2025-04-30 11:35:47','2025-04-30 11:38:00'),(14,'TA-107','男','TA107151170','','TA107temp@qq.com','','未知学校','$2b$10$NSXpBr4earKUZfmyQcQ7Zukqq8/vFNcErOPJkZGp8Us792C.S.JWu','2025-04-30 13:02:31',NULL),(15,'TA-108','男','TA108','','TA108temp@qq.com','','未知学校','$2b$10$mHgkUV4TxXwxtfeSshO73eeBbTYTKBCmCiq8Nze77W/Xes1fitAKa','2025-04-30 13:08:44',NULL),(16,'TA-109','男','TA109','','TA109@qq.com','','未知学校','$2b$10$KptuJs9MIe8CHb1DtAXzbegkdEe30Y684BWrZlG2FQHfJva.VB6ay','2025-04-30 13:13:48',NULL),(18,'TA-111','男','TA111','','TA111@qq.com','','未知学校','$2b$10$OxWT6XzntfBBxMA4lMdhwuctY/dsA90WhIrM.dPU.BaAlMQDgv3Zi','2025-04-30 13:53:05',NULL);
/*!40000 ALTER TABLE `teachers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `teachers_selected_questions`
--

DROP TABLE IF EXISTS `teachers_selected_questions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teachers_selected_questions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `teacher_id` int NOT NULL,
  `question_id` int NOT NULL,
  `question_type` enum('image','latex') NOT NULL,
  `subject` varchar(50) DEFAULT NULL,
  `grade` varchar(50) DEFAULT NULL,
  `year` varchar(10) DEFAULT NULL,
  `question_folder_or_id` varchar(255) NOT NULL,
  `selected_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `star_count` int DEFAULT '0',
  `post_count` int DEFAULT '0',
  `comment_count` int DEFAULT '0',
  `like_count` int DEFAULT '0',
  `recommend_count` int DEFAULT '0',
  `coin_count` int DEFAULT '0',
  `favorite_count` int DEFAULT '0',
  `last_refreshed` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `student_rating_total` float DEFAULT '0',
  `student_rating_count` int DEFAULT '0',
  `average_rating` float DEFAULT '0',
  `type` varchar(10) DEFAULT NULL,
  `timeid` varchar(50) DEFAULT NULL,
  `select` varchar(10) DEFAULT '0',
  `ai_score` float DEFAULT '0' COMMENT 'AI评分(20分)',
  `ai_evaluation` text COMMENT 'AI评价内容',
  `total_score` float DEFAULT '0' COMMENT '总评分(100分)',
  `score_updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '评分更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `teacher_id` (`teacher_id`,`question_id`,`question_type`),
  KEY `teacher_id_2` (`teacher_id`),
  KEY `question_type` (`question_type`),
  KEY `selected_at` (`selected_at`)
) ENGINE=InnoDB AUTO_INCREMENT=118 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teachers_selected_questions`
--

LOCK TABLES `teachers_selected_questions` WRITE;
/*!40000 ALTER TABLE `teachers_selected_questions` DISABLE KEYS */;
INSERT INTO `teachers_selected_questions` VALUES (1,5,13,'latex','电磁场','大一','2019','13','2025-04-19 11:33:47',0,0,0,0,0,0,0,'2025-04-19 11:33:49',9,1,4.5,'A卷','20250412T142359','0',0,NULL,0,'2025-05-23 15:13:18'),(2,5,12,'latex','电磁场','大一','2019','12','2025-04-19 11:33:52',0,0,0,0,0,0,0,'2025-04-19 11:33:54',3,1,3,'A卷','20250412T142023','0',0,NULL,0,'2025-05-23 15:13:18'),(3,5,10,'latex','线性代数','大一','2019','10','2025-04-19 11:33:57',0,1,2,1,1,1,1,'2025-05-01 14:11:14',12,1,4,'A卷','20250320T152010','0',0,NULL,0,'2025-05-23 15:13:18'),(91,5,1804556199,'image','电磁场','大一','2019','folder_1804556199','2025-04-19 11:34:45',0,1,3,1,1,1,1,'2025-05-18 05:26:40',11,1,3.6667,'A卷','20250418T200144','0',5,'帖子信息不足，无法判断教学价值等，仅从现有内容看质量不高。',27.13,'2025-05-23 15:42:08'),(92,12,11,'latex','数学分析','大一','2019','11','2025-04-28 11:36:53',0,0,0,0,0,0,0,'2025-04-28 11:36:53',0,0,0,'A卷','20250412T141954','0',0,NULL,0,'2025-05-23 15:13:18'),(93,11,1804556199,'image','','','','1804556199','2025-05-01 13:02:32',0,0,0,0,0,0,0,'2025-05-01 13:02:32',11,3,3.6667,NULL,NULL,'0',0,NULL,0,'2025-05-23 15:13:18'),(94,5,15,'latex','线性代数','大一','2019','15','2025-05-01 14:10:33',0,0,0,0,0,0,0,'2025-05-01 14:10:37',0,0,0,'A卷','20250421T214126','0',0,NULL,0,'2025-05-23 15:13:18'),(95,5,14,'latex','电磁场','大一','2019','14','2025-05-01 14:10:42',0,0,0,0,0,0,0,'2025-05-01 14:10:44',0,0,0,'A卷','20250419T220627','0',0,NULL,0,'2025-05-23 15:13:18'),(96,11,16,'latex','','','','16','2025-05-01 14:19:28',0,0,0,0,0,0,0,'2025-05-01 14:19:28',4,1,4,NULL,NULL,'0',10,'题目能检验知识点掌握，难度适中，有一定思维启发，但未体现实际应用，整体质量较好。',30,'2025-05-28 05:19:32'),(97,5,16,'latex','线性代数','大一','2021','16','2025-05-02 03:30:33',0,0,0,0,0,0,0,'2025-05-28 05:19:27',4,1,4,'B卷','20250501T221842','0',0,NULL,0,'2025-05-23 15:13:18'),(98,6,16,'latex','线性代数','大一','2021','16','2025-05-25 03:43:12',0,0,0,0,0,0,0,'2025-05-23 15:22:26',4,1,4,'B卷','20250501T221842','0',0,NULL,0,'2025-05-23 15:13:18'),(99,6,1780638797,'image',NULL,NULL,NULL,'folder_1780638797','2025-05-03 13:45:20',0,0,0,0,0,0,0,'2025-05-03 13:45:20',13,1,2.6,NULL,NULL,'0',0,NULL,0,'2025-05-23 15:13:18'),(100,6,18,'latex','线性代数','大一','2019','18','2025-05-25 03:42:18',0,0,0,0,0,0,0,'2025-05-25 01:59:01',0,0,0,'A卷','20250502T234307','0',0,NULL,0,'2025-05-23 15:13:18'),(101,6,1804556199,'image','电磁场','大一','2019','folder_1804556199','2025-05-25 03:55:53',0,1,3,1,1,1,1,'2025-05-23 15:42:04',11,1,3.6667,'A卷','20250418T200144','1',0,NULL,0,'2025-05-23 15:13:18'),(102,6,891515627,'image','线性代数','大一','2019','folder_891515627','2025-05-13 12:55:13',0,1,0,1,1,1,0,'2025-05-13 12:55:15',33,2,4.7143,'A卷','20250320T115800','0',0,NULL,0,'2025-05-23 15:13:18'),(103,6,8,'latex','线性代数','大一','2019','8','2025-05-13 13:01:06',0,0,0,0,0,0,0,'2025-05-13 13:01:08',0,0,0,'A卷','20250320T151453','0',0,NULL,0,'2025-05-23 15:13:18'),(104,11,891515627,'image','','','','891515627','2025-05-18 07:09:09',0,0,0,0,0,0,0,'2025-05-18 07:09:09',37,8,4.625,NULL,NULL,'0',0,NULL,0,'2025-05-23 15:13:18'),(105,6,17,'latex','线性代数','大一','2019','17','2025-05-18 07:10:09',0,0,0,0,0,0,0,'2025-05-18 07:10:09',0,0,0,'A卷','20250502T234156','0',0,NULL,0,'2025-05-23 15:13:18'),(106,6,12,'latex','电磁场','大一','2019','12','2025-05-23 15:22:09',0,0,0,0,0,0,0,'2025-05-23 15:22:15',3,1,3,'A卷','20250412T142023','0',0,NULL,0,'2025-05-23 15:22:09'),(107,6,13,'latex','电磁场','大一','2019','13','2025-05-23 15:22:32',0,0,0,0,0,0,0,'2025-05-23 15:22:34',9,1,4.5,'A卷','20250412T142359','0',0,NULL,0,'2025-05-23 15:22:32'),(108,6,11,'latex','数学分析','大一','2019','11','2025-05-25 03:42:18',0,0,0,0,0,0,0,'2025-05-23 15:22:44',0,0,0,'A卷','20250412T141954','0',0,NULL,0,'2025-05-23 15:22:42'),(109,6,5,'latex','线性代数','大一','2019','5','2025-05-25 03:51:48',0,2,0,1,0,0,0,'2025-05-23 15:22:57',8,1,4,'A卷','20250320T115848','1',12,'能检验知识点，难度适中，有一定思维启发，应用关联弱，整体质量较好。',32,'2025-05-28 05:19:56'),(110,12,18,'latex','线性代数','大一','2019','18','2025-05-25 14:50:39',0,0,0,0,0,0,0,'2025-05-25 14:50:18',0,0,0,'A卷','20250502T234307','1',0,NULL,0,'2025-05-24 10:02:02'),(111,6,15,'latex','线性代数','大一','2019','15','2025-05-25 03:42:18',0,0,0,0,0,0,0,'2025-05-25 03:42:18',0,0,0,'A卷','20250421T214126','0',0,NULL,0,'2025-05-25 03:42:18'),(112,12,15,'latex','线性代数','大一','2019','15','2025-05-25 14:50:39',0,0,0,0,0,0,0,'2025-05-25 14:50:39',0,0,0,'A卷','20250421T214126','1',0,NULL,0,'2025-05-25 14:50:39'),(113,12,16,'latex','线性代数','大一','2021','16','2025-05-25 14:50:39',0,0,0,0,0,0,0,'2025-05-25 14:50:39',0,0,0,'B卷','20250501T221842','1',0,NULL,0,'2025-05-25 14:50:39'),(114,12,17,'latex','线性代数','大一','2019','17','2025-05-25 14:50:39',0,0,0,0,0,0,0,'2025-05-25 14:50:39',0,0,0,'A卷','20250502T234156','1',0,NULL,0,'2025-05-25 14:50:39'),(115,5,17,'latex','线性代数','大一','2019','17','2025-05-28 05:19:12',0,0,0,0,0,0,0,'2025-05-28 05:19:12',0,0,0,'A卷','20250502T234156','0',0,NULL,0,'2025-05-28 05:19:12'),(116,5,11,'latex','数学分析','大一','2019','11','2025-05-28 05:19:18',0,0,0,0,0,0,0,'2025-05-28 05:19:20',0,0,0,'A卷','20250412T141954','0',0,NULL,0,'2025-05-28 05:19:18'),(117,5,5,'latex','线性代数','大一','2019','5','2025-05-28 05:19:53',0,0,0,0,0,0,0,'2025-05-28 05:19:53',8,1,4,'A卷','20250320T115848','0',0,NULL,0,'2025-05-28 05:19:53');
/*!40000 ALTER TABLE `teachers_selected_questions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_questions_10`
--

DROP TABLE IF EXISTS `user_questions_10`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_questions_10` (
  `id` int NOT NULL AUTO_INCREMENT,
  `question_path` varchar(255) NOT NULL,
  `attempt_count` int DEFAULT '1',
  `answer_content` text,
  `correctness` enum('correct','partially_correct','incorrect') DEFAULT 'correct',
  `answer_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_questions_10`
--

LOCK TABLES `user_questions_10` WRITE;
/*!40000 ALTER TABLE `user_questions_10` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_questions_10` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_questions_12`
--

DROP TABLE IF EXISTS `user_questions_12`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_questions_12` (
  `id` int NOT NULL AUTO_INCREMENT,
  `question_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `attempt_count` int DEFAULT '1',
  `answer_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `correctness` enum('correct','partially_correct','incorrect') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'correct',
  `answer_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_questions_12`
--

LOCK TABLES `user_questions_12` WRITE;
/*!40000 ALTER TABLE `user_questions_12` DISABLE KEYS */;
INSERT INTO `user_questions_12` VALUES (1,'prtsc/线性代数/大一/2019/A卷/20250320T115848',1,'A','incorrect','2025-04-11 01:10:35'),(2,'prtsc/线性代数/大一/2019/A卷/20250320T114110',1,'A','incorrect','2025-04-11 01:10:45'),(3,'prtsc/线性代数/大一/2019/A卷/20250320T115848',2,'A','correct','2025-04-11 01:10:50'),(4,'prtsc/线性代数/大一/2019/A卷/20250319T155015',1,'A','incorrect','2025-04-11 01:11:03'),(5,'prtsc/线性代数/大一/2019/A卷/20250319T155015',2,'B','incorrect','2025-04-11 01:11:08'),(6,'prtsc/线性代数/大一/2019/A卷/20250319T155015',3,'C','incorrect','2025-04-11 01:11:10'),(7,'prtsc/线性代数/大一/2019/A卷/20250319T155015',4,'D','incorrect','2025-04-11 01:11:12'),(8,'prtsc/线性代数/大一/2019/A卷/20250319T155015',5,'123','incorrect','2025-04-11 01:11:16'),(9,'prtsc/线性代数/大一/2019/A卷/20250319T155015',6,'111','correct','2025-04-11 01:11:27'),(10,'prtsc/线性代数/大一/2019/A卷/20250320T114110',2,'B','correct','2025-04-11 01:11:38'),(11,'prtsc/线性代数/大一/2019/A卷/20250320T115848',3,'D','correct','2025-04-11 01:11:47'),(12,'prtsc/线性代数/大一/2019/A卷/20250320T114110',3,'B','correct','2025-04-11 01:11:51'),(13,'prtsc/线性代数/大一/2019/A卷/20250320T115848',4,'D','correct','2025-04-11 01:14:17'),(14,'prtsc/线性代数/大一/2019/A卷/20250320T115848',5,'D','correct','2025-04-11 01:14:55'),(15,'prtsc/线性代数/大一/2019/A卷/20250320T115848',6,'D','correct','2025-04-11 02:01:00'),(16,'prtsc/线性代数/大一/2019/A卷/20250320T115848',7,'D','correct','2025-04-12 02:11:55'),(17,'/prtsc/线性代数/大一/2019/A卷/20250320T115800',1,'D','incorrect','2025-04-14 10:58:59');
/*!40000 ALTER TABLE `user_questions_12` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_questions_17`
--

DROP TABLE IF EXISTS `user_questions_17`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_questions_17` (
  `id` int NOT NULL AUTO_INCREMENT,
  `question_path` varchar(255) NOT NULL,
  `attempt_count` int DEFAULT '1',
  `answer_content` text,
  `correctness` enum('correct','partially_correct','incorrect') DEFAULT 'correct',
  `answer_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_questions_17`
--

LOCK TABLES `user_questions_17` WRITE;
/*!40000 ALTER TABLE `user_questions_17` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_questions_17` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_questions_20`
--

DROP TABLE IF EXISTS `user_questions_20`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_questions_20` (
  `id` int NOT NULL AUTO_INCREMENT,
  `question_path` varchar(255) NOT NULL,
  `attempt_count` int DEFAULT '1',
  `answer_content` text,
  `correctness` enum('correct','partially_correct','incorrect') DEFAULT 'correct',
  `answer_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_questions_20`
--

LOCK TABLES `user_questions_20` WRITE;
/*!40000 ALTER TABLE `user_questions_20` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_questions_20` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_questions_21`
--

DROP TABLE IF EXISTS `user_questions_21`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_questions_21` (
  `id` int NOT NULL AUTO_INCREMENT,
  `question_path` varchar(255) NOT NULL,
  `attempt_count` int DEFAULT '1',
  `answer_content` text,
  `correctness` enum('correct','partially_correct','incorrect') DEFAULT 'correct',
  `answer_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=86 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_questions_21`
--

LOCK TABLES `user_questions_21` WRITE;
/*!40000 ALTER TABLE `user_questions_21` DISABLE KEYS */;
INSERT INTO `user_questions_21` VALUES (1,'prtsc/线性代数/大一/2019/A卷/20250320T115848',1,'D','correct','2025-04-12 07:42:41'),(2,'prtsc/线性代数/大一/2019/A卷/20250320T115848',2,'D','correct','2025-04-12 07:59:21'),(3,'/prtsc/线性代数/大一/2019/A卷/20250319T154706',1,'D','incorrect','2025-04-12 08:45:42'),(4,'/prtsc/线性代数/大一/2019/A卷/20250319T154706',2,'D','incorrect','2025-04-12 08:53:45'),(5,'/prtsc/线性代数/大一/2019/A卷/20250319T154706',3,'C','correct','2025-04-12 08:53:52'),(6,'/prtsc/线性代数/大一/2019/A卷/20250319T154706',4,'B','incorrect','2025-04-12 08:53:59'),(7,'/prtsc/线性代数/大一/2019/A卷/20250319T154706',5,'C','correct','2025-04-12 08:54:06'),(8,'/prtsc/线性代数/大一/2019/A卷/20250319T154706',6,'C','correct','2025-04-12 09:02:17'),(9,'/prtsc/线性代数/大一/2019/A卷/20250319T154706',7,'D','incorrect','2025-04-12 09:02:22'),(10,'/prtsc/线性代数/大一/2019/A卷/20250319T154706',8,'D','incorrect','2025-04-12 09:14:10'),(11,'/prtsc/线性代数/大一/2019/A卷/20250319T154706',9,'C','correct','2025-04-12 09:15:13'),(12,'/prtsc/线性代数/大一/2019/A卷/20250319T154706',10,'A','incorrect','2025-04-12 09:18:14'),(13,'/prtsc/线性代数/大一/2019/A卷/20250319T154706',11,'D','incorrect','2025-04-12 09:18:19'),(14,'/prtsc/线性代数/大一/2019/A卷/20250319T154706',12,'C','correct','2025-04-12 09:25:02'),(15,'latex/线性代数/大一/2019/A卷/20250320T152010',1,'A','incorrect','2025-04-12 09:28:44'),(16,'latex/线性代数/大一/2019/A卷/20250320T152010',2,'A','incorrect','2025-04-12 09:29:12'),(17,'latex/线性代数/大一/2019/A卷/20250320T151711',1,'B','incorrect','2025-04-12 09:29:42'),(18,'latex/线性代数/大一/2019/A卷/20250320T151711',2,'A','incorrect','2025-04-12 09:30:02'),(19,'/prtsc/线性代数/大一/2019/A卷/20250320T115800',1,'A','correct','2025-04-12 09:37:16'),(20,'/prtsc/线性代数/大一/2019/A卷/20250320T115800',2,'B','incorrect','2025-04-12 09:38:18'),(21,'/prtsc/线性代数/大一/2019/A卷/20250319T155002',1,'C','correct','2025-04-12 09:38:24'),(22,'/prtsc/线性代数/大一/2019/A卷/20250319T154706',13,'C','correct','2025-04-12 09:38:28'),(23,'/prtsc/线性代数/大一/2019/A卷/20250319T154706',14,'C','correct','2025-04-12 09:46:55'),(24,'/prtsc/线性代数/大一/2019/A卷/20250319T155002',2,'B','incorrect','2025-04-12 09:47:09'),(25,'latex/线性代数/大一/2019/A卷/20250320T152010',3,'C','incorrect','2025-04-12 09:47:32'),(26,'/prtsc/线性代数/大一/2019/A卷/20250319T155002',3,'D','incorrect','2025-04-12 09:54:04'),(27,'/prtsc/线性代数/大一/2019/A卷/20250319T155002',4,'D','incorrect','2025-04-12 09:54:27'),(28,'/prtsc/线性代数/大一/2019/A卷/20250319T155002',5,'D','incorrect','2025-04-12 09:57:31'),(29,'/prtsc/线性代数/大一/2019/A卷/20250319T155002',6,'D','incorrect','2025-04-12 10:05:32'),(30,'/prtsc/线性代数/大一/2019/A卷/20250319T155002',7,'D','incorrect','2025-04-12 10:05:52'),(31,'/prtsc/线性代数/大一/2019/A卷/20250319T155002',8,'D','incorrect','2025-04-12 10:06:22'),(32,'/prtsc/线性代数/大一/2019/A卷/20250319T155002',9,'A','incorrect','2025-04-12 10:07:23'),(33,'/prtsc/线性代数/大一/2019/A卷/20250320T115800',3,'D','incorrect','2025-04-13 06:01:40'),(34,'prtsc/线性代数/大一/2019/A卷/20250320T115848',3,'D','correct','2025-04-13 06:02:08'),(35,'/prtsc/线性代数/大一/2019/A卷/20250320T115848',1,'D','incorrect','2025-04-13 06:17:44'),(36,'/prtsc/线性代数/大一/2019/A卷/20250320T115800',4,'D','incorrect','2025-04-13 06:20:26'),(37,'prtsc/线性代数/大一/2019/A卷/20250320T115848',4,'D','correct','2025-04-13 06:48:09'),(38,'/prtsc/线性代数/大一/2019/A卷/20250320T115800',5,'D','incorrect','2025-04-13 06:49:40'),(39,'/prtsc/线性代数/大一/2019/A卷/20250320T115800',6,'D','incorrect','2025-04-13 06:57:09'),(40,'/prtsc/线性代数/大一/2019/A卷/20250320T115800',7,'D','incorrect','2025-04-13 07:15:56'),(41,'latex/线性代数/大一/2019/A卷/20250320T152010',4,'D','incorrect','2025-04-15 05:12:03'),(42,'prtsc/线性代数/大一/2019/A卷/20250320T115848',5,'D','correct','2025-04-16 05:44:54'),(43,'latex/电磁场/大一/2019/A卷/20250412T142359',1,'D','incorrect','2025-04-18 05:25:11'),(44,'latex/电磁场/大一/2019/A卷/20250412T142023',1,'C','incorrect','2025-04-18 05:25:16'),(45,'/prtsc/电磁场/大一/2019/A卷/20250412T142023',1,'D','incorrect','2025-04-18 06:26:24'),(46,'/prtsc/电磁场/大一/2019/A卷/20250412T142023',2,'D','incorrect','2025-04-18 06:52:42'),(47,'/prtsc/电磁场/大一/2019/A卷/20250412T142023',3,'A','correct','2025-04-18 06:52:51'),(48,'/prtsc/电磁场/大一/2019/A卷/20250412T142023',4,'A','correct','2025-04-18 07:30:12'),(49,'/prtsc/电磁场/大一/2019/A卷/20250418T153631',1,'A','correct','2025-04-18 07:39:50'),(50,'/prtsc/电磁场/大一/2019/A卷/20250418T153631',2,'A','correct','2025-04-18 07:52:57'),(51,'/prtsc/电磁场/大一/2019/A卷/20250418T153631',3,'C','incorrect','2025-04-18 08:12:58'),(52,'/prtsc/电磁场/大一/2019/A卷/20250418T153631',4,'A','correct','2025-04-18 08:35:54'),(53,'/prtsc/电磁场/大一/2019/A卷/20250418T153631',5,'B','correct','2025-04-18 11:51:23'),(54,'/prtsc/电磁场/大一/2019/A卷/20250418T200144',1,'D','correct','2025-04-18 15:13:00'),(55,'/prtsc/电磁场/大一/2019/A卷/20250418T200144',2,'D','correct','2025-04-18 15:13:13'),(56,'prtsc/数学/大一/2022/期中考试/20220320T115848',1,'A','correct','2025-04-23 14:24:23'),(60,'/prtsc/电磁场/大一/2019/A卷/20250418T200446',1,'tryiderror2','incorrect','2025-04-29 07:45:48'),(61,'/prtsc/电磁场/大一/2019/A卷/20250418T200446',1,'tryiderror2','incorrect','2025-04-29 15:45:49'),(65,'latex/线性代数/大一/2019/A卷/20250421T214126',1,'A','correct','2025-04-30 05:17:17'),(66,'latex/线性代数/大一/2019/A卷/20250421T214126',2,'C','incorrect','2025-04-30 05:21:01'),(67,'latex/线性代数/大一/2019/A卷/20250421T214126',3,'C','incorrect','2025-04-30 05:25:48'),(68,'latex/线性代数/大一/2019/A卷/20250421T214126',4,'C','incorrect','2025-04-30 05:28:01'),(69,'latex/线性代数/大一/2019/A卷/20250421T214126',5,'B','incorrect','2025-04-30 05:28:26'),(70,'latex/线性代数/大一/2019/A卷/20250421T214126',6,'B','incorrect','2025-04-30 05:29:10'),(71,'latex/线性代数/大一/2019/A卷/20250421T214126',7,'B','incorrect','2025-04-30 05:31:01'),(72,'/prtsc/电磁场/大一/2019/A卷/20250418T200144',3,'D','correct','2025-05-01 13:02:26'),(73,'latex/线性代数/大一/2021/B卷/20250501T221842',2,'C','incorrect','2025-05-01 14:19:19'),(74,'latex/线性代数/大一/2019/A卷/20250502T234307',2,'A','correct','2025-05-02 15:44:07'),(75,'latex/线性代数/大一/2019/A卷/20250502T234307',3,'A','correct','2025-05-02 15:44:28'),(76,'/prtsc/电磁场/大一/2019/A卷/20250418T153631',7,'C','incorrect','2025-05-03 13:44:40'),(77,'/prtsc/线性代数/大一/2019/A卷/20250320T115800',8,'B','incorrect','2025-05-03 13:50:52'),(78,'/prtsc/线性代数/大一/2019/A卷/20250320T115800',9,'A','correct','2025-05-03 13:51:03'),(79,'/prtsc/电磁场/大一/2019/A卷/20250412T142359',1,'123','incorrect','2025-05-03 14:05:22'),(80,'/prtsc/电磁场/大一/2019/A卷/20250412T142359',2,'A','correct','2025-05-17 13:50:48'),(81,'/prtsc/线性代数/大一/2019/A卷/20250320T115800',10,'D','incorrect','2025-05-18 07:09:04'),(82,'/prtsc/线性代数/大一/2019/A卷/20250319T155002',12,'D','incorrect','2025-05-28 04:42:16'),(83,'/prtsc/线性代数/大一/2019/A卷/20250319T155002',13,'B','incorrect','2025-05-28 04:42:25'),(84,'/prtsc/线性代数/大一/2019/A卷/20250319T155002',14,'C','correct','2025-05-28 04:42:29'),(85,'/prtsc/线性代数/大一/2019/A卷/20250319T155002',10,'D','incorrect','2025-05-28 04:42:33');
/*!40000 ALTER TABLE `user_questions_21` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_questions_22`
--

DROP TABLE IF EXISTS `user_questions_22`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_questions_22` (
  `id` int NOT NULL AUTO_INCREMENT,
  `question_path` varchar(255) NOT NULL,
  `attempt_count` int DEFAULT '1',
  `answer_content` text,
  `correctness` enum('correct','partially_correct','incorrect') DEFAULT 'correct',
  `answer_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_questions_22`
--

LOCK TABLES `user_questions_22` WRITE;
/*!40000 ALTER TABLE `user_questions_22` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_questions_22` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_questions_23`
--

DROP TABLE IF EXISTS `user_questions_23`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_questions_23` (
  `id` int NOT NULL AUTO_INCREMENT,
  `question_path` varchar(255) NOT NULL,
  `attempt_count` int DEFAULT '1',
  `answer_content` text,
  `correctness` enum('correct','partially_correct','incorrect') DEFAULT 'correct',
  `answer_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_questions_23`
--

LOCK TABLES `user_questions_23` WRITE;
/*!40000 ALTER TABLE `user_questions_23` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_questions_23` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_questions_24`
--

DROP TABLE IF EXISTS `user_questions_24`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_questions_24` (
  `id` int NOT NULL AUTO_INCREMENT,
  `question_path` varchar(255) NOT NULL,
  `attempt_count` int DEFAULT '1',
  `answer_content` text,
  `correctness` enum('correct','partially_correct','incorrect') DEFAULT 'correct',
  `answer_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_questions_24`
--

LOCK TABLES `user_questions_24` WRITE;
/*!40000 ALTER TABLE `user_questions_24` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_questions_24` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_questions_25`
--

DROP TABLE IF EXISTS `user_questions_25`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_questions_25` (
  `id` int NOT NULL AUTO_INCREMENT,
  `question_path` varchar(255) NOT NULL,
  `attempt_count` int DEFAULT '1',
  `answer_content` text,
  `correctness` enum('correct','partially_correct','incorrect') DEFAULT 'correct',
  `answer_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_questions_25`
--

LOCK TABLES `user_questions_25` WRITE;
/*!40000 ALTER TABLE `user_questions_25` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_questions_25` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_questions_26`
--

DROP TABLE IF EXISTS `user_questions_26`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_questions_26` (
  `id` int NOT NULL AUTO_INCREMENT,
  `question_path` varchar(255) NOT NULL,
  `attempt_count` int DEFAULT '1',
  `answer_content` text,
  `correctness` enum('correct','partially_correct','incorrect') DEFAULT 'correct',
  `answer_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_questions_26`
--

LOCK TABLES `user_questions_26` WRITE;
/*!40000 ALTER TABLE `user_questions_26` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_questions_26` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_questions_27`
--

DROP TABLE IF EXISTS `user_questions_27`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_questions_27` (
  `id` int NOT NULL AUTO_INCREMENT,
  `question_path` varchar(255) NOT NULL,
  `attempt_count` int DEFAULT '1',
  `answer_content` text,
  `correctness` enum('correct','partially_correct','incorrect') DEFAULT 'correct',
  `answer_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_questions_27`
--

LOCK TABLES `user_questions_27` WRITE;
/*!40000 ALTER TABLE `user_questions_27` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_questions_27` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_questions_28`
--

DROP TABLE IF EXISTS `user_questions_28`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_questions_28` (
  `id` int NOT NULL AUTO_INCREMENT,
  `question_path` varchar(255) NOT NULL,
  `attempt_count` int DEFAULT '1',
  `answer_content` text,
  `correctness` enum('correct','partially_correct','incorrect') DEFAULT 'correct',
  `answer_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_questions_28`
--

LOCK TABLES `user_questions_28` WRITE;
/*!40000 ALTER TABLE `user_questions_28` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_questions_28` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_questions_29`
--

DROP TABLE IF EXISTS `user_questions_29`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_questions_29` (
  `id` int NOT NULL AUTO_INCREMENT,
  `question_path` varchar(255) NOT NULL,
  `attempt_count` int DEFAULT '1',
  `answer_content` text,
  `correctness` enum('correct','partially_correct','incorrect') DEFAULT 'correct',
  `answer_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_questions_29`
--

LOCK TABLES `user_questions_29` WRITE;
/*!40000 ALTER TABLE `user_questions_29` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_questions_29` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_questions_7`
--

DROP TABLE IF EXISTS `user_questions_7`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_questions_7` (
  `id` int NOT NULL AUTO_INCREMENT,
  `question_path` varchar(255) NOT NULL,
  `attempt_count` int DEFAULT '1',
  `answer_content` text,
  `correctness` enum('correct','partially_correct','incorrect') DEFAULT 'correct',
  `answer_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_questions_7`
--

LOCK TABLES `user_questions_7` WRITE;
/*!40000 ALTER TABLE `user_questions_7` DISABLE KEYS */;
INSERT INTO `user_questions_7` VALUES (1,'/prtsc/线性代数/大一/2019/A卷/20250318T062523',1,'B','incorrect','2025-03-18 09:49:15'),(2,'/prtsc/线性代数/大一/2019/A卷/20250318T062523',1,'A','correct','2025-03-18 09:49:20'),(3,'/prtsc/电磁场/大二/2023/A卷/20250317T145946',1,'A','correct','2025-03-18 09:50:29'),(4,'/prtsc/电磁场/大二/2023/A卷/20250317T145946',1,'B','incorrect','2025-03-18 09:50:31'),(5,'/prtsc/电磁场/大二/2023/A卷/20250317T145946',2,'B','incorrect','2025-03-18 09:53:43'),(6,'/prtsc/电磁场/大二/2023/A卷/20250317T145946',3,'C','incorrect','2025-03-18 09:53:52'),(7,'/prtsc/电磁场/大二/2023/A卷/20250317T150040',1,'B','incorrect','2025-03-18 09:54:02'),(8,'/prtsc/线性代数/大一/2019/A卷/20250318T062338',1,'C','incorrect','2025-03-18 10:34:18'),(9,'/prtsc/线性代数/大一/2019/A卷/20250318T062338',2,'C','incorrect','2025-03-18 10:41:27'),(10,'/prtsc/线性代数/大一/2019/A卷/20250318T104140',1,'B','incorrect','2025-03-18 10:42:26'),(11,'/prtsc/线性代数/大一/2019/A卷/20250318T131950',1,'B','incorrect','2025-03-18 13:19:59'),(12,'/prtsc/线性代数/大一/2019/A卷/20250318T131932',1,'A','correct','2025-03-19 06:35:54'),(13,'/prtsc/线性代数/大一/2019/A卷/20250318T131941',1,'A','correct','2025-03-19 06:35:56');
/*!40000 ALTER TABLE `user_questions_7` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_questions_8`
--

DROP TABLE IF EXISTS `user_questions_8`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_questions_8` (
  `id` int NOT NULL AUTO_INCREMENT,
  `question_path` varchar(255) NOT NULL,
  `attempt_count` int DEFAULT '1',
  `answer_content` text,
  `correctness` enum('correct','partially_correct','incorrect') DEFAULT 'correct',
  `answer_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_questions_8`
--

LOCK TABLES `user_questions_8` WRITE;
/*!40000 ALTER TABLE `user_questions_8` DISABLE KEYS */;
INSERT INTO `user_questions_8` VALUES (1,'/prtsc/线性代数/大一/2019/A卷/20250318T061954',1,'A','correct','2025-03-18 10:14:31'),(2,'/prtsc/线性代数/大一/2019/A卷/20250318T061954',2,'B','incorrect','2025-03-18 10:14:32'),(3,'/prtsc/线性代数/大一/2019/A卷/20250318T061954',3,'D','incorrect','2025-03-18 10:14:33'),(4,'/prtsc/线性代数/大一/2019/A卷/20250319T045225',1,'A','correct','2025-03-19 04:53:26'),(5,'/prtsc/线性代数/大一/2019/A卷/20250319T045225',2,'B','incorrect','2025-03-19 04:53:28'),(6,'/prtsc/线性代数/大一/2019/A卷/20250318T131941',1,'B','incorrect','2025-03-19 06:19:25'),(7,'/prtsc/线性代数/大一/2019/A卷/20250318T131941',2,'A','correct','2025-03-19 06:19:28'),(8,'prtsc/线性代数/大一/2019/A卷/20250319T154310',1,'A','correct','2025-03-20 10:21:32'),(9,'prtsc/线性代数/大一/2019/A卷/20250319T155015',1,'B','incorrect','2025-03-20 10:21:40'),(10,'prtsc/线性代数/大一/2019/A卷/20250319T155015',2,'A','correct','2025-03-20 10:21:42'),(11,'prtsc/线性代数/大一/2019/A卷/20250319T155015',3,'111','incorrect','2025-03-20 10:21:47'),(12,'prtsc/线性代数/大一/2019/A卷/20250320T115848',1,'D','incorrect','2025-03-20 11:59:06'),(13,'prtsc/线性代数/大一/2019/A卷/20250320T114110',1,'D','incorrect','2025-03-20 11:59:12'),(14,'/prtsc/线性代数/大一/2022/A卷/20250320T143708',1,'A','correct','2025-03-20 14:37:59'),(15,'virtual/latex/线性代数/大一/2022/A卷/20250320T143744',1,'B','incorrect','2025-03-20 14:38:03'),(16,'virtual/latex/线性代数/大一/2022/A卷/20250320T143744',2,'B','incorrect','2025-03-20 14:38:16'),(17,'virtual/latex/线性代数/大一/2022/A卷/20250320T143744',3,'B','incorrect','2025-03-20 14:38:29'),(18,'virtual/latex/线性代数/大一/2022/A卷/20250320T143744',4,'B','correct','2025-03-20 15:02:13'),(19,'virtual/latex/线性代数/大一/2022/A卷/20250320T143744',5,'C','incorrect','2025-03-20 15:02:15'),(20,'virtual/latex/线性代数/大一/2022/A卷/20250320T143744',6,'B','correct','2025-03-20 15:02:19'),(21,'virtual/latex/线性代数/大一/2022/A卷/20250320T143744',7,'A','incorrect','2025-03-20 15:02:21'),(22,'virtual/latex/线性代数/大一/2022/A卷/20250320T143744',8,'A','incorrect','2025-03-20 15:02:29'),(23,'/prtsc/线性代数/大一/2022/A卷/20250320T143708',2,'A','correct','2025-03-20 15:07:47'),(24,'/prtsc/线性代数/大一/2022/A卷/20250320T143708',3,'B','incorrect','2025-03-20 15:07:49'),(25,'virtual/latex/线性代数/大一/2022/A卷/20250320T143744',9,'A','incorrect','2025-03-20 15:07:51'),(26,'virtual/latex/线性代数/大一/2022/A卷/20250320T143744',10,'B','correct','2025-03-20 15:07:53'),(27,'/prtsc/线性代数/大一/2019/A卷/20250319T154706',1,'B','incorrect','2025-03-20 15:08:05'),(28,'/prtsc/线性代数/大一/2019/A卷/20250319T154706',2,'C','correct','2025-03-20 15:08:06'),(29,'/prtsc/线性代数/大一/2019/A卷/20250320T114110',1,'A','correct','2025-03-20 15:08:12'),(30,'prtsc/线性代数/大一/2019/A卷/20250320T115848',2,'D','correct','2025-03-20 15:08:20'),(31,'prtsc/线性代数/大一/2019/A卷/20250320T115848',3,'C','incorrect','2025-03-20 15:08:22'),(32,'prtsc/线性代数/大一/2019/A卷/20250320T115848',4,'D','correct','2025-03-20 15:08:26'),(33,'prtsc/线性代数/大一/2019/A卷/20250320T115848',5,'A','incorrect','2025-03-20 15:08:32'),(34,'prtsc/线性代数/大一/2019/A卷/20250319T155015',4,'112','incorrect','2025-03-20 15:08:42'),(35,'prtsc/线性代数/大一/2019/A卷/20250319T155015',5,'111','correct','2025-03-20 15:08:44');
/*!40000 ALTER TABLE `user_questions_8` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_role_mapping`
--

DROP TABLE IF EXISTS `user_role_mapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_role_mapping` (
  `id` int NOT NULL AUTO_INCREMENT,
  `teacher_user_id` int NOT NULL,
  `student_user_id` int NOT NULL,
  `role` enum('admin','teacher','assistant','student') NOT NULL DEFAULT 'student',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `teacher_user_id` (`teacher_user_id`),
  UNIQUE KEY `student_user_id` (`student_user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_role_mapping`
--

LOCK TABLES `user_role_mapping` WRITE;
/*!40000 ALTER TABLE `user_role_mapping` DISABLE KEYS */;
INSERT INTO `user_role_mapping` VALUES (1,6,12,'teacher','2025-04-04 11:19:31','2025-04-04 11:19:31'),(2,11,17,'assistant','2025-04-06 04:54:53','2025-04-06 04:54:53'),(3,12,22,'assistant','2025-04-06 07:30:15','2025-04-06 07:30:15'),(4,13,24,'assistant','2025-04-30 11:35:48','2025-04-30 11:35:48');
/*!40000 ALTER TABLE `user_role_mapping` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `phone` varchar(20) DEFAULT NULL,
  `school` varchar(255) DEFAULT NULL,
  `classNumber` varchar(50) DEFAULT NULL,
  `studentId` varchar(50) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `wechat` varchar(100) DEFAULT NULL,
  `registerTime` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `lastLoginTime` timestamp NULL DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `studentId` (`studentId`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'134','123','123','123','123','123','2025-03-16 14:49:18',NULL,NULL,''),(2,'13439225345','bypt','2023211104','2023210100','张岩松','zhangandwhite920','2025-03-17 11:11:34',NULL,NULL,''),(3,'123456@qq.com','string','string','string','string','string','2025-03-18 07:06:24',NULL,NULL,''),(5,'1','string','string','string612','string','string','2025-03-18 07:08:07',NULL,NULL,''),(7,'13439225345','bypt','2023211104','100','张岩松','zhangandwhite920','2025-03-18 09:27:25',NULL,'100@qq.com',''),(8,'13439225345','bypt','2023211104','101','张岩松','zhangandwhite920','2025-03-18 10:13:55',NULL,'101@qq.com',''),(10,'123','','','','123','','2025-04-04 06:11:19','2025-04-04 06:11:29','123@qq.com','$2b$10$f/orNNbfRPJy4k8/D0o1pO.u7SQK57k0o5kWNjC7I7JNuAXBsfIza'),(12,NULL,'系统',NULL,'ADMIN001','系统管理员',NULL,'2025-04-04 11:16:28','2025-04-05 05:26:50','admin@community.system','$2b$10$a/ACPkWFqpTgk.xI8.VAdu9DtCGlNfoi.mDEDoi/Zg6TmayXRFEq2'),(17,'','bypt','','TA101','张岩松','','2025-04-06 04:54:53',NULL,'TA101@qq.com','$2b$10$ubv8qyiakd3oLVqwMvIkXOMtlsihe1mplrp/xVPIH4ECAh7MmuYEG'),(20,'134','','','103','张岩松','','2025-04-06 07:28:14','2025-04-06 07:28:28','103@qq.com','$2b$10$gqHFvoDUWa5uACju/idafOkvEddopDLpVjJzbQL8h3jAy7gF67sGq'),(21,'104','bupt','','104','张岩松','','2025-04-06 07:29:55','2025-05-31 09:31:48','104@qq.com','$2b$10$wQ/pvRqxMYOEdjIH7gBgCuzoU/LXvzfEpKVXcGND0SZIlCmWkaq8i'),(22,'0417','bupt','1029','TA104','张岩松','04171029','2025-04-06 07:30:15','2025-04-17 02:25:44','TA104@qq.com','$2b$10$eK2HMBmlukjoW1MuH3tmpOMspQkISiuoz.KPGjz10ZjkqU0vECi2S'),(23,'105','but','104','105','zys','Zhang','2025-04-17 02:00:38',NULL,'105@qq.com','$2b$10$YdRsfMwlcFN/oz0reQrDYu11f9Wlju07VFlI599SSR4zUi72bO5te'),(24,'106','1','1','106','106','106','2025-04-30 10:28:01',NULL,'106temp@qq.com','$2b$10$da0w0Zkf5kxVs6LGKeMjTe8o2MlPI0mUrhpDOBpGPccSe7gJ/01Ta'),(25,'107','','','107','107','107','2025-04-30 12:33:32',NULL,'107temp@qq.com','$2b$10$pmzBRzvX/MbWYMyHrbbThe6AFI3DhuizmfwdHK7N42DoTRmlY9rcC'),(26,'108','','108','108','108','','2025-04-30 13:08:36',NULL,'108temp@qq.com','$2b$10$NshXRuUGueqO9vPNKHf4K.wGw5FPoZ0LX5JSp.U6fTXd02QR2S5OO'),(27,'109','','109','109','109','','2025-04-30 13:13:36',NULL,'109@qq.com','$2b$10$p6Y55vFcbDYeYpv2dAhGQuLB9z0OCXjrmlJOv7b2MvhX47CVdS9zO'),(28,'110','110','','110','110','','2025-04-30 13:21:27',NULL,'110@qq.com','$2b$10$RYw78t2ru2W.dH0BWRJKgezzB5rZ7FghdlAARjaeecL4tSx2mN8.K'),(29,'111','','','111','111','','2025-04-30 13:52:54',NULL,'111@qq.com','$2b$10$nuVWRXbwdTmii21lTHjbpexbE17DDycQ9BDBmwupKLOLZJ/O2ArMi');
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

-- Dump completed on 2025-06-04  5:14:18
