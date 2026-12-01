-- MySQL dump 10.13  Distrib 8.4.3, for Win64 (x86_64)
--
-- Host: localhost    Database: gearora
-- ------------------------------------------------------
-- Server version	8.4.3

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
-- Table structure for table `activity_logs`
--

DROP TABLE IF EXISTS `activity_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `activity_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned DEFAULT NULL,
  `action` varchar(96) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subject_id` bigint unsigned DEFAULT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `properties` json DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `activity_logs_user_id_foreign` (`user_id`),
  KEY `activity_logs_subject_type_subject_id_index` (`subject_type`,`subject_id`),
  KEY `activity_logs_action_index` (`action`),
  KEY `activity_logs_created_at_index` (`created_at`),
  CONSTRAINT `activity_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activity_logs`
--

LOCK TABLES `activity_logs` WRITE;
/*!40000 ALTER TABLE `activity_logs` DISABLE KEYS */;
INSERT INTO `activity_logs` VALUES (1,1,'auth.registered','App\\Models\\User',1,'Akun pelanggan baru terdaftar.','{\"email\": \"hhhhh@gmail.com\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36','2026-11-25 22:00:45'),(2,1,'sales_order.created','App\\Models\\SalesOrder',1,'Sales order GRS-20261126-DLBU dibuat.','{\"total\": 1200000, \"method\": \"transfer\", \"order_code\": \"GRS-20261126-DLBU\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36','2026-11-25 22:01:49'),(3,1,'auth.login','App\\Models\\User',1,'Pelanggan masuk.','{\"email\": \"hhhhh@gmail.com\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36','2026-11-29 07:56:18'),(4,1,'auth.logout','App\\Models\\User',1,'Pelanggan keluar.','[]','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36','2026-11-29 08:55:31');
/*!40000 ALTER TABLE `activity_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `additional_charges`
--

DROP TABLE IF EXISTS `additional_charges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `additional_charges` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `charge_code` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rental_order_id` bigint unsigned NOT NULL,
  `rental_asset_id` bigint unsigned DEFAULT NULL,
  `inspection_id` bigint unsigned DEFAULT NULL,
  `type` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reason` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` bigint unsigned NOT NULL,
  `deposit_offset_amount` bigint unsigned NOT NULL DEFAULT '0',
  `outstanding_amount` bigint unsigned NOT NULL DEFAULT '0',
  `evidence_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending_approval',
  `payment_status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unpaid',
  `created_by` bigint unsigned DEFAULT NULL,
  `approved_by` bigint unsigned DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `rejected_by` bigint unsigned DEFAULT NULL,
  `rejected_at` timestamp NULL DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `additional_charges_charge_code_unique` (`charge_code`),
  KEY `additional_charges_rental_asset_id_foreign` (`rental_asset_id`),
  KEY `additional_charges_inspection_id_foreign` (`inspection_id`),
  KEY `additional_charges_created_by_foreign` (`created_by`),
  KEY `additional_charges_approved_by_foreign` (`approved_by`),
  KEY `additional_charges_rejected_by_foreign` (`rejected_by`),
  KEY `additional_charges_rental_order_id_status_index` (`rental_order_id`,`status`),
  KEY `additional_charges_type_index` (`type`),
  KEY `additional_charges_status_index` (`status`),
  CONSTRAINT `additional_charges_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `additional_charges_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `additional_charges_inspection_id_foreign` FOREIGN KEY (`inspection_id`) REFERENCES `inspections` (`id`) ON DELETE SET NULL,
  CONSTRAINT `additional_charges_rejected_by_foreign` FOREIGN KEY (`rejected_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `additional_charges_rental_asset_id_foreign` FOREIGN KEY (`rental_asset_id`) REFERENCES `rental_assets` (`id`) ON DELETE SET NULL,
  CONSTRAINT `additional_charges_rental_order_id_foreign` FOREIGN KEY (`rental_order_id`) REFERENCES `rental_orders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `additional_charges`
--

LOCK TABLES `additional_charges` WRITE;
/*!40000 ALTER TABLE `additional_charges` DISABLE KEYS */;
/*!40000 ALTER TABLE `additional_charges` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `icon` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `sort_order` smallint unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `categories_slug_unique` (`slug`),
  KEY `categories_is_active_index` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Backpack & Carrier','backpack-carrier',NULL,'bag',NULL,1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(2,'Flashlight','flashlight',NULL,'light',NULL,1,1,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(3,'Gloves','gloves',NULL,'glove',NULL,1,2,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(4,'Hat','hat',NULL,'hat',NULL,1,3,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(5,'Headlamp','headlamp',NULL,'light',NULL,1,4,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(6,'Hiking Shoes','hiking-shoes',NULL,'shoe',NULL,1,5,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(7,'Jacket','jacket',NULL,'jacket',NULL,1,6,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(8,'Sleeping Bag','sleeping-bag',NULL,'package',NULL,1,7,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(9,'Stove Portable','stove-portable',NULL,'fire',NULL,1,8,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(10,'Tenda','tenda',NULL,'tent',NULL,1,9,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(11,'Tracking Pole','tracking-pole',NULL,'pole',NULL,1,10,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(12,'Trail Run Shoes','trail-run-shoes',NULL,'shoe',NULL,1,11,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(13,'Tripod','tripod',NULL,'camera',NULL,1,12,'2026-11-22 12:37:32','2026-11-22 12:37:32');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `deposit_transactions`
--

DROP TABLE IF EXISTS `deposit_transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `deposit_transactions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `transaction_code` varchar(48) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deposit_id` bigint unsigned NOT NULL,
  `type` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` bigint unsigned NOT NULL,
  `balance_after` bigint unsigned NOT NULL DEFAULT '0',
  `reason` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `evidence_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` bigint unsigned DEFAULT NULL,
  `approved_by` bigint unsigned DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `deposit_transactions_transaction_code_unique` (`transaction_code`),
  KEY `deposit_transactions_created_by_foreign` (`created_by`),
  KEY `deposit_transactions_approved_by_foreign` (`approved_by`),
  KEY `deposit_transactions_deposit_id_type_index` (`deposit_id`,`type`),
  KEY `deposit_transactions_type_index` (`type`),
  CONSTRAINT `deposit_transactions_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `deposit_transactions_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `deposit_transactions_deposit_id_foreign` FOREIGN KEY (`deposit_id`) REFERENCES `deposits` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `deposit_transactions`
--

LOCK TABLES `deposit_transactions` WRITE;
/*!40000 ALTER TABLE `deposit_transactions` DISABLE KEYS */;
/*!40000 ALTER TABLE `deposit_transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `deposits`
--

DROP TABLE IF EXISTS `deposits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `deposits` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `rental_order_id` bigint unsigned NOT NULL,
  `customer_id` bigint unsigned NOT NULL,
  `required_amount` bigint unsigned NOT NULL DEFAULT '0',
  `collected_amount` bigint unsigned NOT NULL DEFAULT '0',
  `deducted_amount` bigint unsigned NOT NULL DEFAULT '0',
  `refunded_amount` bigint unsigned NOT NULL DEFAULT '0',
  `forfeited_amount` bigint unsigned NOT NULL DEFAULT '0',
  `outstanding_amount` bigint unsigned NOT NULL DEFAULT '0',
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `held_at` timestamp NULL DEFAULT NULL,
  `settled_at` timestamp NULL DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `deposits_rental_order_id_unique` (`rental_order_id`),
  KEY `deposits_customer_id_foreign` (`customer_id`),
  KEY `deposits_status_index` (`status`),
  CONSTRAINT `deposits_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `deposits_rental_order_id_foreign` FOREIGN KEY (`rental_order_id`) REFERENCES `rental_orders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `deposits`
--

LOCK TABLES `deposits` WRITE;
/*!40000 ALTER TABLE `deposits` DISABLE KEYS */;
/*!40000 ALTER TABLE `deposits` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `equipment_guides`
--

DROP TABLE IF EXISTS `equipment_guides`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipment_guides` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `guide_category_id` bigint unsigned DEFAULT NULL,
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(220) COLLATE utf8mb4_unicode_ci NOT NULL,
  `excerpt` text COLLATE utf8mb4_unicode_ci,
  `content` longtext COLLATE utf8mb4_unicode_ci,
  `content_format` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'markdown',
  `cover_image_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `is_featured` tinyint(1) NOT NULL DEFAULT '0',
  `author_id` bigint unsigned DEFAULT NULL,
  `publisher_id` bigint unsigned DEFAULT NULL,
  `published_at` timestamp NULL DEFAULT NULL,
  `seo_title` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `seo_description` varchar(320) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `equipment_guides_slug_unique` (`slug`),
  KEY `equipment_guides_guide_category_id_foreign` (`guide_category_id`),
  KEY `equipment_guides_author_id_foreign` (`author_id`),
  KEY `equipment_guides_publisher_id_foreign` (`publisher_id`),
  KEY `guides_status_published_index` (`status`,`published_at`),
  KEY `equipment_guides_status_index` (`status`),
  KEY `equipment_guides_published_at_index` (`published_at`),
  CONSTRAINT `equipment_guides_author_id_foreign` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `equipment_guides_guide_category_id_foreign` FOREIGN KEY (`guide_category_id`) REFERENCES `guide_categories` (`id`) ON DELETE SET NULL,
  CONSTRAINT `equipment_guides_publisher_id_foreign` FOREIGN KEY (`publisher_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipment_guides`
--

LOCK TABLES `equipment_guides` WRITE;
/*!40000 ALTER TABLE `equipment_guides` DISABLE KEYS */;
INSERT INTO `equipment_guides` VALUES (1,1,'Memilih Tenda Sesuai Kondisi (Demo)','memilih-tenda-sesuai-kondisi-demo','Panduan ringkas membaca spesifikasi tenda sebelum menyewa.','# Memilih Tenda\n\nPerhatikan jumlah orang, cuaca, dan bobot.\n\n## Tips\n\n- Sesuaikan kapasitas dengan peserta\n- Cek lapisan anti air\n','markdown',NULL,'published',0,NULL,NULL,'2026-11-22 12:35:19',NULL,NULL,'2026-11-22 12:35:19','2026-11-22 12:35:19'),(2,2,'Merawat Sleeping Bag (Demo)','merawat-sleeping-bag-demo','Langkah sederhana menjaga kehangatan dan kebersihan.','# Merawat Sleeping Bag\n\nKeringkan sebelum disimpan dan hindari sinar matahari langsung.\n','markdown',NULL,'published',0,NULL,NULL,'2026-11-22 12:35:19',NULL,NULL,'2026-11-22 12:35:19','2026-11-22 12:35:19');
/*!40000 ALTER TABLE `equipment_guides` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `guide_categories`
--

DROP TABLE IF EXISTS `guide_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `guide_categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `sort_order` int unsigned NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `guide_categories_slug_unique` (`slug`),
  KEY `guide_categories_is_active_index` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guide_categories`
--

LOCK TABLES `guide_categories` WRITE;
/*!40000 ALTER TABLE `guide_categories` DISABLE KEYS */;
INSERT INTO `guide_categories` VALUES (1,'Dasar Camping','dasar-camping','Mulai dari memilih tenda sampai mendirikan shelter. (Demo)',1,1,'2026-11-22 12:35:19','2026-11-22 12:35:19'),(2,'Perawatan Gear','perawatan-gear','Cara merawat dan menyimpan perlengkapan. (Demo)',2,1,'2026-11-22 12:35:19','2026-11-22 12:35:19'),(3,'Keselamatan','keselamatan','Persiapan dan keselamatan di alam terbuka. (Demo)',3,1,'2026-11-22 12:35:19','2026-11-22 12:35:19');
/*!40000 ALTER TABLE `guide_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `guide_sources`
--

DROP TABLE IF EXISTS `guide_sources`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `guide_sources` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `equipment_guide_id` bigint unsigned NOT NULL,
  `source_title` varchar(240) COLLATE utf8mb4_unicode_ci NOT NULL,
  `publisher` varchar(160) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `source_url` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `accessed_at` date DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `guide_sources_equipment_guide_id_index` (`equipment_guide_id`),
  CONSTRAINT `guide_sources_equipment_guide_id_foreign` FOREIGN KEY (`equipment_guide_id`) REFERENCES `equipment_guides` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guide_sources`
--

LOCK TABLES `guide_sources` WRITE;
/*!40000 ALTER TABLE `guide_sources` DISABLE KEYS */;
/*!40000 ALTER TABLE `guide_sources` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inspection_photos`
--

DROP TABLE IF EXISTS `inspection_photos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inspection_photos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `inspection_id` bigint unsigned NOT NULL,
  `path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `caption` varchar(160) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `inspection_photos_inspection_id_foreign` (`inspection_id`),
  CONSTRAINT `inspection_photos_inspection_id_foreign` FOREIGN KEY (`inspection_id`) REFERENCES `inspections` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inspection_photos`
--

LOCK TABLES `inspection_photos` WRITE;
/*!40000 ALTER TABLE `inspection_photos` DISABLE KEYS */;
/*!40000 ALTER TABLE `inspection_photos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inspections`
--

DROP TABLE IF EXISTS `inspections`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inspections` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `rental_asset_id` bigint unsigned NOT NULL,
  `rental_order_id` bigint unsigned NOT NULL,
  `rental_asset_assignment_id` bigint unsigned DEFAULT NULL,
  `stage` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `condition_before` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `condition_after` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `completeness_status` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `damage_description` text COLLATE utf8mb4_unicode_ci,
  `missing_items` json DEFAULT NULL,
  `result` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pass',
  `inspected_by` bigint unsigned DEFAULT NULL,
  `inspected_at` timestamp NULL DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `inspections_rental_asset_id_foreign` (`rental_asset_id`),
  KEY `inspections_rental_asset_assignment_id_foreign` (`rental_asset_assignment_id`),
  KEY `inspections_inspected_by_foreign` (`inspected_by`),
  KEY `inspections_rental_order_id_stage_index` (`rental_order_id`,`stage`),
  KEY `inspections_stage_index` (`stage`),
  KEY `inspections_result_index` (`result`),
  CONSTRAINT `inspections_inspected_by_foreign` FOREIGN KEY (`inspected_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `inspections_rental_asset_assignment_id_foreign` FOREIGN KEY (`rental_asset_assignment_id`) REFERENCES `rental_asset_assignments` (`id`) ON DELETE SET NULL,
  CONSTRAINT `inspections_rental_asset_id_foreign` FOREIGN KEY (`rental_asset_id`) REFERENCES `rental_assets` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `inspections_rental_order_id_foreign` FOREIGN KEY (`rental_order_id`) REFERENCES `rental_orders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inspections`
--

LOCK TABLES `inspections` WRITE;
/*!40000 ALTER TABLE `inspections` DISABLE KEYS */;
/*!40000 ALTER TABLE `inspections` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2026_11_17_000100_create_roles_table',1),(5,'2026_11_17_000200_create_permissions_table',1),(6,'2026_11_17_000300_create_permission_role_table',1),(7,'2026_11_17_000400_create_role_user_table',1),(8,'2026_11_17_000500_add_profile_fields_to_users_table',1),(9,'2026_11_17_000600_create_activity_logs_table',1),(10,'2026_11_17_000700_create_settings_table',1),(11,'2026_11_17_000800_create_categories_table',1),(12,'2026_11_17_000900_create_products_table',1),(13,'2026_11_17_001000_create_product_variants_table',1),(14,'2026_11_17_001100_create_product_images_table',1),(15,'2026_11_17_001200_create_rental_assets_table',1),(16,'2026_11_17_001300_create_stock_movements_table',1),(17,'2026_11_17_001400_create_rental_orders_table',1),(18,'2026_11_17_001500_create_rental_order_items_table',1),(19,'2026_11_17_001600_create_rental_asset_assignments_table',1),(20,'2026_11_17_001700_create_payments_table',1),(21,'2026_11_18_000100_expand_payment_columns',1),(22,'2026_11_18_000200_expand_order_and_asset_status',1),(23,'2026_11_18_000300_add_lifecycle_to_assignments',1),(24,'2026_11_18_000400_create_payment_attempts_table',1),(25,'2026_11_18_000500_create_payment_webhook_events_table',1),(26,'2026_11_18_000600_create_refunds_table',1),(27,'2026_11_18_000700_create_deposits_table',1),(28,'2026_11_18_000800_create_deposit_transactions_table',1),(29,'2026_11_18_000900_create_rental_handovers_table',1),(30,'2026_11_18_001000_create_rental_handover_items_table',1),(31,'2026_11_18_001100_create_rental_returns_table',1),(32,'2026_11_18_001200_create_rental_return_items_table',1),(33,'2026_11_18_001300_create_inspections_table',1),(34,'2026_11_18_001400_create_inspection_photos_table',1),(35,'2026_11_18_001500_create_additional_charges_table',1),(36,'2026_11_18_001600_create_payment_proofs_table',1),(37,'2026_11_19_000100_create_trip_recommendation_rules_table',1),(38,'2026_11_19_000200_create_guide_categories_table',1),(39,'2026_11_19_000300_create_equipment_guides_table',1),(40,'2026_11_19_000400_create_guide_sources_table',1),(41,'2026_11_19_001000_create_sales_orders_table',1),(42,'2026_11_19_001100_create_sales_order_items_table',1),(43,'2026_11_19_001200_create_sales_stock_reservations_table',1),(44,'2026_11_19_001300_create_sales_payments_table',1),(45,'2026_11_19_001400_create_sales_payment_attempts_table',1),(46,'2026_11_20_000000_add_required_experience_levels_to_trip_recommendation_rules_table',1),(47,'2026_11_20_000100_create_trip_packages_table',1),(48,'2026_11_20_000200_add_is_featured_to_equipment_guides_table',1),(49,'2026_11_21_000100_add_departure_time_to_trip_packages_table',2);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment_attempts`
--

DROP TABLE IF EXISTS `payment_attempts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_attempts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `payment_id` bigint unsigned NOT NULL,
  `rental_order_id` bigint unsigned NOT NULL,
  `provider` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `provider_order_id` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `provider_transaction_id` varchar(128) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `provider_payment_type` varchar(48) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `fraud_status` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gross_amount` bigint unsigned NOT NULL,
  `currency` varchar(8) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'IDR',
  `snap_token` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `redirect_url` text COLLATE utf8mb4_unicode_ci,
  `idempotency_key` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `paid_at` timestamp NULL DEFAULT NULL,
  `failed_at` timestamp NULL DEFAULT NULL,
  `provider_metadata` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `payment_attempts_provider_order_id_unique` (`provider_order_id`),
  UNIQUE KEY `attempt_payment_idempotency_unique` (`payment_id`,`idempotency_key`),
  UNIQUE KEY `payment_attempts_provider_transaction_id_unique` (`provider_transaction_id`),
  KEY `payment_attempts_rental_order_id_foreign` (`rental_order_id`),
  KEY `payment_attempts_payment_id_status_index` (`payment_id`,`status`),
  KEY `payment_attempts_status_index` (`status`),
  CONSTRAINT `payment_attempts_payment_id_foreign` FOREIGN KEY (`payment_id`) REFERENCES `payments` (`id`) ON DELETE CASCADE,
  CONSTRAINT `payment_attempts_rental_order_id_foreign` FOREIGN KEY (`rental_order_id`) REFERENCES `rental_orders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_attempts`
--

LOCK TABLES `payment_attempts` WRITE;
/*!40000 ALTER TABLE `payment_attempts` DISABLE KEYS */;
/*!40000 ALTER TABLE `payment_attempts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment_proofs`
--

DROP TABLE IF EXISTS `payment_proofs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_proofs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `payment_id` bigint unsigned NOT NULL,
  `path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference` varchar(160) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'submitted',
  `submitted_by` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `payment_proofs_submitted_by_foreign` (`submitted_by`),
  KEY `payment_proofs_payment_id_created_at_index` (`payment_id`,`created_at`),
  CONSTRAINT `payment_proofs_payment_id_foreign` FOREIGN KEY (`payment_id`) REFERENCES `payments` (`id`) ON DELETE CASCADE,
  CONSTRAINT `payment_proofs_submitted_by_foreign` FOREIGN KEY (`submitted_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_proofs`
--

LOCK TABLES `payment_proofs` WRITE;
/*!40000 ALTER TABLE `payment_proofs` DISABLE KEYS */;
/*!40000 ALTER TABLE `payment_proofs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment_webhook_events`
--

DROP TABLE IF EXISTS `payment_webhook_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_webhook_events` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `provider` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `provider_order_id` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `provider_transaction_id` varchar(128) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `event_hash` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notification_status` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `processing_status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'received',
  `payload_safe` json DEFAULT NULL,
  `received_at` timestamp NULL DEFAULT NULL,
  `processed_at` timestamp NULL DEFAULT NULL,
  `failure_reason` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `payment_webhook_events_event_hash_unique` (`event_hash`),
  KEY `payment_webhook_events_provider_order_id_index` (`provider_order_id`),
  KEY `payment_webhook_events_processing_status_index` (`processing_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_webhook_events`
--

LOCK TABLES `payment_webhook_events` WRITE;
/*!40000 ALTER TABLE `payment_webhook_events` DISABLE KEYS */;
/*!40000 ALTER TABLE `payment_webhook_events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `rental_order_id` bigint unsigned NOT NULL,
  `method` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'transfer',
  `amount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `rental_amount` bigint unsigned DEFAULT NULL,
  `deposit_amount` bigint unsigned DEFAULT NULL,
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unpaid',
  `proof_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reference` varchar(160) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `customer_note` text COLLATE utf8mb4_unicode_ci,
  `verification_note` text COLLATE utf8mb4_unicode_ci,
  `verified_by` bigint unsigned DEFAULT NULL,
  `verified_at` timestamp NULL DEFAULT NULL,
  `settled_at` timestamp NULL DEFAULT NULL,
  `proof_submitted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `payments_verified_by_foreign` (`verified_by`),
  KEY `payments_rental_order_id_status_index` (`rental_order_id`,`status`),
  KEY `payments_status_index` (`status`),
  CONSTRAINT `payments_rental_order_id_foreign` FOREIGN KEY (`rental_order_id`) REFERENCES `rental_orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `payments_verified_by_foreign` FOREIGN KEY (`verified_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permission_role`
--

DROP TABLE IF EXISTS `permission_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permission_role` (
  `permission_id` bigint unsigned NOT NULL,
  `role_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`role_id`),
  KEY `permission_role_role_id_foreign` (`role_id`),
  CONSTRAINT `permission_role_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `permission_role_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permission_role`
--

LOCK TABLES `permission_role` WRITE;
/*!40000 ALTER TABLE `permission_role` DISABLE KEYS */;
INSERT INTO `permission_role` VALUES (1,1),(2,1),(3,1),(4,1),(5,1),(6,1),(7,1),(8,1),(9,1),(10,1),(11,1),(12,1),(13,1),(14,1),(15,1),(16,1),(17,1),(18,1),(19,1),(20,1),(21,1),(22,1),(23,1),(24,1),(25,1),(26,1),(27,1),(28,1),(29,1),(30,1),(31,1),(32,1),(33,1),(34,1),(35,1),(36,1),(37,1),(38,1),(39,1),(40,1),(41,1),(42,1),(43,1),(44,1),(45,1),(46,1),(47,1),(48,1),(49,1),(50,1),(51,1),(52,1),(53,1),(54,1),(55,1),(56,1),(57,1),(58,1),(59,1),(60,1),(61,1),(62,1),(63,1),(64,1),(65,1),(66,1),(67,1),(68,1),(1,2),(2,2),(4,2),(6,2),(7,2),(8,2),(9,2),(10,2),(11,2),(12,2),(13,2),(14,2),(15,2),(16,2),(17,2),(18,2),(19,2),(20,2),(21,2),(22,2),(23,2),(24,2),(25,2),(26,2),(27,2),(28,2),(29,2),(30,2),(31,2),(32,2),(33,2),(34,2),(35,2),(36,2),(37,2),(38,2),(39,2),(40,2),(41,2),(42,2),(43,2),(44,2),(45,2),(46,2),(47,2),(48,2),(49,2),(50,2),(51,2),(52,2),(53,2),(54,2),(55,2),(56,2),(57,2),(58,2),(59,2),(60,2),(61,2),(62,2),(63,2),(64,2),(65,2),(66,2),(67,2),(68,2),(1,3),(6,3),(10,3),(15,3),(16,3),(17,3),(18,3),(19,3),(21,3),(28,3),(29,3),(31,3),(32,3),(39,3),(40,3);
/*!40000 ALTER TABLE `permission_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permissions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `label` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `group` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permissions_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=69 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permissions`
--

LOCK TABLES `permissions` WRITE;
/*!40000 ALTER TABLE `permissions` DISABLE KEYS */;
INSERT INTO `permissions` VALUES (1,'dashboard.view','Melihat dashboard','dashboard','2026-11-22 12:35:18','2026-11-22 12:35:18'),(2,'users.view','Melihat pengguna','users','2026-11-22 12:35:18','2026-11-22 12:35:18'),(3,'users.create','Membuat pengguna','users','2026-11-22 12:35:18','2026-11-22 12:35:18'),(4,'users.update','Mengubah pengguna','users','2026-11-22 12:35:18','2026-11-22 12:35:18'),(5,'users.manage_roles','Mengatur role & permission','users','2026-11-22 12:35:18','2026-11-22 12:35:18'),(6,'categories.view','Melihat kategori','categories','2026-11-22 12:35:18','2026-11-22 12:35:18'),(7,'categories.create','Membuat kategori','categories','2026-11-22 12:35:18','2026-11-22 12:35:18'),(8,'categories.update','Mengubah kategori','categories','2026-11-22 12:35:18','2026-11-22 12:35:18'),(9,'categories.delete','Menonaktifkan kategori','categories','2026-11-22 12:35:18','2026-11-22 12:35:18'),(10,'products.view','Melihat produk','products','2026-11-22 12:35:18','2026-11-22 12:35:18'),(11,'products.create','Membuat produk','products','2026-11-22 12:35:18','2026-11-22 12:35:18'),(12,'products.update','Mengubah produk','products','2026-11-22 12:35:18','2026-11-22 12:35:18'),(13,'products.archive','Mengarsipkan produk','products','2026-11-22 12:35:18','2026-11-22 12:35:18'),(14,'products.delete','Menghapus produk permanen','products','2026-11-22 12:35:18','2026-11-22 12:35:18'),(15,'inventory.view','Melihat inventaris','inventory','2026-11-22 12:35:18','2026-11-22 12:35:18'),(16,'inventory.manage','Mengelola inventaris','inventory','2026-11-22 12:35:18','2026-11-22 12:35:18'),(17,'inventory.adjust_stock','Menyesuaikan stok','inventory','2026-11-22 12:35:18','2026-11-22 12:35:18'),(18,'inventory.manage_assets','Mengelola unit rental','inventory','2026-11-22 12:35:18','2026-11-22 12:35:18'),(19,'rentals.view','Melihat rental order','rentals','2026-11-22 12:35:18','2026-11-22 12:35:18'),(20,'rentals.create','Membuat rental order','rentals','2026-11-22 12:35:18','2026-11-22 12:35:18'),(21,'rentals.update','Mengubah rental order','rentals','2026-11-22 12:35:18','2026-11-22 12:35:18'),(22,'rentals.cancel','Membatalkan rental order','rentals','2026-11-22 12:35:18','2026-11-22 12:35:18'),(23,'payments.view','Melihat pembayaran','payments','2026-11-22 12:35:18','2026-11-22 12:35:18'),(24,'payments.verify','Memverifikasi pembayaran','payments','2026-11-22 12:35:18','2026-11-22 12:35:18'),(25,'payments.reject','Menolak pembayaran','payments','2026-11-22 12:35:18','2026-11-22 12:35:18'),(26,'payments.refund','Memproses refund pembayaran','payments','2026-11-22 12:35:18','2026-11-22 12:35:18'),(27,'payments.settings.manage','Mengelola pengaturan pembayaran','payments','2026-11-22 12:35:18','2026-11-22 12:35:18'),(28,'rentals.handover','Melakukan serah terima rental','rentals','2026-11-22 12:35:18','2026-11-22 12:35:18'),(29,'rentals.return','Menerima pengembalian rental','rentals','2026-11-22 12:35:18','2026-11-22 12:35:18'),(30,'rentals.complete','Menyelesaikan rental','rentals','2026-11-22 12:35:18','2026-11-22 12:35:18'),(31,'inspections.view','Melihat inspeksi','inspections','2026-11-22 12:35:18','2026-11-22 12:35:18'),(32,'inspections.create','Membuat inspeksi','inspections','2026-11-22 12:35:18','2026-11-22 12:35:18'),(33,'inspections.approve','Menyetujui hasil inspeksi','inspections','2026-11-22 12:35:18','2026-11-22 12:35:18'),(34,'deposits.view','Melihat deposit','deposits','2026-11-22 12:35:18','2026-11-22 12:35:18'),(35,'deposits.manage','Mengelola deposit','deposits','2026-11-22 12:35:18','2026-11-22 12:35:18'),(36,'deposits.refund','Mengembalikan deposit','deposits','2026-11-22 12:35:18','2026-11-22 12:35:18'),(37,'deposits.deduct','Memotong deposit','deposits','2026-11-22 12:35:18','2026-11-22 12:35:18'),(38,'deposits.approve','Menyetujui transaksi deposit','deposits','2026-11-22 12:35:18','2026-11-22 12:35:18'),(39,'charges.view','Melihat biaya tambahan','charges','2026-11-22 12:35:18','2026-11-22 12:35:18'),(40,'charges.create','Membuat biaya tambahan','charges','2026-11-22 12:35:18','2026-11-22 12:35:18'),(41,'charges.approve','Menyetujui biaya tambahan','charges','2026-11-22 12:35:18','2026-11-22 12:35:18'),(42,'charges.reject','Menolak biaya tambahan','charges','2026-11-22 12:35:18','2026-11-22 12:35:18'),(43,'reports.rentals.view','Melihat laporan rental','reports','2026-11-22 12:35:18','2026-11-22 12:35:18'),(44,'reports.payments.view','Melihat laporan pembayaran','reports','2026-11-22 12:35:18','2026-11-22 12:35:18'),(45,'reports.deposits.view','Melihat laporan deposit','reports','2026-11-22 12:35:18','2026-11-22 12:35:18'),(46,'reports.sales.view','Melihat laporan penjualan','reports','2026-11-22 12:35:18','2026-11-22 12:35:18'),(47,'reports.inventory.view','Melihat laporan inventaris','reports','2026-11-22 12:35:18','2026-11-22 12:35:18'),(48,'reports.rental_operations.view','Melihat laporan operasional rental','reports','2026-11-22 12:35:18','2026-11-22 12:35:18'),(49,'reports.charges.view','Melihat laporan biaya tambahan','reports','2026-11-22 12:35:18','2026-11-22 12:35:18'),(50,'reports.export','Ekspor laporan','reports','2026-11-22 12:35:18','2026-11-22 12:35:18'),(51,'trip_recommendations.view','Melihat aturan rekomendasi trip','trip_recommendations','2026-11-22 12:35:18','2026-11-22 12:35:18'),(52,'trip_recommendations.create','Membuat aturan rekomendasi trip','trip_recommendations','2026-11-22 12:35:18','2026-11-22 12:35:18'),(53,'trip_recommendations.update','Mengubah aturan rekomendasi trip','trip_recommendations','2026-11-22 12:35:18','2026-11-22 12:35:18'),(54,'trip_recommendations.delete','Menghapus aturan rekomendasi trip','trip_recommendations','2026-11-22 12:35:18','2026-11-22 12:35:18'),(55,'guides.view','Melihat panduan','guides','2026-11-22 12:35:18','2026-11-22 12:35:18'),(56,'guides.create','Membuat panduan','guides','2026-11-22 12:35:18','2026-11-22 12:35:18'),(57,'guides.update','Mengubah panduan','guides','2026-11-22 12:35:18','2026-11-22 12:35:18'),(58,'guides.publish','Menerbitkan panduan','guides','2026-11-22 12:35:18','2026-11-22 12:35:18'),(59,'guides.archive','Mengarsipkan panduan','guides','2026-11-22 12:35:18','2026-11-22 12:35:18'),(60,'guides.delete','Menghapus panduan','guides','2026-11-22 12:35:18','2026-11-22 12:35:18'),(61,'guide_categories.manage','Mengelola kategori panduan','guide_categories','2026-11-22 12:35:18','2026-11-22 12:35:18'),(62,'sales.view','Melihat sales order','sales','2026-11-22 12:35:18','2026-11-22 12:35:18'),(63,'sales.create','Membuat sales order','sales','2026-11-22 12:35:18','2026-11-22 12:35:18'),(64,'sales.update','Mengubah sales order','sales','2026-11-22 12:35:18','2026-11-22 12:35:18'),(65,'sales.cancel','Membatalkan sales order','sales','2026-11-22 12:35:18','2026-11-22 12:35:18'),(66,'sales.complete','Menyelesaikan sales order','sales','2026-11-22 12:35:18','2026-11-22 12:35:18'),(67,'sales.manage','Mengelola sales order','sales','2026-11-22 12:35:18','2026-11-22 12:35:18'),(68,'customers.view','Melihat pelanggan','customers','2026-11-22 12:35:18','2026-11-22 12:35:18');
/*!40000 ALTER TABLE `permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_images`
--

DROP TABLE IF EXISTS `product_images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_images` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint unsigned NOT NULL,
  `path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alt` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT '0',
  `sort_order` smallint unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `product_images_product_id_is_primary_index` (`product_id`,`is_primary`),
  CONSTRAINT `product_images_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=109 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_images`
--

LOCK TABLES `product_images` WRITE;
/*!40000 ALTER TABLE `product_images` DISABLE KEYS */;
INSERT INTO `product_images` VALUES (1,1,'products/backpack-carrier/1-backpack-carrier-1.jpg','Backpack & Carrier Series #1',1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(2,2,'products/backpack-carrier/2-backpack-carrier-2.jpg','Backpack & Carrier Series #2',1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(3,3,'products/backpack-carrier/3-backpack-carrier-3.jpg','Amazon com Mardingtop 28L Tactical Backpacks',1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(4,4,'products/backpack-carrier/4-backpack-carrier-4.jpg','Herman Yung',1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(5,5,'products/backpack-carrier/5-backpack-carrier-5.jpg','Men s 50 L + 10 L Hiking Backpack, MT 900 Symbium',1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(6,6,'products/backpack-carrier/6-backpack-carrier-6.jpg','Ready for your next adventure Check out this durable 50L h',1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(7,7,'products/backpack-carrier/7-backpack-carrier-7.jpg','Rei Pack',1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(8,8,'products/backpack-carrier/8-backpack-carrier-8.jpg','RUSH100 BACKPACK 60L',1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(9,9,'products/flashlight/1-flashlight-1.jpg','GTmini Pro (Discontinued) - Lumintop',1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(10,10,'products/flashlight/2-flashlight-2.jpg','MAYTHANK Lampe Torche Led Ultra Puissante USB C Rechargeab',1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(11,11,'products/flashlight/3-flashlight-3.jpg','Nebo Torchy MossyOak 2K Rechargeable Pocket Flashlight (1)',1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(12,12,'products/flashlight/4-flashlight-4.jpg','Suprabeam Q2 Flashlight',1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(13,13,'products/flashlight/5-flashlight-5.jpg','The Ultimate Guide to Choosing the Best Tactical (1)',1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(14,14,'products/flashlight/6-flashlight-6.jpg','The Ultimate Guide to Choosing the Best Tactical',1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(15,15,'products/gloves/1-gloves-1.jpg','Craftsman Gloves - Orange',1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(16,16,'products/gloves/2-gloves-2.jpg','Laksen Moscow Waterproof Gloves - Green Small',1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(17,17,'products/gloves/3-gloves-3.jpg','Men\'s Gloves Simons',1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(18,18,'products/gloves/4-gloves-4.jpg','Natural Wool Men\'s Gloves',1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(19,19,'products/gloves/5-gloves-5.jpg','The North Face Flashdry Running Gloves',1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(20,20,'products/hat/1-hat-1.jpg','Hat Series #1',1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(21,21,'products/hat/2-hat-2.jpg','1PC Camouflage Army Hat Men Women Baseball Cap Camo Milita',1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(22,22,'products/hat/3-hat-3.jpg','Hat Series #3',1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(23,23,'products/hat/4-hat-4.jpg','Abisko Summer Hat - dark grey XXL',1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(24,24,'products/hat/5-hat-5.jpg','Emersongear Lichtgewicht Tactische Baseballpet Ademend Sne',1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(25,25,'products/hat/6-hat-6.jpg','FURTALK Mountain Embroidery Baseball Cap Washed Denim-Styl',1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(26,26,'products/hat/7-hat-7.jpg','IDOGEAR Wide Brim Boonie Hat Sun Hat for Men Women Fishing',1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(27,27,'products/hat/8-hat-8.jpg','Soaking up the great outdoors',1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(28,28,'products/hat/9-hat-9.jpg','Unique Military Design Cotton Cap - Dark Gray One Size',1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(29,29,'products/hat/10-hat-10.jpg','Wallowa Trail Hat - Tillak',1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(30,30,'products/hat/11-hat-11.jpg','Womens High Coast Wind Cap',1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(31,31,'products/headlamp/1-headlamp-1.jpg','Coast Rechargeable Mid-Size Headlamp - 144 Black',1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(32,32,'products/headlamp/2-headlamp-2.jpg','LED Headlamp Learn more by visiting the image',1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(33,33,'products/headlamp/3-headlamp-3.jpg','Headlamp Series #3',1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(34,34,'products/headlamp/4-headlamp-4.jpg','Rechargeable LED Cap Mining Lamp for Hard Hat Helmet, Wate',1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(35,35,'products/headlamp/5-headlamp-5.jpg','USB Rechargeable LED Headlamp Headlight Lamp Torch Flashli',1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(36,36,'products/hiking-shoes/1-hiking-shoes-1.jpg','Adventurer Mens Waterproof Boots',1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(37,37,'products/hiking-shoes/2-hiking-shoes-2.jpg','Aigle Altavio Mid high Gore-Tex Boots hiking, trail, walki',1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(38,38,'products/hiking-shoes/3-hiking-shoes-3.jpg','BORCEGO BREITHORN MARRON - 41 MARRON',1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(39,39,'products/hiking-shoes/4-hiking-shoes-4.jpg','grisport brown crusader wide fit walking boots',1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(40,40,'products/hiking-shoes/5-hiking-shoes-5.jpg','KEEN Herren Targhee 4 Mid Height Durable Comfortable Water',1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(41,41,'products/hiking-shoes/6-hiking-shoes-6.jpg','Men\'s Headout Waterproof Hiking Boot Black Olive Fossil Or',1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(42,42,'products/hiking-shoes/7-hiking-shoes-7.jpg','Men\'s Targhee II Mid Hiking Boots Olive',1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(43,43,'products/hiking-shoes/8-hiking-shoes-8.jpg','Mountain Warehouse Brown Mens Rapid Waterproof Boots 13 EU',1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(44,44,'products/hiking-shoes/9-hiking-shoes-9.jpg','NORTIV 8 Men\'s Ankle High Waterproof Boots Hiking Boots Me',1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(45,45,'products/hiking-shoes/10-hiking-shoes-10.jpg','Snowdon Mens Vegan Waterproof Hiking Boots Mountain Wareho',1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(46,46,'products/jacket/1-jacket-1.jpg','66 North Dyngja Shell Jacket',1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(47,47,'products/jacket/2-jacket-2.jpg','A Great Raincoat Makes Bad Weather Look Good',1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(48,48,'products/jacket/3-jacket-3.jpg','Alle Beitr ge Instagram',1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(49,49,'products/jacket/4-jacket-4.jpg','AURION Premium Hard Shell Jacket 3-Layer Waterproof Outdoo',1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(50,50,'products/jacket/5-jacket-5.jpg','Keb GTX Jacket Women\'s',1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(51,51,'products/jacket/6-jacket-6.jpg','make a ray! 76 ALL WEATHER-TEX MEN',1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(52,52,'products/jacket/7-jacket-7.jpg','Men\'s Lightweight Windbreaker Jacket with Hood, Zip Pocket',1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(53,53,'products/jacket/8-jacket-8.jpg','Men\'s Stormbird Waterproof Jacket - S Olive',1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(54,54,'products/jacket/9-jacket-9.jpg','Patagonia Mens size XL Extra Large Army Green H2NO Torrent',1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(55,55,'products/jacket/10-jacket-10.jpg','Patagonia Torrentshell 3L Jacket - Dark Walnut - S Brown',1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(56,56,'products/jacket/11-jacket-11.jpg','thisisneverthat x GORETEX 2L Wet Weather Jacket Brown',1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(57,57,'products/jacket/12-jacket-12.jpg','Veste Homme recycl e de randonn e TETRAS',1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(58,58,'products/jacket/13-jacket-13.jpg','Waterproof Jacket',1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(59,59,'products/jacket/14-jacket-14.jpg','Jacket Series #14',1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(60,60,'products/jacket/15-jacket-15.jpg','Jacket Series #15',1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(61,61,'products/jacket/16-jacket-16.jpg','! 6 LEON Web',1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(62,62,'products/jacket/17-jacket-17.jpg','Jacket Series #17',1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(63,63,'products/sleeping-bag/1-sleeping-bag-1.jpg','Sleeping Bag Series #1',1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(64,64,'products/sleeping-bag/2-sleeping-bag-2.jpg','195 85 cm Snugpak bivvi Bag, Sleeping Bag Cover, Portable',1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(65,65,'products/sleeping-bag/3-sleeping-bag-3.jpg','Sleeping Bag Series #3',1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(66,66,'products/sleeping-bag/4-sleeping-bag-4.jpg','Sleeping Bag Series #4',1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(67,67,'products/sleeping-bag/5-sleeping-bag-5.jpg','Lightweight Sleeping Bag Compact 4-Season Gear for Hiking',1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(68,68,'products/stove-portable/1-stove-portable-1.jpg','Stove Portable Series #1',1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(69,69,'products/stove-portable/2-stove-portable-2.jpg','Stove Portable Series #2',1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(70,70,'products/stove-portable/3-stove-portable-3.jpg','Stove Portable Series #3',1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(71,71,'products/stove-portable/4-stove-portable-4.jpg','chinacoal03 Portable gas stove outdoor picnic',1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(72,72,'products/stove-portable/5-stove-portable-5.jpg','Coleman Triton 2-Burner Propane Camping Stove, Portable Ca',1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(73,73,'products/stove-portable/6-stove-portable-6.jpg','Foldable cassette gas stove portable stove outdoor camping',1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(74,74,'products/stove-portable/7-stove-portable-7.jpg','MSR Dragonfly Stove',1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(75,75,'products/stove-portable/8-stove-portable-8.jpg','Outdoor Mini Square Portable Folding Gas Stove Ultra-Light',1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(76,76,'products/stove-portable/9-stove-portable-9.jpg','Single Burner Camping Stove',1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(77,77,'products/stove-portable/10-stove-portable-10.jpg','The Best Portable Stoves and Burners for Cooking On the Go',1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(78,78,'products/tenda/1-tenda-1.jpg','Tenda Series #1',1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(79,79,'products/tenda/2-tenda-2.jpg','Tenda Series #2',1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(80,80,'products/tenda/3-tenda-3.jpg','Tenda Series #3',1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(81,81,'products/tenda/4-tenda-4.jpg','Cabela\'s',1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(82,82,'products/tenda/5-tenda-5.jpg','Camping Hot Tent, 2 Persons Cabin Tent with Stove Jack & P',1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(83,83,'products/tenda/6-tenda-6.jpg','OHS 2 Person Tent - Black',1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(84,84,'products/tenda/7-tenda-7.jpg','SNOW PEAK Tuga Inner Mat & Floor Mat Set - Inner mat & flo',1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(85,85,'products/tenda/8-tenda-8.jpg','Top 8 Solar-Powered Gadgets for Your Bug Out Kit',1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(86,86,'products/tracking-pole/1-tracking-pole-1.jpg','Tracking Pole Series #1',1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(87,87,'products/tracking-pole/2-tracking-pole-2.jpg','Hammers HP5 Anti-Shock Hiking Pole with Compass',1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(88,88,'products/tracking-pole/3-tracking-pole-3.jpg','Pair of Trekrite Antishock Hiking Sticks Walking Poles - B',1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(89,89,'products/tracking-pole/4-tracking-pole-4.jpg','Powrx Attrac Nordic Walking Poles Aluminium Hiking Sticks',1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(90,90,'products/tracking-pole/5-tracking-pole-5.jpg','Season Adjustable Ski Poles',1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(91,91,'products/tracking-pole/6-tracking-pole-6.jpg','The Best Trekking Poles for Backpackers',1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(92,92,'products/tracking-pole/7-tracking-pole-7.jpg','Unisex Carbon Fibre Trekking Poles - 2 Pack Black',1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(93,93,'products/trail-run-shoes/1-trail-run-shoes-1.jpg','Domin el terreno Las Salomon Speedcross 6 W',1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(94,94,'products/trail-run-shoes/2-trail-run-shoes-2.jpg','Feels like heaven Runs like hell',1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(95,95,'products/trail-run-shoes/3-trail-run-shoes-3.jpg','grip the walk with style',1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(96,96,'products/trail-run-shoes/4-trail-run-shoes-4.jpg','Men s Luxury Leather Hiking Sneakers with Rugged Sole Grey',1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(97,97,'products/trail-run-shoes/5-trail-run-shoes-5.jpg','Merrell Men\'s Moab 3 Hiking Shoe',1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(98,98,'products/trail-run-shoes/6-trail-run-shoes-6.jpg','Mountain Warehouse Field Mens Shoes - Waterproof',1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(99,99,'products/trail-run-shoes/7-trail-run-shoes-7.jpg','Salomon rebaja de 110 a 75 euros las zapatillas m s c moda',1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(100,100,'products/trail-run-shoes/8-trail-run-shoes-8.jpg','The Ultimate Pacific Crest Trail Packing List for 2026 Hal',1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(101,101,'products/tripod/1-tripod-1.jpg','Tripod Series #1',1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(102,102,'products/tripod/2-tripod-2.jpg','Tripod Series #2',1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(103,103,'products/tripod/3-tripod-3.jpg','9 acess rios para melhorar a qualidade das fotos - Carpe M',1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(104,104,'products/tripod/4-tripod-4.jpg','Mobile Tripod Stand with Selfie Stick',1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(105,105,'products/tripod/5-tripod-5.jpg','Tripod Series #5',1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(106,106,'products/tripod/6-tripod-6.jpg','Tripod Series #6',1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(107,107,'products/tripod/7-tripod-7.jpg','ULANZI MT-44 Tripod for Smartphone & Camera Portable Vlogg',1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(108,108,'products/tripod/8-tripod-8.jpg','Universal Adjustable Iron Tripod Stand With Phone Holder C',1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32');
/*!40000 ALTER TABLE `product_images` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_variants`
--

DROP TABLE IF EXISTS `product_variants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_variants` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint unsigned NOT NULL,
  `name` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sku` varchar(96) COLLATE utf8mb4_unicode_ci NOT NULL,
  `attributes` json DEFAULT NULL,
  `rental_price_per_day` decimal(12,2) DEFAULT NULL,
  `sale_price` decimal(12,2) DEFAULT NULL,
  `stock_quantity` int NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `sort_order` smallint unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `product_variants_sku_unique` (`sku`),
  KEY `product_variants_product_id_foreign` (`product_id`),
  KEY `product_variants_is_active_index` (`is_active`),
  CONSTRAINT `product_variants_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=109 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_variants`
--

LOCK TABLES `product_variants` WRITE;
/*!40000 ALTER TABLE `product_variants` DISABLE KEYS */;
INSERT INTO `product_variants` VALUES (1,1,'Standar','GEAR-1-STD',NULL,NULL,1300000.00,8,1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(2,2,'Standar','GEAR-2-STD',NULL,NULL,1350000.00,8,1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(3,3,'Standar','GEAR-3-STD',NULL,NULL,1250000.00,8,1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(4,4,'Standar','GEAR-4-STD',NULL,NULL,1300000.00,8,1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(5,5,'Standar','GEAR-5-STD',NULL,NULL,1350000.00,8,1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(6,6,'Standar','GEAR-6-STD',NULL,NULL,1250000.00,8,1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(7,7,'Standar','GEAR-7-STD',NULL,NULL,1300000.00,8,1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(8,8,'Standar','GEAR-8-STD',NULL,NULL,1350000.00,8,1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(9,9,'Standar','GEAR-9-STD',NULL,NULL,400000.00,8,1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(10,10,'Standar','GEAR-10-STD',NULL,NULL,450000.00,8,1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(11,11,'Standar','GEAR-11-STD',NULL,NULL,350000.00,8,1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(12,12,'Standar','GEAR-12-STD',NULL,NULL,400000.00,8,1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(13,13,'Standar','GEAR-13-STD',NULL,NULL,450000.00,8,1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(14,14,'Standar','GEAR-14-STD',NULL,NULL,350000.00,8,1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(15,15,'Standar','GEAR-15-STD',NULL,NULL,215000.00,8,1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(16,16,'Standar','GEAR-16-STD',NULL,NULL,265000.00,8,1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(17,17,'Standar','GEAR-17-STD',NULL,NULL,165000.00,8,1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(18,18,'Standar','GEAR-18-STD',NULL,NULL,215000.00,8,1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(19,19,'Standar','GEAR-19-STD',NULL,NULL,265000.00,8,1,0,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(20,20,'Standar','GEAR-20-STD',NULL,NULL,235000.00,8,1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(21,21,'Standar','GEAR-21-STD',NULL,NULL,285000.00,8,1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(22,22,'Standar','GEAR-22-STD',NULL,NULL,185000.00,8,1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(23,23,'Standar','GEAR-23-STD',NULL,NULL,235000.00,8,1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(24,24,'Standar','GEAR-24-STD',NULL,NULL,285000.00,8,1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(25,25,'Standar','GEAR-25-STD',NULL,NULL,185000.00,8,1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(26,26,'Standar','GEAR-26-STD',NULL,NULL,235000.00,8,1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(27,27,'Standar','GEAR-27-STD',NULL,NULL,285000.00,8,1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(28,28,'Standar','GEAR-28-STD',NULL,NULL,185000.00,8,1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(29,29,'Standar','GEAR-29-STD',NULL,NULL,235000.00,8,1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(30,30,'Standar','GEAR-30-STD',NULL,NULL,285000.00,8,1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(31,31,'Standar','GEAR-31-STD',NULL,NULL,370000.00,8,1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(32,32,'Standar','GEAR-32-STD',NULL,NULL,420000.00,8,1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(33,33,'Standar','GEAR-33-STD',NULL,NULL,320000.00,8,1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(34,34,'Standar','GEAR-34-STD',NULL,NULL,370000.00,8,1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(35,35,'Standar','GEAR-35-STD',NULL,NULL,420000.00,8,1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(36,36,'Standar','GEAR-36-STD',NULL,NULL,1230000.00,8,1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(37,37,'Standar','GEAR-37-STD',NULL,NULL,1280000.00,8,1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(38,38,'Standar','GEAR-38-STD',NULL,NULL,1180000.00,8,1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(39,39,'Standar','GEAR-39-STD',NULL,NULL,1230000.00,8,1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(40,40,'Standar','GEAR-40-STD',NULL,NULL,1280000.00,8,1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(41,41,'Standar','GEAR-41-STD',NULL,NULL,1180000.00,8,1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(42,42,'Standar','GEAR-42-STD',NULL,NULL,1230000.00,8,1,0,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(43,43,'Standar','GEAR-43-STD',NULL,NULL,1280000.00,8,1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(44,44,'Standar','GEAR-44-STD',NULL,NULL,1180000.00,8,1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(45,45,'Standar','GEAR-45-STD',NULL,NULL,1230000.00,8,1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(46,46,'Standar','GEAR-46-STD',NULL,NULL,830000.00,8,1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(47,47,'Standar','GEAR-47-STD',NULL,NULL,880000.00,8,1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(48,48,'Standar','GEAR-48-STD',NULL,NULL,780000.00,8,1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(49,49,'Standar','GEAR-49-STD',NULL,NULL,830000.00,8,1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(50,50,'Standar','GEAR-50-STD',NULL,NULL,880000.00,8,1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(51,51,'Standar','GEAR-51-STD',NULL,NULL,780000.00,8,1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(52,52,'Standar','GEAR-52-STD',NULL,NULL,830000.00,8,1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(53,53,'Standar','GEAR-53-STD',NULL,NULL,880000.00,8,1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(54,54,'Standar','GEAR-54-STD',NULL,NULL,780000.00,8,1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(55,55,'Standar','GEAR-55-STD',NULL,NULL,830000.00,8,1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(56,56,'Standar','GEAR-56-STD',NULL,NULL,880000.00,8,1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(57,57,'Standar','GEAR-57-STD',NULL,NULL,780000.00,8,1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(58,58,'Standar','GEAR-58-STD',NULL,NULL,830000.00,8,1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(59,59,'Standar','GEAR-59-STD',NULL,NULL,880000.00,8,1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(60,60,'Standar','GEAR-60-STD',NULL,NULL,780000.00,8,1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(61,61,'Standar','GEAR-61-STD',NULL,NULL,830000.00,8,1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(62,62,'Standar','GEAR-62-STD',NULL,NULL,880000.00,8,1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(63,63,'Standar','GEAR-63-STD',NULL,NULL,470000.00,8,1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(64,64,'Standar','GEAR-64-STD',NULL,NULL,520000.00,8,1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(65,65,'Standar','GEAR-65-STD',NULL,NULL,420000.00,8,1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(66,66,'Standar','GEAR-66-STD',NULL,NULL,470000.00,8,1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(67,67,'Standar','GEAR-67-STD',NULL,NULL,520000.00,8,1,0,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(68,68,'Standar','GEAR-68-STD',NULL,NULL,340000.00,8,1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(69,69,'Standar','GEAR-69-STD',NULL,NULL,390000.00,8,1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(70,70,'Standar','GEAR-70-STD',NULL,NULL,290000.00,8,1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(71,71,'Standar','GEAR-71-STD',NULL,NULL,340000.00,8,1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(72,72,'Standar','GEAR-72-STD',NULL,NULL,390000.00,8,1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(73,73,'Standar','GEAR-73-STD',NULL,NULL,290000.00,8,1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(74,74,'Standar','GEAR-74-STD',NULL,NULL,340000.00,8,1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(75,75,'Standar','GEAR-75-STD',NULL,NULL,390000.00,8,1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(76,76,'Standar','GEAR-76-STD',NULL,NULL,290000.00,8,1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(77,77,'Standar','GEAR-77-STD',NULL,NULL,340000.00,8,1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(78,78,'Standar','GEAR-78-STD',NULL,NULL,1200000.00,8,1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(79,79,'Standar','GEAR-79-STD',NULL,NULL,1250000.00,8,1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(80,80,'Standar','GEAR-80-STD',NULL,NULL,1150000.00,8,1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(81,81,'Standar','GEAR-81-STD',NULL,NULL,1200000.00,8,1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(82,82,'Standar','GEAR-82-STD',NULL,NULL,1250000.00,8,1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(83,83,'Standar','GEAR-83-STD',NULL,NULL,1150000.00,8,1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(84,84,'Standar','GEAR-84-STD',NULL,NULL,1200000.00,8,1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(85,85,'Standar','GEAR-85-STD',NULL,NULL,1250000.00,8,1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(86,86,'Standar','GEAR-86-STD',NULL,NULL,360000.00,8,1,0,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(87,87,'Standar','GEAR-87-STD',NULL,NULL,410000.00,8,1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(88,88,'Standar','GEAR-88-STD',NULL,NULL,310000.00,8,1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(89,89,'Standar','GEAR-89-STD',NULL,NULL,360000.00,8,1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(90,90,'Standar','GEAR-90-STD',NULL,NULL,410000.00,8,1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(91,91,'Standar','GEAR-91-STD',NULL,NULL,310000.00,8,1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(92,92,'Standar','GEAR-92-STD',NULL,NULL,360000.00,8,1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(93,93,'Standar','GEAR-93-STD',NULL,NULL,1300000.00,8,1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(94,94,'Standar','GEAR-94-STD',NULL,NULL,1350000.00,8,1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(95,95,'Standar','GEAR-95-STD',NULL,NULL,1250000.00,8,1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(96,96,'Standar','GEAR-96-STD',NULL,NULL,1300000.00,8,1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(97,97,'Standar','GEAR-97-STD',NULL,NULL,1350000.00,8,1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(98,98,'Standar','GEAR-98-STD',NULL,NULL,1250000.00,8,1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(99,99,'Standar','GEAR-99-STD',NULL,NULL,1300000.00,8,1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(100,100,'Standar','GEAR-100-STD',NULL,NULL,1350000.00,8,1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(101,101,'Standar','GEAR-101-STD',NULL,NULL,330000.00,8,1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(102,102,'Standar','GEAR-102-STD',NULL,NULL,380000.00,8,1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(103,103,'Standar','GEAR-103-STD',NULL,NULL,280000.00,8,1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(104,104,'Standar','GEAR-104-STD',NULL,NULL,330000.00,8,1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(105,105,'Standar','GEAR-105-STD',NULL,NULL,380000.00,8,1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(106,106,'Standar','GEAR-106-STD',NULL,NULL,280000.00,8,1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(107,107,'Standar','GEAR-107-STD',NULL,NULL,330000.00,8,1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(108,108,'Standar','GEAR-108-STD',NULL,NULL,380000.00,8,1,0,'2026-11-22 12:37:32','2026-11-22 12:37:32');
/*!40000 ALTER TABLE `product_variants` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `category_id` bigint unsigned DEFAULT NULL,
  `name` varchar(180) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `brand` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` enum('rental','sale','both') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'rental',
  `status` enum('draft','active','archived') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `specifications` json DEFAULT NULL,
  `requires_deposit` tinyint(1) NOT NULL DEFAULT '0',
  `deposit_amount` decimal(12,2) DEFAULT NULL,
  `rental_price_per_day` decimal(12,2) DEFAULT NULL,
  `sale_price` decimal(12,2) DEFAULT NULL,
  `is_featured` tinyint(1) NOT NULL DEFAULT '0',
  `thumbnail_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `products_slug_unique` (`slug`),
  KEY `products_category_id_foreign` (`category_id`),
  KEY `products_type_index` (`type`),
  KEY `products_status_index` (`status`),
  KEY `products_is_featured_index` (`is_featured`),
  CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=109 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,1,'Backpack & Carrier Series #1','backpack-carrier-1','Perlengkapan outdoor kategori Backpack & Carrier yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Backpack & Carrier\"}',0,NULL,55000.00,1300000.00,1,NULL,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(2,1,'Backpack & Carrier Series #2','backpack-carrier-2','Perlengkapan outdoor kategori Backpack & Carrier yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Backpack & Carrier\"}',0,NULL,60000.00,1350000.00,0,NULL,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(3,1,'Amazon com Mardingtop 28L Tactical Backpacks','backpack-carrier-3','Perlengkapan outdoor kategori Backpack & Carrier yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Backpack & Carrier\"}',0,NULL,50000.00,1250000.00,0,NULL,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(4,1,'Herman Yung','backpack-carrier-4','Perlengkapan outdoor kategori Backpack & Carrier yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Backpack & Carrier\"}',0,NULL,55000.00,1300000.00,0,NULL,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(5,1,'Men s 50 L + 10 L Hiking Backpack, MT 900 Symbium','backpack-carrier-5','Perlengkapan outdoor kategori Backpack & Carrier yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Backpack & Carrier\"}',0,NULL,60000.00,1350000.00,0,NULL,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(6,1,'Ready for your next adventure Check out this durable 50L h','backpack-carrier-6','Perlengkapan outdoor kategori Backpack & Carrier yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Backpack & Carrier\"}',0,NULL,50000.00,1250000.00,0,NULL,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(7,1,'Rei Pack','backpack-carrier-7','Perlengkapan outdoor kategori Backpack & Carrier yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Backpack & Carrier\"}',0,NULL,55000.00,1300000.00,0,NULL,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(8,1,'RUSH100 BACKPACK 60L','backpack-carrier-8','Perlengkapan outdoor kategori Backpack & Carrier yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Backpack & Carrier\"}',0,NULL,60000.00,1350000.00,0,NULL,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(9,2,'GTmini Pro (Discontinued) - Lumintop','flashlight-1','Perlengkapan outdoor kategori Flashlight yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Flashlight\"}',0,NULL,25000.00,400000.00,0,NULL,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(10,2,'MAYTHANK Lampe Torche Led Ultra Puissante USB C Rechargeab','flashlight-2','Perlengkapan outdoor kategori Flashlight yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Flashlight\"}',0,NULL,30000.00,450000.00,0,NULL,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(11,2,'Nebo Torchy MossyOak 2K Rechargeable Pocket Flashlight (1)','flashlight-3','Perlengkapan outdoor kategori Flashlight yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Flashlight\"}',0,NULL,20000.00,350000.00,0,NULL,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(12,2,'Suprabeam Q2 Flashlight','flashlight-4','Perlengkapan outdoor kategori Flashlight yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Flashlight\"}',0,NULL,25000.00,400000.00,0,NULL,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(13,2,'The Ultimate Guide to Choosing the Best Tactical (1)','flashlight-5','Perlengkapan outdoor kategori Flashlight yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Flashlight\"}',0,NULL,30000.00,450000.00,0,NULL,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(14,2,'The Ultimate Guide to Choosing the Best Tactical','flashlight-6','Perlengkapan outdoor kategori Flashlight yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Flashlight\"}',0,NULL,20000.00,350000.00,0,NULL,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(15,3,'Craftsman Gloves - Orange','gloves-1','Perlengkapan outdoor kategori Gloves yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Gloves\"}',0,NULL,20000.00,215000.00,0,NULL,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(16,3,'Laksen Moscow Waterproof Gloves - Green Small','gloves-2','Perlengkapan outdoor kategori Gloves yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Gloves\"}',0,NULL,25000.00,265000.00,0,NULL,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(17,3,'Men\'s Gloves Simons','gloves-3','Perlengkapan outdoor kategori Gloves yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Gloves\"}',0,NULL,15000.00,165000.00,0,NULL,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(18,3,'Natural Wool Men\'s Gloves','gloves-4','Perlengkapan outdoor kategori Gloves yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Gloves\"}',0,NULL,20000.00,215000.00,0,NULL,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(19,3,'The North Face Flashdry Running Gloves','gloves-5','Perlengkapan outdoor kategori Gloves yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Gloves\"}',0,NULL,25000.00,265000.00,0,NULL,'2026-11-22 12:37:28','2026-11-22 12:37:28'),(20,4,'Hat Series #1','hat-1','Perlengkapan outdoor kategori Hat yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hat\"}',0,NULL,20000.00,235000.00,0,NULL,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(21,4,'1PC Camouflage Army Hat Men Women Baseball Cap Camo Milita','hat-2','Perlengkapan outdoor kategori Hat yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hat\"}',0,NULL,25000.00,285000.00,0,NULL,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(22,4,'Hat Series #3','hat-3','Perlengkapan outdoor kategori Hat yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hat\"}',0,NULL,15000.00,185000.00,0,NULL,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(23,4,'Abisko Summer Hat - dark grey XXL','hat-4','Perlengkapan outdoor kategori Hat yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hat\"}',0,NULL,20000.00,235000.00,0,NULL,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(24,4,'Emersongear Lichtgewicht Tactische Baseballpet Ademend Sne','hat-5','Perlengkapan outdoor kategori Hat yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hat\"}',0,NULL,25000.00,285000.00,0,NULL,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(25,4,'FURTALK Mountain Embroidery Baseball Cap Washed Denim-Styl','hat-6','Perlengkapan outdoor kategori Hat yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hat\"}',0,NULL,15000.00,185000.00,0,NULL,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(26,4,'IDOGEAR Wide Brim Boonie Hat Sun Hat for Men Women Fishing','hat-7','Perlengkapan outdoor kategori Hat yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hat\"}',0,NULL,20000.00,235000.00,0,NULL,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(27,4,'Soaking up the great outdoors','hat-8','Perlengkapan outdoor kategori Hat yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hat\"}',0,NULL,25000.00,285000.00,0,NULL,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(28,4,'Unique Military Design Cotton Cap - Dark Gray One Size','hat-9','Perlengkapan outdoor kategori Hat yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hat\"}',0,NULL,15000.00,185000.00,0,NULL,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(29,4,'Wallowa Trail Hat - Tillak','hat-10','Perlengkapan outdoor kategori Hat yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hat\"}',0,NULL,20000.00,235000.00,0,NULL,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(30,4,'Womens High Coast Wind Cap','hat-11','Perlengkapan outdoor kategori Hat yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hat\"}',0,NULL,25000.00,285000.00,0,NULL,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(31,5,'Coast Rechargeable Mid-Size Headlamp - 144 Black','headlamp-1','Perlengkapan outdoor kategori Headlamp yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Headlamp\"}',0,NULL,25000.00,370000.00,0,NULL,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(32,5,'LED Headlamp Learn more by visiting the image','headlamp-2','Perlengkapan outdoor kategori Headlamp yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Headlamp\"}',0,NULL,30000.00,420000.00,0,NULL,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(33,5,'Headlamp Series #3','headlamp-3','Perlengkapan outdoor kategori Headlamp yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Headlamp\"}',0,NULL,20000.00,320000.00,0,NULL,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(34,5,'Rechargeable LED Cap Mining Lamp for Hard Hat Helmet, Wate','headlamp-4','Perlengkapan outdoor kategori Headlamp yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Headlamp\"}',0,NULL,25000.00,370000.00,0,NULL,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(35,5,'USB Rechargeable LED Headlamp Headlight Lamp Torch Flashli','headlamp-5','Perlengkapan outdoor kategori Headlamp yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Headlamp\"}',0,NULL,30000.00,420000.00,0,NULL,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(36,6,'Adventurer Mens Waterproof Boots','hiking-shoes-1','Perlengkapan outdoor kategori Hiking Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hiking Shoes\"}',0,NULL,55000.00,1230000.00,1,NULL,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(37,6,'Aigle Altavio Mid high Gore-Tex Boots hiking, trail, walki','hiking-shoes-2','Perlengkapan outdoor kategori Hiking Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hiking Shoes\"}',0,NULL,60000.00,1280000.00,0,NULL,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(38,6,'BORCEGO BREITHORN MARRON - 41 MARRON','hiking-shoes-3','Perlengkapan outdoor kategori Hiking Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hiking Shoes\"}',0,NULL,50000.00,1180000.00,0,NULL,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(39,6,'grisport brown crusader wide fit walking boots','hiking-shoes-4','Perlengkapan outdoor kategori Hiking Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hiking Shoes\"}',0,NULL,55000.00,1230000.00,0,NULL,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(40,6,'KEEN Herren Targhee 4 Mid Height Durable Comfortable Water','hiking-shoes-5','Perlengkapan outdoor kategori Hiking Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hiking Shoes\"}',0,NULL,60000.00,1280000.00,0,NULL,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(41,6,'Men\'s Headout Waterproof Hiking Boot Black Olive Fossil Or','hiking-shoes-6','Perlengkapan outdoor kategori Hiking Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hiking Shoes\"}',0,NULL,50000.00,1180000.00,0,NULL,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(42,6,'Men\'s Targhee II Mid Hiking Boots Olive','hiking-shoes-7','Perlengkapan outdoor kategori Hiking Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hiking Shoes\"}',0,NULL,55000.00,1230000.00,0,NULL,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(43,6,'Mountain Warehouse Brown Mens Rapid Waterproof Boots 13 EU','hiking-shoes-8','Perlengkapan outdoor kategori Hiking Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hiking Shoes\"}',0,NULL,60000.00,1280000.00,0,NULL,'2026-11-22 12:37:29','2026-11-22 12:37:29'),(44,6,'NORTIV 8 Men\'s Ankle High Waterproof Boots Hiking Boots Me','hiking-shoes-9','Perlengkapan outdoor kategori Hiking Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hiking Shoes\"}',0,NULL,50000.00,1180000.00,0,NULL,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(45,6,'Snowdon Mens Vegan Waterproof Hiking Boots Mountain Wareho','hiking-shoes-10','Perlengkapan outdoor kategori Hiking Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hiking Shoes\"}',0,NULL,55000.00,1230000.00,0,NULL,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(46,7,'66 North Dyngja Shell Jacket','jacket-1','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,50000.00,830000.00,1,NULL,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(47,7,'A Great Raincoat Makes Bad Weather Look Good','jacket-2','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,55000.00,880000.00,0,NULL,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(48,7,'Alle Beitr ge Instagram','jacket-3','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,45000.00,780000.00,0,NULL,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(49,7,'AURION Premium Hard Shell Jacket 3-Layer Waterproof Outdoo','jacket-4','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,50000.00,830000.00,0,NULL,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(50,7,'Keb GTX Jacket Women\'s','jacket-5','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,55000.00,880000.00,0,NULL,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(51,7,'make a ray! 76 ALL WEATHER-TEX MEN','jacket-6','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,45000.00,780000.00,0,NULL,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(52,7,'Men\'s Lightweight Windbreaker Jacket with Hood, Zip Pocket','jacket-7','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,50000.00,830000.00,0,NULL,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(53,7,'Men\'s Stormbird Waterproof Jacket - S Olive','jacket-8','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,55000.00,880000.00,0,NULL,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(54,7,'Patagonia Mens size XL Extra Large Army Green H2NO Torrent','jacket-9','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,45000.00,780000.00,0,NULL,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(55,7,'Patagonia Torrentshell 3L Jacket - Dark Walnut - S Brown','jacket-10','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,50000.00,830000.00,0,NULL,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(56,7,'thisisneverthat x GORETEX 2L Wet Weather Jacket Brown','jacket-11','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,55000.00,880000.00,0,NULL,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(57,7,'Veste Homme recycl e de randonn e TETRAS','jacket-12','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,45000.00,780000.00,0,NULL,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(58,7,'Waterproof Jacket','jacket-13','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,50000.00,830000.00,0,NULL,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(59,7,'Jacket Series #14','jacket-14','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,55000.00,880000.00,0,NULL,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(60,7,'Jacket Series #15','jacket-15','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,45000.00,780000.00,0,NULL,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(61,7,'! 6 LEON Web','jacket-16','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,50000.00,830000.00,0,NULL,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(62,7,'Jacket Series #17','jacket-17','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,55000.00,880000.00,0,NULL,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(63,8,'Sleeping Bag Series #1','sleeping-bag-1','Perlengkapan outdoor kategori Sleeping Bag yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Sleeping Bag\"}',0,NULL,40000.00,470000.00,0,NULL,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(64,8,'195 85 cm Snugpak bivvi Bag, Sleeping Bag Cover, Portable','sleeping-bag-2','Perlengkapan outdoor kategori Sleeping Bag yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Sleeping Bag\"}',0,NULL,45000.00,520000.00,0,NULL,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(65,8,'Sleeping Bag Series #3','sleeping-bag-3','Perlengkapan outdoor kategori Sleeping Bag yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Sleeping Bag\"}',0,NULL,35000.00,420000.00,0,NULL,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(66,8,'Sleeping Bag Series #4','sleeping-bag-4','Perlengkapan outdoor kategori Sleeping Bag yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Sleeping Bag\"}',0,NULL,40000.00,470000.00,0,NULL,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(67,8,'Lightweight Sleeping Bag Compact 4-Season Gear for Hiking','sleeping-bag-5','Perlengkapan outdoor kategori Sleeping Bag yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Sleeping Bag\"}',0,NULL,45000.00,520000.00,0,NULL,'2026-11-22 12:37:30','2026-11-22 12:37:30'),(68,9,'Stove Portable Series #1','stove-portable-1','Perlengkapan outdoor kategori Stove Portable yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Stove Portable\"}',0,NULL,33000.00,340000.00,0,NULL,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(69,9,'Stove Portable Series #2','stove-portable-2','Perlengkapan outdoor kategori Stove Portable yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Stove Portable\"}',0,NULL,38000.00,390000.00,0,NULL,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(70,9,'Stove Portable Series #3','stove-portable-3','Perlengkapan outdoor kategori Stove Portable yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Stove Portable\"}',0,NULL,28000.00,290000.00,0,NULL,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(71,9,'chinacoal03 Portable gas stove outdoor picnic','stove-portable-4','Perlengkapan outdoor kategori Stove Portable yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Stove Portable\"}',0,NULL,33000.00,340000.00,0,NULL,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(72,9,'Coleman Triton 2-Burner Propane Camping Stove, Portable Ca','stove-portable-5','Perlengkapan outdoor kategori Stove Portable yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Stove Portable\"}',0,NULL,38000.00,390000.00,0,NULL,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(73,9,'Foldable cassette gas stove portable stove outdoor camping','stove-portable-6','Perlengkapan outdoor kategori Stove Portable yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Stove Portable\"}',0,NULL,28000.00,290000.00,0,NULL,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(74,9,'MSR Dragonfly Stove','stove-portable-7','Perlengkapan outdoor kategori Stove Portable yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Stove Portable\"}',0,NULL,33000.00,340000.00,0,NULL,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(75,9,'Outdoor Mini Square Portable Folding Gas Stove Ultra-Light','stove-portable-8','Perlengkapan outdoor kategori Stove Portable yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Stove Portable\"}',0,NULL,38000.00,390000.00,0,NULL,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(76,9,'Single Burner Camping Stove','stove-portable-9','Perlengkapan outdoor kategori Stove Portable yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Stove Portable\"}',0,NULL,28000.00,290000.00,0,NULL,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(77,9,'The Best Portable Stoves and Burners for Cooking On the Go','stove-portable-10','Perlengkapan outdoor kategori Stove Portable yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Stove Portable\"}',0,NULL,33000.00,340000.00,0,NULL,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(78,10,'Tenda Series #1','tenda-1','Perlengkapan outdoor kategori Tenda yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tenda\"}',0,NULL,80000.00,1200000.00,1,NULL,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(79,10,'Tenda Series #2','tenda-2','Perlengkapan outdoor kategori Tenda yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tenda\"}',0,NULL,85000.00,1250000.00,0,NULL,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(80,10,'Tenda Series #3','tenda-3','Perlengkapan outdoor kategori Tenda yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tenda\"}',0,NULL,75000.00,1150000.00,0,NULL,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(81,10,'Cabela\'s','tenda-4','Perlengkapan outdoor kategori Tenda yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tenda\"}',0,NULL,80000.00,1200000.00,0,NULL,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(82,10,'Camping Hot Tent, 2 Persons Cabin Tent with Stove Jack & P','tenda-5','Perlengkapan outdoor kategori Tenda yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tenda\"}',0,NULL,85000.00,1250000.00,0,NULL,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(83,10,'OHS 2 Person Tent - Black','tenda-6','Perlengkapan outdoor kategori Tenda yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tenda\"}',0,NULL,75000.00,1150000.00,0,NULL,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(84,10,'SNOW PEAK Tuga Inner Mat & Floor Mat Set - Inner mat & flo','tenda-7','Perlengkapan outdoor kategori Tenda yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tenda\"}',0,NULL,80000.00,1200000.00,0,NULL,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(85,10,'Top 8 Solar-Powered Gadgets for Your Bug Out Kit','tenda-8','Perlengkapan outdoor kategori Tenda yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tenda\"}',0,NULL,85000.00,1250000.00,0,NULL,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(86,11,'Tracking Pole Series #1','tracking-pole-1','Perlengkapan outdoor kategori Tracking Pole yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tracking Pole\"}',0,NULL,30000.00,360000.00,0,NULL,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(87,11,'Hammers HP5 Anti-Shock Hiking Pole with Compass','tracking-pole-2','Perlengkapan outdoor kategori Tracking Pole yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tracking Pole\"}',0,NULL,35000.00,410000.00,0,NULL,'2026-11-22 12:37:31','2026-11-22 12:37:31'),(88,11,'Pair of Trekrite Antishock Hiking Sticks Walking Poles - B','tracking-pole-3','Perlengkapan outdoor kategori Tracking Pole yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tracking Pole\"}',0,NULL,25000.00,310000.00,0,NULL,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(89,11,'Powrx Attrac Nordic Walking Poles Aluminium Hiking Sticks','tracking-pole-4','Perlengkapan outdoor kategori Tracking Pole yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tracking Pole\"}',0,NULL,30000.00,360000.00,0,NULL,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(90,11,'Season Adjustable Ski Poles','tracking-pole-5','Perlengkapan outdoor kategori Tracking Pole yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tracking Pole\"}',0,NULL,35000.00,410000.00,0,NULL,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(91,11,'The Best Trekking Poles for Backpackers','tracking-pole-6','Perlengkapan outdoor kategori Tracking Pole yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tracking Pole\"}',0,NULL,25000.00,310000.00,0,NULL,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(92,11,'Unisex Carbon Fibre Trekking Poles - 2 Pack Black','tracking-pole-7','Perlengkapan outdoor kategori Tracking Pole yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tracking Pole\"}',0,NULL,30000.00,360000.00,0,NULL,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(93,12,'Domin el terreno Las Salomon Speedcross 6 W','trail-run-shoes-1','Perlengkapan outdoor kategori Trail Run Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Trail Run Shoes\"}',0,NULL,50000.00,1300000.00,0,NULL,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(94,12,'Feels like heaven Runs like hell','trail-run-shoes-2','Perlengkapan outdoor kategori Trail Run Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Trail Run Shoes\"}',0,NULL,55000.00,1350000.00,0,NULL,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(95,12,'grip the walk with style','trail-run-shoes-3','Perlengkapan outdoor kategori Trail Run Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Trail Run Shoes\"}',0,NULL,45000.00,1250000.00,0,NULL,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(96,12,'Men s Luxury Leather Hiking Sneakers with Rugged Sole Grey','trail-run-shoes-4','Perlengkapan outdoor kategori Trail Run Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Trail Run Shoes\"}',0,NULL,50000.00,1300000.00,0,NULL,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(97,12,'Merrell Men\'s Moab 3 Hiking Shoe','trail-run-shoes-5','Perlengkapan outdoor kategori Trail Run Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Trail Run Shoes\"}',0,NULL,55000.00,1350000.00,0,NULL,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(98,12,'Mountain Warehouse Field Mens Shoes - Waterproof','trail-run-shoes-6','Perlengkapan outdoor kategori Trail Run Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Trail Run Shoes\"}',0,NULL,45000.00,1250000.00,0,NULL,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(99,12,'Salomon rebaja de 110 a 75 euros las zapatillas m s c moda','trail-run-shoes-7','Perlengkapan outdoor kategori Trail Run Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Trail Run Shoes\"}',0,NULL,50000.00,1300000.00,0,NULL,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(100,12,'The Ultimate Pacific Crest Trail Packing List for 2026 Hal','trail-run-shoes-8','Perlengkapan outdoor kategori Trail Run Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Trail Run Shoes\"}',0,NULL,55000.00,1350000.00,0,NULL,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(101,13,'Tripod Series #1','tripod-1','Perlengkapan outdoor kategori Tripod yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tripod\"}',0,NULL,30000.00,330000.00,0,NULL,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(102,13,'Tripod Series #2','tripod-2','Perlengkapan outdoor kategori Tripod yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tripod\"}',0,NULL,35000.00,380000.00,0,NULL,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(103,13,'9 acess rios para melhorar a qualidade das fotos - Carpe M','tripod-3','Perlengkapan outdoor kategori Tripod yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tripod\"}',0,NULL,25000.00,280000.00,0,NULL,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(104,13,'Mobile Tripod Stand with Selfie Stick','tripod-4','Perlengkapan outdoor kategori Tripod yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tripod\"}',0,NULL,30000.00,330000.00,0,NULL,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(105,13,'Tripod Series #5','tripod-5','Perlengkapan outdoor kategori Tripod yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tripod\"}',0,NULL,35000.00,380000.00,0,NULL,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(106,13,'Tripod Series #6','tripod-6','Perlengkapan outdoor kategori Tripod yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tripod\"}',0,NULL,25000.00,280000.00,0,NULL,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(107,13,'ULANZI MT-44 Tripod for Smartphone & Camera Portable Vlogg','tripod-7','Perlengkapan outdoor kategori Tripod yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tripod\"}',0,NULL,30000.00,330000.00,0,NULL,'2026-11-22 12:37:32','2026-11-22 12:37:32'),(108,13,'Universal Adjustable Iron Tripod Stand With Phone Holder C','tripod-8','Perlengkapan outdoor kategori Tripod yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tripod\"}',0,NULL,35000.00,380000.00,0,NULL,'2026-11-22 12:37:32','2026-11-22 12:37:32');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `refunds`
--

DROP TABLE IF EXISTS `refunds`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `refunds` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `refund_code` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payment_id` bigint unsigned NOT NULL,
  `payment_attempt_id` bigint unsigned DEFAULT NULL,
  `rental_order_id` bigint unsigned NOT NULL,
  `refund_amount` bigint unsigned NOT NULL,
  `rental_amount` bigint unsigned NOT NULL DEFAULT '0',
  `deposit_amount` bigint unsigned NOT NULL DEFAULT '0',
  `refund_method` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `refund_type` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'combined',
  `reason` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending_approval',
  `provider_refund_id` varchar(128) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `provider_reference` varchar(128) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `requested_by` bigint unsigned DEFAULT NULL,
  `approved_by` bigint unsigned DEFAULT NULL,
  `processed_by` bigint unsigned DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `processed_at` timestamp NULL DEFAULT NULL,
  `evidence_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `refunds_refund_code_unique` (`refund_code`),
  UNIQUE KEY `refunds_provider_refund_id_unique` (`provider_refund_id`),
  KEY `refunds_payment_id_foreign` (`payment_id`),
  KEY `refunds_payment_attempt_id_foreign` (`payment_attempt_id`),
  KEY `refunds_requested_by_foreign` (`requested_by`),
  KEY `refunds_approved_by_foreign` (`approved_by`),
  KEY `refunds_processed_by_foreign` (`processed_by`),
  KEY `refunds_rental_order_id_status_index` (`rental_order_id`,`status`),
  KEY `refunds_status_index` (`status`),
  CONSTRAINT `refunds_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `refunds_payment_attempt_id_foreign` FOREIGN KEY (`payment_attempt_id`) REFERENCES `payment_attempts` (`id`) ON DELETE SET NULL,
  CONSTRAINT `refunds_payment_id_foreign` FOREIGN KEY (`payment_id`) REFERENCES `payments` (`id`) ON DELETE CASCADE,
  CONSTRAINT `refunds_processed_by_foreign` FOREIGN KEY (`processed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `refunds_rental_order_id_foreign` FOREIGN KEY (`rental_order_id`) REFERENCES `rental_orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `refunds_requested_by_foreign` FOREIGN KEY (`requested_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `refunds`
--

LOCK TABLES `refunds` WRITE;
/*!40000 ALTER TABLE `refunds` DISABLE KEYS */;
/*!40000 ALTER TABLE `refunds` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rental_asset_assignments`
--

DROP TABLE IF EXISTS `rental_asset_assignments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rental_asset_assignments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `rental_order_id` bigint unsigned NOT NULL,
  `rental_order_item_id` bigint unsigned NOT NULL,
  `rental_asset_id` bigint unsigned NOT NULL,
  `status` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'reserved',
  `assigned_at` timestamp NULL DEFAULT NULL,
  `handed_over_at` timestamp NULL DEFAULT NULL,
  `returned_at` timestamp NULL DEFAULT NULL,
  `rental_handover_item_id` bigint unsigned DEFAULT NULL,
  `rental_return_item_id` bigint unsigned DEFAULT NULL,
  `current_inspection_id` bigint unsigned DEFAULT NULL,
  `released_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `assignment_item_asset_unique` (`rental_order_item_id`,`rental_asset_id`),
  KEY `rental_asset_assignments_rental_asset_id_released_at_index` (`rental_asset_id`,`released_at`),
  KEY `rental_asset_assignments_rental_order_id_released_at_index` (`rental_order_id`,`released_at`),
  CONSTRAINT `rental_asset_assignments_rental_asset_id_foreign` FOREIGN KEY (`rental_asset_id`) REFERENCES `rental_assets` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `rental_asset_assignments_rental_order_id_foreign` FOREIGN KEY (`rental_order_id`) REFERENCES `rental_orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `rental_asset_assignments_rental_order_item_id_foreign` FOREIGN KEY (`rental_order_item_id`) REFERENCES `rental_order_items` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rental_asset_assignments`
--

LOCK TABLES `rental_asset_assignments` WRITE;
/*!40000 ALTER TABLE `rental_asset_assignments` DISABLE KEYS */;
/*!40000 ALTER TABLE `rental_asset_assignments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rental_assets`
--

DROP TABLE IF EXISTS `rental_assets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rental_assets` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_variant_id` bigint unsigned NOT NULL,
  `asset_code` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `condition` enum('good','fair','needs_repair') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'good',
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'available',
  `purchase_date` date DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `rental_assets_asset_code_unique` (`asset_code`),
  KEY `rental_assets_product_variant_id_status_index` (`product_variant_id`,`status`),
  CONSTRAINT `rental_assets_product_variant_id_foreign` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variants` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=325 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rental_assets`
--

LOCK TABLES `rental_assets` WRITE;
/*!40000 ALTER TABLE `rental_assets` DISABLE KEYS */;
INSERT INTO `rental_assets` VALUES (1,1,'GEAR-1-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(2,1,'GEAR-1-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(3,1,'GEAR-1-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(4,2,'GEAR-2-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(5,2,'GEAR-2-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(6,2,'GEAR-2-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(7,3,'GEAR-3-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(8,3,'GEAR-3-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(9,3,'GEAR-3-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(10,4,'GEAR-4-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(11,4,'GEAR-4-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(12,4,'GEAR-4-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(13,5,'GEAR-5-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(14,5,'GEAR-5-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(15,5,'GEAR-5-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(16,6,'GEAR-6-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(17,6,'GEAR-6-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(18,6,'GEAR-6-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(19,7,'GEAR-7-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(20,7,'GEAR-7-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(21,7,'GEAR-7-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(22,8,'GEAR-8-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(23,8,'GEAR-8-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(24,8,'GEAR-8-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(25,9,'GEAR-9-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(26,9,'GEAR-9-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(27,9,'GEAR-9-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(28,10,'GEAR-10-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(29,10,'GEAR-10-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(30,10,'GEAR-10-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(31,11,'GEAR-11-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(32,11,'GEAR-11-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(33,11,'GEAR-11-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(34,12,'GEAR-12-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(35,12,'GEAR-12-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(36,12,'GEAR-12-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(37,13,'GEAR-13-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(38,13,'GEAR-13-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(39,13,'GEAR-13-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(40,14,'GEAR-14-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(41,14,'GEAR-14-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(42,14,'GEAR-14-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(43,15,'GEAR-15-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(44,15,'GEAR-15-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(45,15,'GEAR-15-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(46,16,'GEAR-16-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(47,16,'GEAR-16-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(48,16,'GEAR-16-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(49,17,'GEAR-17-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(50,17,'GEAR-17-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(51,17,'GEAR-17-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(52,18,'GEAR-18-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(53,18,'GEAR-18-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(54,18,'GEAR-18-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:28','2026-11-22 12:37:28'),(55,19,'GEAR-19-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(56,19,'GEAR-19-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(57,19,'GEAR-19-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(58,20,'GEAR-20-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(59,20,'GEAR-20-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(60,20,'GEAR-20-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(61,21,'GEAR-21-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(62,21,'GEAR-21-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(63,21,'GEAR-21-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(64,22,'GEAR-22-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(65,22,'GEAR-22-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(66,22,'GEAR-22-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(67,23,'GEAR-23-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(68,23,'GEAR-23-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(69,23,'GEAR-23-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(70,24,'GEAR-24-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(71,24,'GEAR-24-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(72,24,'GEAR-24-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(73,25,'GEAR-25-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(74,25,'GEAR-25-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(75,25,'GEAR-25-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(76,26,'GEAR-26-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(77,26,'GEAR-26-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(78,26,'GEAR-26-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(79,27,'GEAR-27-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(80,27,'GEAR-27-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(81,27,'GEAR-27-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(82,28,'GEAR-28-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(83,28,'GEAR-28-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(84,28,'GEAR-28-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(85,29,'GEAR-29-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(86,29,'GEAR-29-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(87,29,'GEAR-29-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(88,30,'GEAR-30-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(89,30,'GEAR-30-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(90,30,'GEAR-30-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(91,31,'GEAR-31-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(92,31,'GEAR-31-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(93,31,'GEAR-31-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(94,32,'GEAR-32-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(95,32,'GEAR-32-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(96,32,'GEAR-32-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(97,33,'GEAR-33-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(98,33,'GEAR-33-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(99,33,'GEAR-33-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(100,34,'GEAR-34-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(101,34,'GEAR-34-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(102,34,'GEAR-34-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(103,35,'GEAR-35-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(104,35,'GEAR-35-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(105,35,'GEAR-35-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(106,36,'GEAR-36-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(107,36,'GEAR-36-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(108,36,'GEAR-36-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(109,37,'GEAR-37-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(110,37,'GEAR-37-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(111,37,'GEAR-37-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(112,38,'GEAR-38-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(113,38,'GEAR-38-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(114,38,'GEAR-38-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(115,39,'GEAR-39-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(116,39,'GEAR-39-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(117,39,'GEAR-39-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(118,40,'GEAR-40-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(119,40,'GEAR-40-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(120,40,'GEAR-40-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(121,41,'GEAR-41-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(122,41,'GEAR-41-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(123,41,'GEAR-41-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(124,42,'GEAR-42-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(125,42,'GEAR-42-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(126,42,'GEAR-42-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:29','2026-11-22 12:37:29'),(127,43,'GEAR-43-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(128,43,'GEAR-43-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(129,43,'GEAR-43-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(130,44,'GEAR-44-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(131,44,'GEAR-44-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(132,44,'GEAR-44-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(133,45,'GEAR-45-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(134,45,'GEAR-45-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(135,45,'GEAR-45-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(136,46,'GEAR-46-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(137,46,'GEAR-46-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(138,46,'GEAR-46-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(139,47,'GEAR-47-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(140,47,'GEAR-47-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(141,47,'GEAR-47-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(142,48,'GEAR-48-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(143,48,'GEAR-48-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(144,48,'GEAR-48-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(145,49,'GEAR-49-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(146,49,'GEAR-49-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(147,49,'GEAR-49-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(148,50,'GEAR-50-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(149,50,'GEAR-50-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(150,50,'GEAR-50-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(151,51,'GEAR-51-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(152,51,'GEAR-51-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(153,51,'GEAR-51-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(154,52,'GEAR-52-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(155,52,'GEAR-52-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(156,52,'GEAR-52-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(157,53,'GEAR-53-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(158,53,'GEAR-53-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(159,53,'GEAR-53-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(160,54,'GEAR-54-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(161,54,'GEAR-54-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(162,54,'GEAR-54-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(163,55,'GEAR-55-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(164,55,'GEAR-55-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(165,55,'GEAR-55-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(166,56,'GEAR-56-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(167,56,'GEAR-56-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(168,56,'GEAR-56-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(169,57,'GEAR-57-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(170,57,'GEAR-57-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(171,57,'GEAR-57-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(172,58,'GEAR-58-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(173,58,'GEAR-58-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(174,58,'GEAR-58-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(175,59,'GEAR-59-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(176,59,'GEAR-59-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(177,59,'GEAR-59-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(178,60,'GEAR-60-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(179,60,'GEAR-60-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(180,60,'GEAR-60-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(181,61,'GEAR-61-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(182,61,'GEAR-61-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(183,61,'GEAR-61-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(184,62,'GEAR-62-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(185,62,'GEAR-62-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(186,62,'GEAR-62-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(187,63,'GEAR-63-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(188,63,'GEAR-63-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(189,63,'GEAR-63-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(190,64,'GEAR-64-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(191,64,'GEAR-64-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(192,64,'GEAR-64-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(193,65,'GEAR-65-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(194,65,'GEAR-65-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(195,65,'GEAR-65-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(196,66,'GEAR-66-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(197,66,'GEAR-66-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(198,66,'GEAR-66-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(199,67,'GEAR-67-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(200,67,'GEAR-67-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:30','2026-11-22 12:37:30'),(201,67,'GEAR-67-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(202,68,'GEAR-68-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(203,68,'GEAR-68-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(204,68,'GEAR-68-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(205,69,'GEAR-69-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(206,69,'GEAR-69-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(207,69,'GEAR-69-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(208,70,'GEAR-70-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(209,70,'GEAR-70-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(210,70,'GEAR-70-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(211,71,'GEAR-71-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(212,71,'GEAR-71-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(213,71,'GEAR-71-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(214,72,'GEAR-72-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(215,72,'GEAR-72-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(216,72,'GEAR-72-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(217,73,'GEAR-73-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(218,73,'GEAR-73-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(219,73,'GEAR-73-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(220,74,'GEAR-74-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(221,74,'GEAR-74-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(222,74,'GEAR-74-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(223,75,'GEAR-75-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(224,75,'GEAR-75-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(225,75,'GEAR-75-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(226,76,'GEAR-76-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(227,76,'GEAR-76-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(228,76,'GEAR-76-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(229,77,'GEAR-77-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(230,77,'GEAR-77-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(231,77,'GEAR-77-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(232,78,'GEAR-78-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(233,78,'GEAR-78-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(234,78,'GEAR-78-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(235,79,'GEAR-79-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(236,79,'GEAR-79-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(237,79,'GEAR-79-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(238,80,'GEAR-80-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(239,80,'GEAR-80-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(240,80,'GEAR-80-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(241,81,'GEAR-81-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(242,81,'GEAR-81-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(243,81,'GEAR-81-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(244,82,'GEAR-82-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(245,82,'GEAR-82-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(246,82,'GEAR-82-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(247,83,'GEAR-83-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(248,83,'GEAR-83-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(249,83,'GEAR-83-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(250,84,'GEAR-84-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(251,84,'GEAR-84-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(252,84,'GEAR-84-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(253,85,'GEAR-85-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(254,85,'GEAR-85-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(255,85,'GEAR-85-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(256,86,'GEAR-86-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(257,86,'GEAR-86-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(258,86,'GEAR-86-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:31','2026-11-22 12:37:31'),(259,87,'GEAR-87-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(260,87,'GEAR-87-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(261,87,'GEAR-87-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(262,88,'GEAR-88-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(263,88,'GEAR-88-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(264,88,'GEAR-88-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(265,89,'GEAR-89-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(266,89,'GEAR-89-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(267,89,'GEAR-89-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(268,90,'GEAR-90-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(269,90,'GEAR-90-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(270,90,'GEAR-90-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(271,91,'GEAR-91-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(272,91,'GEAR-91-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(273,91,'GEAR-91-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(274,92,'GEAR-92-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(275,92,'GEAR-92-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(276,92,'GEAR-92-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(277,93,'GEAR-93-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(278,93,'GEAR-93-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(279,93,'GEAR-93-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(280,94,'GEAR-94-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(281,94,'GEAR-94-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(282,94,'GEAR-94-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(283,95,'GEAR-95-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(284,95,'GEAR-95-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(285,95,'GEAR-95-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(286,96,'GEAR-96-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(287,96,'GEAR-96-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(288,96,'GEAR-96-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(289,97,'GEAR-97-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(290,97,'GEAR-97-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(291,97,'GEAR-97-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(292,98,'GEAR-98-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(293,98,'GEAR-98-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(294,98,'GEAR-98-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(295,99,'GEAR-99-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(296,99,'GEAR-99-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(297,99,'GEAR-99-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(298,100,'GEAR-100-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(299,100,'GEAR-100-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(300,100,'GEAR-100-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(301,101,'GEAR-101-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(302,101,'GEAR-101-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(303,101,'GEAR-101-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(304,102,'GEAR-102-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(305,102,'GEAR-102-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(306,102,'GEAR-102-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(307,103,'GEAR-103-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(308,103,'GEAR-103-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(309,103,'GEAR-103-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(310,104,'GEAR-104-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(311,104,'GEAR-104-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(312,104,'GEAR-104-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(313,105,'GEAR-105-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(314,105,'GEAR-105-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(315,105,'GEAR-105-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(316,106,'GEAR-106-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(317,106,'GEAR-106-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(318,106,'GEAR-106-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(319,107,'GEAR-107-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(320,107,'GEAR-107-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(321,107,'GEAR-107-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(322,108,'GEAR-108-01','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(323,108,'GEAR-108-02','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32'),(324,108,'GEAR-108-03','good','available',NULL,'Unit siap sewa','2026-11-22 12:37:32','2026-11-22 12:37:32');
/*!40000 ALTER TABLE `rental_assets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rental_handover_items`
--

DROP TABLE IF EXISTS `rental_handover_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rental_handover_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `rental_handover_id` bigint unsigned NOT NULL,
  `rental_asset_assignment_id` bigint unsigned NOT NULL,
  `rental_asset_id` bigint unsigned NOT NULL,
  `asset_code_snapshot` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `accessories_checklist` json DEFAULT NULL,
  `condition_notes` text COLLATE utf8mb4_unicode_ci,
  `customer_acknowledged` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `handover_item_assignment_unique` (`rental_asset_assignment_id`),
  KEY `rental_handover_items_rental_handover_id_foreign` (`rental_handover_id`),
  KEY `rental_handover_items_rental_asset_id_foreign` (`rental_asset_id`),
  CONSTRAINT `rental_handover_items_rental_asset_assignment_id_foreign` FOREIGN KEY (`rental_asset_assignment_id`) REFERENCES `rental_asset_assignments` (`id`) ON DELETE CASCADE,
  CONSTRAINT `rental_handover_items_rental_asset_id_foreign` FOREIGN KEY (`rental_asset_id`) REFERENCES `rental_assets` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `rental_handover_items_rental_handover_id_foreign` FOREIGN KEY (`rental_handover_id`) REFERENCES `rental_handovers` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rental_handover_items`
--

LOCK TABLES `rental_handover_items` WRITE;
/*!40000 ALTER TABLE `rental_handover_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `rental_handover_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rental_handovers`
--

DROP TABLE IF EXISTS `rental_handovers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rental_handovers` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `handover_code` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rental_order_id` bigint unsigned NOT NULL,
  `handed_over_at` timestamp NULL DEFAULT NULL,
  `handled_by` bigint unsigned DEFAULT NULL,
  `customer_identity_type` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `identity_checked` tinyint(1) NOT NULL DEFAULT '0',
  `customer_acknowledged` tinyint(1) NOT NULL DEFAULT '0',
  `status` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `rental_handovers_handover_code_unique` (`handover_code`),
  KEY `rental_handovers_rental_order_id_foreign` (`rental_order_id`),
  KEY `rental_handovers_handled_by_foreign` (`handled_by`),
  KEY `rental_handovers_status_index` (`status`),
  CONSTRAINT `rental_handovers_handled_by_foreign` FOREIGN KEY (`handled_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `rental_handovers_rental_order_id_foreign` FOREIGN KEY (`rental_order_id`) REFERENCES `rental_orders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rental_handovers`
--

LOCK TABLES `rental_handovers` WRITE;
/*!40000 ALTER TABLE `rental_handovers` DISABLE KEYS */;
/*!40000 ALTER TABLE `rental_handovers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rental_order_items`
--

DROP TABLE IF EXISTS `rental_order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rental_order_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `rental_order_id` bigint unsigned NOT NULL,
  `product_id` bigint unsigned DEFAULT NULL,
  `product_variant_id` bigint unsigned DEFAULT NULL,
  `product_name_snapshot` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `variant_name_snapshot` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rental_price_snapshot` decimal(12,2) NOT NULL,
  `quantity` smallint unsigned NOT NULL,
  `duration_days` smallint unsigned NOT NULL,
  `line_total` decimal(12,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `rental_order_items_rental_order_id_foreign` (`rental_order_id`),
  KEY `rental_order_items_product_id_foreign` (`product_id`),
  KEY `rental_order_items_product_variant_id_foreign` (`product_variant_id`),
  CONSTRAINT `rental_order_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL,
  CONSTRAINT `rental_order_items_product_variant_id_foreign` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variants` (`id`) ON DELETE SET NULL,
  CONSTRAINT `rental_order_items_rental_order_id_foreign` FOREIGN KEY (`rental_order_id`) REFERENCES `rental_orders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rental_order_items`
--

LOCK TABLES `rental_order_items` WRITE;
/*!40000 ALTER TABLE `rental_order_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `rental_order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rental_orders`
--

DROP TABLE IF EXISTS `rental_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rental_orders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_code` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_id` bigint unsigned NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `blocking_end_date` date NOT NULL,
  `duration_days` smallint unsigned NOT NULL,
  `subtotal` decimal(12,2) NOT NULL DEFAULT '0.00',
  `deposit_total` decimal(12,2) NOT NULL DEFAULT '0.00',
  `total` decimal(12,2) NOT NULL DEFAULT '0.00',
  `order_status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending_payment',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `cancellation_reason` text COLLATE utf8mb4_unicode_ci,
  `cancelled_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `rental_orders_order_code_unique` (`order_code`),
  KEY `rental_orders_customer_id_order_status_index` (`customer_id`,`order_status`),
  KEY `rental_orders_start_date_blocking_end_date_index` (`start_date`,`blocking_end_date`),
  KEY `rental_orders_blocking_end_date_index` (`blocking_end_date`),
  KEY `rental_orders_order_status_index` (`order_status`),
  CONSTRAINT `rental_orders_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rental_orders`
--

LOCK TABLES `rental_orders` WRITE;
/*!40000 ALTER TABLE `rental_orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `rental_orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rental_return_items`
--

DROP TABLE IF EXISTS `rental_return_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rental_return_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `rental_return_id` bigint unsigned NOT NULL,
  `rental_asset_assignment_id` bigint unsigned NOT NULL,
  `rental_asset_id` bigint unsigned NOT NULL,
  `asset_code_snapshot` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `condition_notes` text COLLATE utf8mb4_unicode_ci,
  `customer_acknowledged` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `return_item_assignment_unique` (`rental_asset_assignment_id`),
  KEY `rental_return_items_rental_return_id_foreign` (`rental_return_id`),
  KEY `rental_return_items_rental_asset_id_foreign` (`rental_asset_id`),
  CONSTRAINT `rental_return_items_rental_asset_assignment_id_foreign` FOREIGN KEY (`rental_asset_assignment_id`) REFERENCES `rental_asset_assignments` (`id`) ON DELETE CASCADE,
  CONSTRAINT `rental_return_items_rental_asset_id_foreign` FOREIGN KEY (`rental_asset_id`) REFERENCES `rental_assets` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `rental_return_items_rental_return_id_foreign` FOREIGN KEY (`rental_return_id`) REFERENCES `rental_returns` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rental_return_items`
--

LOCK TABLES `rental_return_items` WRITE;
/*!40000 ALTER TABLE `rental_return_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `rental_return_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rental_returns`
--

DROP TABLE IF EXISTS `rental_returns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rental_returns` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `return_code` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rental_order_id` bigint unsigned NOT NULL,
  `returned_at` timestamp NULL DEFAULT NULL,
  `received_by` bigint unsigned DEFAULT NULL,
  `customer_acknowledged` tinyint(1) NOT NULL DEFAULT '0',
  `status` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `general_notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `rental_returns_return_code_unique` (`return_code`),
  KEY `rental_returns_rental_order_id_foreign` (`rental_order_id`),
  KEY `rental_returns_received_by_foreign` (`received_by`),
  KEY `rental_returns_status_index` (`status`),
  CONSTRAINT `rental_returns_received_by_foreign` FOREIGN KEY (`received_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `rental_returns_rental_order_id_foreign` FOREIGN KEY (`rental_order_id`) REFERENCES `rental_orders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rental_returns`
--

LOCK TABLES `rental_returns` WRITE;
/*!40000 ALTER TABLE `rental_returns` DISABLE KEYS */;
/*!40000 ALTER TABLE `rental_returns` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_user`
--

DROP TABLE IF EXISTS `role_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_user` (
  `role_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`role_id`,`user_id`),
  KEY `role_user_user_id_foreign` (`user_id`),
  CONSTRAINT `role_user_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  CONSTRAINT `role_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_user`
--

LOCK TABLES `role_user` WRITE;
/*!40000 ALTER TABLE `role_user` DISABLE KEYS */;
INSERT INTO `role_user` VALUES (4,1);
/*!40000 ALTER TABLE `role_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `label` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_system` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'owner','Owner','Kontrol tertinggi aplikasi.',1,'2026-11-22 12:35:18','2026-11-22 12:35:18'),(2,'admin','Admin','Operasional bisnis sesuai permission.',1,'2026-11-22 12:35:19','2026-11-22 12:35:19'),(3,'warehouse_staff','Petugas Gudang','Operasional inventaris dan unit rental.',1,'2026-11-22 12:35:19','2026-11-22 12:35:19'),(4,'customer','Pelanggan','Pemesanan dan akses data milik sendiri.',1,'2026-11-22 12:35:19','2026-11-22 12:35:19');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales_order_items`
--

DROP TABLE IF EXISTS `sales_order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales_order_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `sales_order_id` bigint unsigned NOT NULL,
  `product_id` bigint unsigned DEFAULT NULL,
  `product_variant_id` bigint unsigned DEFAULT NULL,
  `product_name_snapshot` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `variant_name_snapshot` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sku_snapshot` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit_price_snapshot` bigint unsigned NOT NULL,
  `quantity` int unsigned NOT NULL,
  `line_total` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `sales_order_items_product_id_foreign` (`product_id`),
  KEY `sales_order_items_product_variant_id_foreign` (`product_variant_id`),
  KEY `sales_order_items_sales_order_id_index` (`sales_order_id`),
  CONSTRAINT `sales_order_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL,
  CONSTRAINT `sales_order_items_product_variant_id_foreign` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variants` (`id`) ON DELETE SET NULL,
  CONSTRAINT `sales_order_items_sales_order_id_foreign` FOREIGN KEY (`sales_order_id`) REFERENCES `sales_orders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_order_items`
--

LOCK TABLES `sales_order_items` WRITE;
/*!40000 ALTER TABLE `sales_order_items` DISABLE KEYS */;
INSERT INTO `sales_order_items` VALUES (1,1,78,78,'Tenda Series #1','Standar','GEAR-78-STD',1200000,1,1200000,'2026-11-25 22:01:49','2026-11-25 22:01:49');
/*!40000 ALTER TABLE `sales_order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales_orders`
--

DROP TABLE IF EXISTS `sales_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales_orders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_code` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_id` bigint unsigned NOT NULL,
  `subtotal` bigint unsigned NOT NULL DEFAULT '0',
  `discount_total` bigint unsigned NOT NULL DEFAULT '0',
  `total` bigint unsigned NOT NULL DEFAULT '0',
  `payment_status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unpaid',
  `order_status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending_payment',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `confirmed_at` timestamp NULL DEFAULT NULL,
  `pickup_ready_at` timestamp NULL DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `cancelled_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `cancelled_by` bigint unsigned DEFAULT NULL,
  `cancellation_reason` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `sales_orders_order_code_unique` (`order_code`),
  KEY `sales_orders_cancelled_by_foreign` (`cancelled_by`),
  KEY `sales_orders_customer_status_index` (`customer_id`,`order_status`),
  KEY `sales_orders_order_status_index` (`order_status`),
  CONSTRAINT `sales_orders_cancelled_by_foreign` FOREIGN KEY (`cancelled_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `sales_orders_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_orders`
--

LOCK TABLES `sales_orders` WRITE;
/*!40000 ALTER TABLE `sales_orders` DISABLE KEYS */;
INSERT INTO `sales_orders` VALUES (1,'GRS-20261126-DLBU',1,1200000,0,1200000,'unpaid','pending_payment',NULL,NULL,NULL,NULL,NULL,'2026-11-26 00:01:49',NULL,NULL,'2026-11-25 22:01:49','2026-11-25 22:01:49');
/*!40000 ALTER TABLE `sales_orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales_payment_attempts`
--

DROP TABLE IF EXISTS `sales_payment_attempts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales_payment_attempts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `sales_payment_id` bigint unsigned NOT NULL,
  `provider` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `provider_order_id` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `provider_transaction_id` varchar(128) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `provider_payment_type` varchar(48) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `fraud_status` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gross_amount` bigint unsigned NOT NULL,
  `currency` varchar(8) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'IDR',
  `snap_token` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `redirect_url` text COLLATE utf8mb4_unicode_ci,
  `idempotency_key` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `paid_at` timestamp NULL DEFAULT NULL,
  `failed_at` timestamp NULL DEFAULT NULL,
  `provider_metadata` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `sales_payment_attempts_provider_order_id_unique` (`provider_order_id`),
  UNIQUE KEY `sales_payment_attempts_provider_transaction_id_unique` (`provider_transaction_id`),
  KEY `sales_payment_attempts_payment_status_index` (`sales_payment_id`,`status`),
  KEY `sales_payment_attempts_status_index` (`status`),
  CONSTRAINT `sales_payment_attempts_sales_payment_id_foreign` FOREIGN KEY (`sales_payment_id`) REFERENCES `sales_payments` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_payment_attempts`
--

LOCK TABLES `sales_payment_attempts` WRITE;
/*!40000 ALTER TABLE `sales_payment_attempts` DISABLE KEYS */;
/*!40000 ALTER TABLE `sales_payment_attempts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales_payments`
--

DROP TABLE IF EXISTS `sales_payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales_payments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `sales_order_id` bigint unsigned NOT NULL,
  `method` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` bigint unsigned NOT NULL DEFAULT '0',
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unpaid',
  `proof_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reference` varchar(160) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `customer_note` text COLLATE utf8mb4_unicode_ci,
  `verification_note` text COLLATE utf8mb4_unicode_ci,
  `verified_by` bigint unsigned DEFAULT NULL,
  `verified_at` timestamp NULL DEFAULT NULL,
  `settled_at` timestamp NULL DEFAULT NULL,
  `proof_submitted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `sales_payments_verified_by_foreign` (`verified_by`),
  KEY `sales_payments_order_status_index` (`sales_order_id`,`status`),
  KEY `sales_payments_status_index` (`status`),
  CONSTRAINT `sales_payments_sales_order_id_foreign` FOREIGN KEY (`sales_order_id`) REFERENCES `sales_orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `sales_payments_verified_by_foreign` FOREIGN KEY (`verified_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_payments`
--

LOCK TABLES `sales_payments` WRITE;
/*!40000 ALTER TABLE `sales_payments` DISABLE KEYS */;
INSERT INTO `sales_payments` VALUES (1,1,'transfer',1200000,'unpaid',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-25 22:01:49','2026-11-25 22:01:49');
/*!40000 ALTER TABLE `sales_payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales_stock_reservations`
--

DROP TABLE IF EXISTS `sales_stock_reservations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales_stock_reservations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `sales_order_id` bigint unsigned NOT NULL,
  `sales_order_item_id` bigint unsigned NOT NULL,
  `product_variant_id` bigint unsigned NOT NULL,
  `quantity` int unsigned NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'reserved',
  `reserved_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `consumed_at` timestamp NULL DEFAULT NULL,
  `released_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `sales_stock_reservations_sales_order_item_id_foreign` (`sales_order_item_id`),
  KEY `sales_reservations_variant_status_index` (`product_variant_id`,`status`),
  KEY `sales_reservations_order_status_index` (`sales_order_id`,`status`),
  CONSTRAINT `sales_stock_reservations_product_variant_id_foreign` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variants` (`id`) ON DELETE CASCADE,
  CONSTRAINT `sales_stock_reservations_sales_order_id_foreign` FOREIGN KEY (`sales_order_id`) REFERENCES `sales_orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `sales_stock_reservations_sales_order_item_id_foreign` FOREIGN KEY (`sales_order_item_id`) REFERENCES `sales_order_items` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_stock_reservations`
--

LOCK TABLES `sales_stock_reservations` WRITE;
/*!40000 ALTER TABLE `sales_stock_reservations` DISABLE KEYS */;
INSERT INTO `sales_stock_reservations` VALUES (1,1,1,78,1,'reserved','2026-11-25 22:01:49','2026-11-26 00:01:49',NULL,NULL,'2026-11-25 22:01:49','2026-11-25 22:01:49');
/*!40000 ALTER TABLE `sales_stock_reservations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `settings`
--

DROP TABLE IF EXISTS `settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  `group` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'general',
  `type` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'string',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `settings_key_unique` (`key`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `settings`
--

LOCK TABLES `settings` WRITE;
/*!40000 ALTER TABLE `settings` DISABLE KEYS */;
INSERT INTO `settings` VALUES (1,'site_name','GEARORA','general','string','2026-11-22 12:35:19','2026-11-22 12:35:19'),(2,'site_tagline','Gear Up. Explore More.','general','string','2026-11-22 12:35:19','2026-11-22 12:35:19'),(3,'bank_name',NULL,'payment','string','2026-11-22 12:35:19','2026-11-22 12:35:19'),(4,'bank_account_number',NULL,'payment','string','2026-11-22 12:35:19','2026-11-22 12:35:19'),(5,'bank_account_name',NULL,'payment','string','2026-11-22 12:35:19','2026-11-22 12:35:19'),(6,'cash_location',NULL,'payment','string','2026-11-22 12:35:19','2026-11-22 12:35:19');
/*!40000 ALTER TABLE `settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock_movements`
--

DROP TABLE IF EXISTS `stock_movements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock_movements` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_variant_id` bigint unsigned NOT NULL,
  `rental_asset_id` bigint unsigned DEFAULT NULL,
  `type` enum('initial','addition','adjustment','damage','lost','rental_out','rental_return','sale') COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity_before` int DEFAULT NULL,
  `quantity_after` int DEFAULT NULL,
  `status_before` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status_after` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reason` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `stock_movements_product_variant_id_foreign` (`product_variant_id`),
  KEY `stock_movements_rental_asset_id_foreign` (`rental_asset_id`),
  KEY `stock_movements_user_id_foreign` (`user_id`),
  KEY `stock_movements_created_at_index` (`created_at`),
  CONSTRAINT `stock_movements_product_variant_id_foreign` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variants` (`id`) ON DELETE CASCADE,
  CONSTRAINT `stock_movements_rental_asset_id_foreign` FOREIGN KEY (`rental_asset_id`) REFERENCES `rental_assets` (`id`) ON DELETE SET NULL,
  CONSTRAINT `stock_movements_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock_movements`
--

LOCK TABLES `stock_movements` WRITE;
/*!40000 ALTER TABLE `stock_movements` DISABLE KEYS */;
/*!40000 ALTER TABLE `stock_movements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `trip_packages`
--

DROP TABLE IF EXISTS `trip_packages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trip_packages` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `checkout_key` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_id` bigint unsigned NOT NULL,
  `activity` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `destination` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location` varchar(160) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `experience_level` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL,
  `duration_days` smallint unsigned NOT NULL,
  `participants` smallint unsigned NOT NULL,
  `mode` varchar(8) COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `departure_time` varchar(5) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `rental_order_id` bigint unsigned DEFAULT NULL,
  `sales_order_id` bigint unsigned DEFAULT NULL,
  `plan_snapshot` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `trip_packages_code_unique` (`code`),
  UNIQUE KEY `trip_packages_checkout_key_unique` (`checkout_key`),
  KEY `trip_packages_rental_order_id_foreign` (`rental_order_id`),
  KEY `trip_packages_sales_order_id_foreign` (`sales_order_id`),
  KEY `trip_packages_customer_id_created_at_index` (`customer_id`,`created_at`),
  CONSTRAINT `trip_packages_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `trip_packages_rental_order_id_foreign` FOREIGN KEY (`rental_order_id`) REFERENCES `rental_orders` (`id`) ON DELETE SET NULL,
  CONSTRAINT `trip_packages_sales_order_id_foreign` FOREIGN KEY (`sales_order_id`) REFERENCES `sales_orders` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `trip_packages`
--

LOCK TABLES `trip_packages` WRITE;
/*!40000 ALTER TABLE `trip_packages` DISABLE KEYS */;
/*!40000 ALTER TABLE `trip_packages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `trip_recommendation_rules`
--

DROP TABLE IF EXISTS `trip_recommendation_rules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trip_recommendation_rules` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `activity` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `min_duration_days` smallint unsigned NOT NULL DEFAULT '1',
  `max_duration_days` smallint unsigned DEFAULT NULL,
  `min_participants` smallint unsigned NOT NULL DEFAULT '1',
  `max_participants` smallint unsigned DEFAULT NULL,
  `required_special_needs` json DEFAULT NULL,
  `required_experience_levels` json DEFAULT NULL,
  `product_category_id` bigint unsigned DEFAULT NULL,
  `product_id` bigint unsigned DEFAULT NULL,
  `product_variant_id` bigint unsigned DEFAULT NULL,
  `service_mode` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'semua',
  `recommended_quantity` smallint unsigned NOT NULL DEFAULT '1',
  `quantity_per_participant` tinyint(1) NOT NULL DEFAULT '0',
  `priority` int unsigned NOT NULL DEFAULT '100',
  `reason_template` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` bigint unsigned DEFAULT NULL,
  `updated_by` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `trip_recommendation_rules_product_category_id_foreign` (`product_category_id`),
  KEY `trip_recommendation_rules_product_id_foreign` (`product_id`),
  KEY `trip_recommendation_rules_product_variant_id_foreign` (`product_variant_id`),
  KEY `trip_recommendation_rules_created_by_foreign` (`created_by`),
  KEY `trip_recommendation_rules_updated_by_foreign` (`updated_by`),
  KEY `trip_rules_activity_active_priority` (`activity`,`is_active`,`priority`),
  KEY `trip_recommendation_rules_activity_index` (`activity`),
  KEY `trip_recommendation_rules_is_active_index` (`is_active`),
  CONSTRAINT `trip_recommendation_rules_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `trip_recommendation_rules_product_category_id_foreign` FOREIGN KEY (`product_category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL,
  CONSTRAINT `trip_recommendation_rules_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL,
  CONSTRAINT `trip_recommendation_rules_product_variant_id_foreign` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variants` (`id`) ON DELETE SET NULL,
  CONSTRAINT `trip_recommendation_rules_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `trip_recommendation_rules`
--

LOCK TABLES `trip_recommendation_rules` WRITE;
/*!40000 ALTER TABLE `trip_recommendation_rules` DISABLE KEYS */;
INSERT INTO `trip_recommendation_rules` VALUES (1,'Tenda untuk camping',NULL,'camping',1,NULL,1,NULL,NULL,NULL,10,NULL,NULL,'sewa',1,0,200,'Tenda utama untuk :participants peserta selama :duration hari di :destination.',1,NULL,NULL,'2026-11-22 12:35:19','2026-11-22 12:37:34'),(2,'Perlengkapan tidur',NULL,'semua',1,NULL,1,NULL,NULL,NULL,8,NULL,NULL,'semua',1,1,100,'Satu set perlengkapan tidur per peserta (:participants orang).',1,NULL,NULL,'2026-11-22 12:35:19','2026-11-22 12:37:34');
/*!40000 ALTER TABLE `trip_recommendation_rules` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `last_login_at` timestamp NULL DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'jo4e','hhhhh@gmail.com','0857888888888','jn cfj u',1,'2026-11-29 07:56:18',NULL,'$2y$12$8wg1Fw.tmXo2WfKZN87j1OBQbjB3KcHVA0gbl9Yn9wvR6mt9cgQ0O',NULL,'2026-11-25 22:00:45','2026-11-29 07:56:18');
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

-- Dump completed on 2026-12-01 16:23:23
