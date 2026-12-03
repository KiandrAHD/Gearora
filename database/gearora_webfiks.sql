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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activity_logs`
--

LOCK TABLES `activity_logs` WRITE;
/*!40000 ALTER TABLE `activity_logs` DISABLE KEYS */;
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
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Tenda & Shelter','tenda','Tenda double-layer tahan badai & kabut tebal pegunungan.','mountain','/images/products/tenda/1-tenda-1.jpg',1,1,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(2,'Tas & Carrier','carrier','Carrier ultralight & heavy-load 38L hingga 75L ergonomis.','mountain','/images/products/backpack-carrier/1-backpack-carrier-1.jpg',1,2,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(3,'Sleeping Bag & Matras','sleeping-bag','Kantong tidur bulu angsa, polar termal, & bantal/matras puncak dingin.','mountain','/images/products/sleeping-bag/1-sleeping-bag-1.jpg',1,3,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(4,'Jaket & Apparel','jaket','Jaket GORE-TEX waterproof, down parka, & windbreaker ekspedisi.','mountain','/images/products/jacket/1-jacket-1.jpg',1,4,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(5,'Sepatu & Trail Run','sepatu','Sepatu trekking ankle-support & trail running anti selip di jalur akar & batu.','mountain','/images/products/hiking-shoes/1-hiking-shoes-1.jpg',1,5,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(6,'Kompor & Penerangan','masak-lampu','Kompor portable windproof, cookset nesting, headlamp, & senter taktis.','mountain','/images/products/stove-portable/1-stove-portable-1.jpg',1,6,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(7,'Trekking Pole & Aksesori','trekking-aksesori','Trekking pole carbon, sarung tangan gunung, topi rimba, & tripod ekspedisi.','mountain','/images/products/tracking-pole/1-tracking-pole-1.jpg',1,7,'2026-12-03 12:36:42','2026-12-03 12:36:42');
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
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,1,'transfer',500000.00,500000,500000,'verified',NULL,'PAY-CWPCXS','{\"typeLabel\":\"Jaminan Awal (50%)\",\"methodLabel\":\"Transfer BCA\",\"statusLabel\":\"Lunas\"}',NULL,NULL,'2026-12-03 12:36:44','2026-12-03 12:36:44',NULL,'2026-12-03 12:36:44','2026-12-03 12:36:44'),(2,2,'midtrans',40000.00,40000,40000,'verified',NULL,'PAY-FRSJUO','{\"typeLabel\":\"Jaminan Awal (50%)\",\"methodLabel\":\"QRIS\",\"statusLabel\":\"Lunas\"}',NULL,NULL,'2026-12-03 12:36:44','2026-12-03 12:36:44',NULL,'2026-12-03 12:36:44','2026-12-03 12:36:44'),(3,3,'cash',90000.00,90000,90000,'verified',NULL,'PAY-B5ZVMP','{\"typeLabel\":\"Jaminan Awal (50%)\",\"methodLabel\":\"Tunai di Basecamp\",\"statusLabel\":\"Lunas\"}',NULL,NULL,'2026-12-03 12:36:44','2026-12-03 12:36:44',NULL,'2026-12-03 12:36:44','2026-12-03 12:36:44'),(4,5,'cash',25000.00,25000,0,'verified',NULL,'PAY-HPPYVF','{\"typeLabel\":\"Pelunasan Sisa (50%)\",\"methodLabel\":\"Tunai di Basecamp\",\"statusLabel\":\"Lunas\"}',NULL,NULL,'2026-12-03 12:36:44','2026-12-03 12:36:44',NULL,'2026-12-03 12:36:44','2026-12-03 12:36:44');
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
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_images`
--

LOCK TABLES `product_images` WRITE;
/*!40000 ALTER TABLE `product_images` DISABLE KEYS */;
INSERT INTO `product_images` VALUES (1,1,'/images/products/tenda/1-tenda-1.jpg','Eiger Stormhaven',1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(2,2,'/images/products/backpack-carrier/1-backpack-carrier-1.jpg','Osprey Atmos AG',1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(3,3,'/images/products/jacket/1-jacket-1.jpg','Arc\'teryx Beta AR',1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(4,4,'/images/products/hiking-shoes/1-hiking-shoes-1.jpg','Salomon Quest 4 GTX',1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(5,5,'/images/products/sleeping-bag/1-sleeping-bag-1.jpg','Naturehike Polar Down',1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(6,6,'/images/products/stove-portable/1-stove-portable-1.jpg','Kovea Spider Pro',1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(7,7,'/images/products/tenda/3-tenda-3.jpg','Naturehike Cloud Up Ultralight',1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(8,8,'/images/products/tenda/6-tenda-6.jpg','REI Co-op Base Camp Dome',1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(9,9,'/images/products/backpack-carrier/3-backpack-carrier-3.jpg','Deuter Aircontact Core',1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(10,10,'/images/products/backpack-carrier/6-backpack-carrier-6.jpg','Gregory Zulu Trekking Pack',1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(11,11,'/images/products/sleeping-bag/3-sleeping-bag-3.jpg','Eiger Sleep Sack Mummy 600',1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(12,12,'/images/products/sleeping-bag/5-sleeping-bag-5.jpg','Sea to Summit Ultralight Mat & Pillow',1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(13,13,'/images/products/jacket/2-jacket-2.jpg','The North Face Summit Down Parka',1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(14,14,'/images/products/jacket/5-jacket-5.jpg','Patagonia Torrentshell 3L Jacket',1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(15,15,'/images/products/hiking-shoes/2-hiking-shoes-2.jpg','Merrell Moab 3 Mid GTX',1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(16,16,'/images/products/trail-run-shoes/1-trail-run-shoes-1.jpg','Salomon Speedcross 6 Trail Run',1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(17,17,'/images/products/trail-run-shoes/4-trail-run-shoes-4.jpg','Hoka Speedgoat 5 Trail Shoes',1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(18,18,'/images/products/stove-portable/2-stove-portable-2.jpg','Jetboil Flash Cooking System',1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(19,19,'/images/products/headlamp/1-headlamp-1.jpg','Black Diamond Spot 400 Headlamp',1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(20,20,'/images/products/flashlight/1-flashlight-1.jpg','Fenix PD36R Pro Tactical Flashlight',1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(21,21,'/images/products/tracking-pole/1-tracking-pole-1.jpg','Black Diamond Trail Pro Trekking Pole',1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(22,22,'/images/products/gloves/1-gloves-1.jpg','The North Face Montana Gore-Tex Gloves',1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(23,23,'/images/products/hat/1-hat-1.jpg','Eiger Rimba Tropic Field Hat',1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(24,24,'/images/products/tripod/1-tripod-1.jpg','Ulanzi Zero Y Carbon Travel Tripod',1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42');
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
) ENGINE=InnoDB AUTO_INCREMENT=75 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_variants`
--

LOCK TABLES `product_variants` WRITE;
/*!40000 ALTER TABLE `product_variants` DISABLE KEYS */;
INSERT INTO `product_variants` VALUES (1,1,'2P','GR-1-1-2P','{\"size\": \"2P\"}',80000.00,1250000.00,3,1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(2,1,'4P','GR-1-2-4P','{\"size\": \"4P\"}',80000.00,1250000.00,4,1,1,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(3,1,'6P','GR-1-3-6P','{\"size\": \"6P\"}',80000.00,1250000.00,2,1,2,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(4,2,'50L (S/M)','GR-2-1-50L-SM','{\"size\": \"50L (S/M)\"}',60000.00,1150000.00,3,1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(5,2,'65L (M/L)','GR-2-2-65L-ML','{\"size\": \"65L (M/L)\"}',60000.00,1150000.00,5,1,1,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(6,2,'75L (XL)','GR-2-3-75L-XL','{\"size\": \"75L (XL)\"}',60000.00,1150000.00,2,1,2,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(7,3,'S','GR-3-1-S','{\"size\": \"S\"}',50000.00,1450000.00,2,1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(8,3,'M','GR-3-2-M','{\"size\": \"M\"}',50000.00,1450000.00,4,1,1,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(9,3,'L','GR-3-3-L','{\"size\": \"L\"}',50000.00,1450000.00,5,1,2,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(10,3,'XL','GR-3-4-XL','{\"size\": \"XL\"}',50000.00,1450000.00,3,1,3,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(11,3,'XXL','GR-3-5-XXL','{\"size\": \"XXL\"}',50000.00,1450000.00,1,1,4,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(12,4,'39','GR-4-1-39','{\"size\": \"39\"}',55000.00,1120000.00,1,1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(13,4,'40','GR-4-2-40','{\"size\": \"40\"}',55000.00,1120000.00,2,1,1,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(14,4,'41','GR-4-3-41','{\"size\": \"41\"}',55000.00,1120000.00,3,1,2,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(15,4,'42','GR-4-4-42','{\"size\": \"42\"}',55000.00,1120000.00,4,1,3,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(16,4,'43','GR-4-5-43','{\"size\": \"43\"}',55000.00,1120000.00,2,1,4,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(17,4,'44','GR-4-6-44','{\"size\": \"44\"}',55000.00,1120000.00,1,1,5,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(18,5,'Regular (â‰¤175cm)','GR-5-1-REGULAR-175CM','{\"size\": \"Regular (â‰¤175cm)\"}',30000.00,420000.00,6,1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(19,5,'Long (â‰¤190cm)','GR-5-2-LONG-190CM','{\"size\": \"Long (â‰¤190cm)\"}',30000.00,420000.00,4,1,1,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(20,6,'All-Size (Set Cookset)','GR-6-1-ALL-SIZE-SET-COOKSET','{\"size\": \"All-Size (Set Cookset)\"}',25000.00,310000.00,5,1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(21,7,'1P Solo','GR-7-1-1P-SOLO','{\"size\": \"1P Solo\"}',70000.00,1480000.00,2,1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(22,7,'2P Ultralight','GR-7-2-2P-ULTRALIGHT','{\"size\": \"2P Ultralight\"}',70000.00,1480000.00,5,1,1,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(23,7,'3P Trek','GR-7-3-3P-TREK','{\"size\": \"3P Trek\"}',70000.00,1480000.00,3,1,2,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(24,8,'4P Dome','GR-8-1-4P-DOME','{\"size\": \"4P Dome\"}',110000.00,2450000.00,3,1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(25,8,'6P Expedition','GR-8-2-6P-EXPEDITION','{\"size\": \"6P Expedition\"}',110000.00,2450000.00,2,1,1,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(26,9,'50+10L','GR-9-1-5010L','{\"size\": \"50+10L\"}',65000.00,1380000.00,4,1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(27,9,'60+10L','GR-9-2-6010L','{\"size\": \"60+10L\"}',65000.00,1380000.00,3,1,1,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(28,9,'70+10L','GR-9-3-7010L','{\"size\": \"70+10L\"}',65000.00,1380000.00,2,1,2,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(29,10,'35L Summit','GR-10-1-35L-SUMMIT','{\"size\": \"35L Summit\"}',45000.00,980000.00,3,1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(30,10,'45L Multi-Day','GR-10-2-45L-MULTI-DAY','{\"size\": \"45L Multi-Day\"}',45000.00,980000.00,5,1,1,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(31,10,'55L Trek','GR-10-3-55L-TREK','{\"size\": \"55L Trek\"}',45000.00,980000.00,2,1,2,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(32,11,'Regular (205Ã—75cm)','GR-11-1-REGULAR-20575CM','{\"size\": \"Regular (205Ã—75cm)\"}',25000.00,365000.00,6,1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(33,11,'Large (220Ã—80cm)','GR-11-2-LARGE-22080CM','{\"size\": \"Large (220Ã—80cm)\"}',25000.00,365000.00,4,1,1,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(34,12,'Regular Pad + Pillow','GR-12-1-REGULAR-PAD-PILLOW','{\"size\": \"Regular Pad + Pillow\"}',22000.00,490000.00,5,1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(35,12,'Large Pad + Pillow','GR-12-2-LARGE-PAD-PILLOW','{\"size\": \"Large Pad + Pillow\"}',22000.00,490000.00,3,1,1,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(36,13,'S','GR-13-1-S','{\"size\": \"S\"}',55000.00,1580000.00,2,1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(37,13,'M','GR-13-2-M','{\"size\": \"M\"}',55000.00,1580000.00,3,1,1,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(38,13,'L','GR-13-3-L','{\"size\": \"L\"}',55000.00,1580000.00,4,1,2,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(39,13,'XL','GR-13-4-XL','{\"size\": \"XL\"}',55000.00,1580000.00,3,1,3,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(40,14,'S','GR-14-1-S','{\"size\": \"S\"}',45000.00,1220000.00,3,1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(41,14,'M','GR-14-2-M','{\"size\": \"M\"}',45000.00,1220000.00,4,1,1,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(42,14,'L','GR-14-3-L','{\"size\": \"L\"}',45000.00,1220000.00,5,1,2,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(43,14,'XL','GR-14-4-XL','{\"size\": \"XL\"}',45000.00,1220000.00,2,1,3,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(44,15,'39','GR-15-1-39','{\"size\": \"39\"}',50000.00,1050000.00,2,1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(45,15,'40','GR-15-2-40','{\"size\": \"40\"}',50000.00,1050000.00,3,1,1,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(46,15,'41','GR-15-3-41','{\"size\": \"41\"}',50000.00,1050000.00,3,1,2,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(47,15,'42','GR-15-4-42','{\"size\": \"42\"}',50000.00,1050000.00,4,1,3,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(48,15,'43','GR-15-5-43','{\"size\": \"43\"}',50000.00,1050000.00,3,1,4,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(49,15,'44','GR-15-6-44','{\"size\": \"44\"}',50000.00,1050000.00,2,1,5,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(50,16,'39','GR-16-1-39','{\"size\": \"39\"}',45000.00,990000.00,2,1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(51,16,'40','GR-16-2-40','{\"size\": \"40\"}',45000.00,990000.00,3,1,1,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(52,16,'41','GR-16-3-41','{\"size\": \"41\"}',45000.00,990000.00,4,1,2,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(53,16,'42','GR-16-4-42','{\"size\": \"42\"}',45000.00,990000.00,4,1,3,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(54,16,'43','GR-16-5-43','{\"size\": \"43\"}',45000.00,990000.00,2,1,4,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(55,17,'40','GR-17-1-40','{\"size\": \"40\"}',48000.00,1080000.00,2,1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(56,17,'41','GR-17-2-41','{\"size\": \"41\"}',48000.00,1080000.00,3,1,1,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(57,17,'42','GR-17-3-42','{\"size\": \"42\"}',48000.00,1080000.00,3,1,2,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(58,17,'43','GR-17-4-43','{\"size\": \"43\"}',48000.00,1080000.00,2,1,3,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(59,17,'44','GR-17-5-44','{\"size\": \"44\"}',48000.00,1080000.00,1,1,4,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(60,18,'1.0L FluxRing Set','GR-18-1-10L-FLUXRING-SET','{\"size\": \"1.0L FluxRing Set\"}',35000.00,780000.00,4,1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(61,18,'1.8L Sumo Group Set','GR-18-2-18L-SUMO-GROUP-SET','{\"size\": \"1.8L Sumo Group Set\"}',35000.00,780000.00,2,1,1,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(62,19,'Unit + Rechargeable BD1500','GR-19-1-UNIT-RECHARGEABLE-BD1500','{\"size\": \"Unit + Rechargeable BD1500\"}',18000.00,380000.00,8,1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(63,19,'Unit + Extra Pack AAA','GR-19-2-UNIT-EXTRA-PACK-AAA','{\"size\": \"Unit + Extra Pack AAA\"}',18000.00,380000.00,5,1,1,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(64,20,'Senter + Baterai 5000mAh','GR-20-1-SENTER-BATERAI-5000MAH','{\"size\": \"Senter + Baterai 5000mAh\"}',20000.00,460000.00,6,1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(65,20,'Senter + Lampion Diffuser','GR-20-2-SENTER-LAMPION-DIFFUSER','{\"size\": \"Senter + Lampion Diffuser\"}',20000.00,460000.00,4,1,1,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(66,21,'1 Batang (Single Pole)','GR-21-1-1-BATANG-SINGLE-POLE','{\"size\": \"1 Batang (Single Pole)\"}',20000.00,410000.00,6,1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(67,21,'Sepasang (2 Batang / Pair)','GR-21-2-SEPASANG-2-BATANG-PAIR','{\"size\": \"Sepasang (2 Batang / Pair)\"}',20000.00,410000.00,7,1,1,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(68,22,'M','GR-22-1-M','{\"size\": \"M\"}',15000.00,285000.00,4,1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(69,22,'L','GR-22-2-L','{\"size\": \"L\"}',15000.00,285000.00,6,1,1,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(70,22,'XL','GR-22-3-XL','{\"size\": \"XL\"}',15000.00,285000.00,3,1,2,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(71,23,'M/L (56â€“58cm)','GR-23-1-ML-56-58CM','{\"size\": \"M/L (56â€“58cm)\"}',12000.00,175000.00,8,1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(72,23,'XL (59â€“61cm)','GR-23-2-XL-59-61CM','{\"size\": \"XL (59â€“61cm)\"}',12000.00,175000.00,4,1,1,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(73,24,'Tripod + Arca Plate + Clamp HP','GR-24-1-TRIPOD-ARCA-PLATE-CLAMP-HP','{\"size\": \"Tripod + Arca Plate + Clamp HP\"}',30000.00,650000.00,4,1,0,'2026-12-03 12:36:42','2026-12-03 12:36:42'),(74,24,'Tripod + Ballhead Pro','GR-24-2-TRIPOD-BALLHEAD-PRO','{\"size\": \"Tripod + Ballhead Pro\"}',30000.00,650000.00,2,1,1,'2026-12-03 12:36:42','2026-12-03 12:36:42');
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
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,1,'Eiger Stormhaven','eiger-stormhaven-1','Outer Fly: 210T Ripstop Polyester PU 3000mm Â· Frame: Aluminum Alloy 8.5mm Â· Pasak: 14 pcs Duralumin.','EIGER','both','active','{\"specs\": \"Outer Fly: 210T Ripstop Polyester PU 3000mm Â· Frame: Aluminum Alloy 8.5mm Â· Pasak: 14 pcs Duralumin.\", \"serial\": \"GR-EQ//TND-01\", \"gallery\": [\"/images/products/tenda/1-tenda-1.jpg\", \"/images/products/tenda/2-tenda-2.jpg\", \"/images/editorial/story-alpine.jpg\"], \"hasSize\": true, \"condition\": \"Baik Â· Lulus Uji Waterproof PU3000\", \"elevGrade\": \"3.428 MDPL Â· STORMPROOF\", \"guideTime\": \"Â± 8 Menit Pemasangan Â· 2 Orang\", \"sizeLabel\": \"Kapasitas Tenda\", \"guideSteps\": [{\"desc\": \"Bersihkan area dari batu tajam/ranting, bentangkan footprint/alas, lalu gelar inner tent menghadap arah angin.\", \"step\": \"01 Â· Tapak & Footprint\"}, {\"desc\": \"Sambungkan 2 batang frame aluminum alloy secara menyilang, masukkan ujung pin ke lubang grommet di 4 sudut tenda.\", \"step\": \"02 Â· Rangkai Frame Alloy\"}, {\"desc\": \"Pasang klip inner tent ke frame, lalu tudungkan flysheet luar (PU 3000mm) dan kencangkan buckle di keempat sudut.\", \"step\": \"03 Â· Kaitkan Klip & Flysheet\"}, {\"desc\": \"Tancapkan 14 pasak duralumin miring 45Â° dan tarik guyline (tali badai) agar air hujan tidak menggenang.\", \"step\": \"04 Â· Pasak & Tali Badai\"}], \"guideTitle\": \"Panduan Pemasangan & Perawatan Tenda Eiger Stormhaven\", \"categoryKey\": \"Tenda\", \"defaultSize\": \"4P\", \"rentedStock\": 2, \"guideWarning\": \"Jangan menyalakan kompor di dalam inner tent & pastikan kain tenda dikeringkan/dianginkan sebelum dilipat kembali ke tas.\"}',1,40000.00,80000.00,1250000.00,1,'/images/products/tenda/1-tenda-1.jpg','2026-12-03 12:36:42','2026-12-03 12:36:42'),(2,2,'Osprey Atmos AG','osprey-atmos-ag-2','Material: High-Tenacity Nylon Â· Backsystem: Anti-Gravity 3D Suspended Mesh Â· Termasuk Raincover bawaan.','OSPREY','both','active','{\"specs\": \"Material: High-Tenacity Nylon Â· Backsystem: Anti-Gravity 3D Suspended Mesh Â· Termasuk Raincover bawaan.\", \"serial\": \"GR-EQ//CRR-02\", \"gallery\": [\"/images/products/backpack-carrier/1-backpack-carrier-1.jpg\", \"/images/products/backpack-carrier/2-backpack-carrier-2.jpg\"], \"hasSize\": true, \"condition\": \"Baik Â· Buckle & Backsystem Utuh\", \"elevGrade\": \"ANTI-GRAVITY Â· ERGO TORSO\", \"guideTime\": \"Â± 5 Menit Penyetelan Backsystem\", \"sizeLabel\": \"Ukuran Liter / Torso\", \"guideSteps\": [{\"desc\": \"Masukkan sleeping bag dan pakaian ganti di kompartemen dasar carrier sebagai bantalan.\", \"step\": \"01 Â· Zona Bawah (Ringan)\"}, {\"desc\": \"Letakkan tenda, logistik makanan, dan kompor menempel dekat punggung agar titik gravitasi stabil.\", \"step\": \"02 Â· Zona Tengah (Berat)\"}, {\"desc\": \"Simpan jas hujan, headlamp, P3K, dan camilan di kepala carrier (top lid).\", \"step\": \"03 Â· Zona Atas (Akses Cepat)\"}, {\"desc\": \"Kencangkan sabuk pinggang (hipbelt) hingga 70% beban bertumpu di pinggul, baru sesuaikan shoulder strap.\", \"step\": \"04 Â· Kunci Hipbelt & Sternum\"}], \"guideTitle\": \"Panduan Packing & Penyetelan Torso Osprey Atmos AG\", \"categoryKey\": \"Carrier\", \"defaultSize\": \"65L (M/L)\", \"rentedStock\": 3, \"guideWarning\": \"Gunakan raincover bawaan di kantong bawah saat hujan/kabut tebal, dan jangan mengangkat carrier hanya dari satu tali bahu.\"}',1,30000.00,60000.00,1150000.00,1,'/images/products/backpack-carrier/1-backpack-carrier-1.jpg','2026-12-03 12:36:42','2026-12-03 12:36:42'),(3,4,'Arc\'teryx Beta AR','arcteryx-beta-ar-3','Membran 3-Layer GORE-TEX Waterproof 28.000mm Â· Windproof 100% Â· Ventilasi Pit-Zip Â· StormHood.','ARC\'TERYX','both','active','{\"specs\": \"Membran 3-Layer GORE-TEX Waterproof 28.000mm Â· Windproof 100% Â· Ventilasi Pit-Zip Â· StormHood.\", \"serial\": \"GR-EQ//JKT-03\", \"gallery\": [\"/images/products/jacket/1-jacket-1.jpg\", \"/images/products/jacket/10-jacket-10.jpg\"], \"hasSize\": true, \"condition\": \"Baik Â· Seam-Seal Steril & Rapat\", \"elevGrade\": \"GORE-TEX PRO Â· H2O SHELL\", \"guideTime\": \"Sistem 3-Layer Pendakian\", \"sizeLabel\": \"Ukuran Jaket (Unisex)\", \"guideSteps\": [{\"desc\": \"Gunakan pakaian dalam berbahan quick-dry/merino (hindari katun yang menyerap keringat).\", \"step\": \"01 Â· Base Layer\"}, {\"desc\": \"Tambahkan fleece/inner polar saat suhu turun di bawah 12Â°C.\", \"step\": \"02 Â· Mid Layer (Insulasi)\"}, {\"desc\": \"Kenakan jaket Arc\'teryx Beta AR sebagai penahan angin/hujan; buka ritsleting ketiak (pit-zip) saat menanjak.\", \"step\": \"03 Â· Outer Shell & Pit-Zip\"}, {\"desc\": \"Tarik stopper tudung kepala dan velcro pergelangan tangan agar air hujan tidak merembes.\", \"step\": \"04 Â· Pengaturan Hood & Cuff\"}], \"guideTitle\": \"Panduan Layering & Penggunaan Jaket Arc\'teryx Beta AR\", \"categoryKey\": \"Jaket\", \"defaultSize\": \"L\", \"rentedStock\": 2, \"guideWarning\": \"Jangan mencuci jaket dengan deterjen pelembut (softener) atau menyetrika membran waterproof.\"}',1,25000.00,50000.00,1450000.00,1,'/images/products/jacket/1-jacket-1.jpg','2026-12-03 12:36:42','2026-12-03 12:36:42'),(4,5,'Salomon Quest 4 GTX','salomon-quest-4-gtx-4','Upper: Nubuck Leather + GORE-TEX Membrane Â· Outsole: All-Terrain Contagrip Â· 4D Advanced Chassis.','SALOMON','both','active','{\"specs\": \"Upper: Nubuck Leather + GORE-TEX Membrane Â· Outsole: All-Terrain Contagrip Â· 4D Advanced Chassis.\", \"serial\": \"GR-EQ//BOT-04\", \"gallery\": [\"/images/products/hiking-shoes/1-hiking-shoes-1.jpg\", \"/images/products/hiking-shoes/10-hiking-shoes-10.jpg\"], \"hasSize\": true, \"condition\": \"Baik Â· Outsole Tebal & Steril\", \"elevGrade\": \"CONTAGRIP Â· ANKLE LOCK\", \"guideTime\": \"Teknik Heel-Lock Lacing\", \"sizeLabel\": \"Ukuran Sepatu (EUR)\", \"guideSteps\": [{\"desc\": \"Gunakan kaos kaki tebal di atas mata kaki untuk mencegah lecet (blister).\", \"step\": \"01 Â· Kaos Kaki Trekking\"}, {\"desc\": \"Longgarkan sedikit ikatan di kait paling atas agar pergelangan kaki fleksibel melangkah.\", \"step\": \"02 Â· Saat Menanjak\"}, {\"desc\": \"Kencangkan simpul pengunci tumit (heel-lock) agar jari kaki tidak menabrak ujung depan sepatu.\", \"step\": \"03 Â· Saat Turun Gunung\"}, {\"desc\": \"Cukup bilas lumpur di outsole; jangan menjemur sepatu kulit langsung di dekat bara api unggun.\", \"step\": \"04 Â· Pembersihan Lumpur\"}], \"guideTitle\": \"Panduan Pemakaian & Ikatan Tali Sepatu Salomon Quest 4 GTX\", \"categoryKey\": \"Sepatu\", \"defaultSize\": \"42\", \"rentedStock\": 2, \"guideWarning\": \"Jangan mengeringkan sepatu di atas bara api karena dapat merusak lem outsole Contagrip.\"}',1,27500.00,55000.00,1120000.00,1,'/images/products/hiking-shoes/1-hiking-shoes-1.jpg','2026-12-03 12:36:42','2026-12-03 12:36:42'),(5,3,'Naturehike Polar Down','naturehike-polar-down-5','Comfort Rating: 0Â°C s.d. -5Â°C Â· Inner: Thermal Down & Fleece Â· Outer: 400T Water-Repellent Nylon.','NATUREHIKE','both','active','{\"specs\": \"Comfort Rating: 0Â°C s.d. -5Â°C Â· Inner: Thermal Down & Fleece Â· Outer: 400T Water-Repellent Nylon.\", \"serial\": \"GR-EQ//SLB-05\", \"gallery\": [\"/images/products/sleeping-bag/1-sleeping-bag-1.jpg\", \"/images/products/sleeping-bag/2-sleeping-bag-2.jpg\"], \"hasSize\": true, \"condition\": \"Baik Â· Sanitasi Uap & Bersih\", \"elevGrade\": \"-5Â°C Â· THERMAL MUMMY\", \"guideTime\": \"Isolasi Termal Maksimal\", \"sizeLabel\": \"Ukuran Panjang Badan\", \"guideSteps\": [{\"desc\": \"Selalu gelar matras di bawah sleeping bag agar hawa dingin tanah tidak menyerap panas tubuh.\", \"step\": \"01 Â· Gunakan Matras Alas\"}, {\"desc\": \"Keluarkan sleeping bag dari kantong kompresi 10 menit sebelum tidur agar serat termal mengembang.\", \"step\": \"02 Â· Kembangkan Loft 10 Menit\"}, {\"desc\": \"Kencangkan tali kerut di sekitar kepala dan leher untuk mengunci udara hangat di dalam.\", \"step\": \"03 Â· Tarik Drawcord Tudung\"}, {\"desc\": \"Saat mengemas, masukkan dari bagian kaki lebih dulu sambil ditekan agar udara keluar.\", \"step\": \"04 Â· Masukkan ke Stuff Sack\"}], \"guideTitle\": \"Panduan Tidur Hangat & Cara Menggulung Naturehike Polar Down\", \"categoryKey\": \"Sleeping Bag\", \"defaultSize\": \"Regular (â‰¤175cm)\", \"rentedStock\": 2, \"guideWarning\": \"Selalu lapisi bagian luar dengan drybag/plastik di dalam carrier agar tetap kering 100%.\"}',1,15000.00,30000.00,420000.00,1,'/images/products/sleeping-bag/1-sleeping-bag-1.jpg','2026-12-03 12:36:42','2026-12-03 12:36:42'),(6,6,'Kovea Spider Pro','kovea-spider-pro-6','Daya Api: 3200W Anti-Flare Preheating Tube Â· Material: Stainless & Aluminum Â· Berat Total: 480g.','KOVEA','both','active','{\"specs\": \"Daya Api: 3200W Anti-Flare Preheating Tube Â· Material: Stainless & Aluminum Â· Berat Total: 480g.\", \"serial\": \"GR-EQ//STV-06\", \"gallery\": [\"/images/products/stove-portable/1-stove-portable-1.jpg\", \"/images/products/headlamp/1-headlamp-1.jpg\"], \"hasSize\": false, \"condition\": \"Baik Â· Pemantik Piezo Aktif\", \"elevGrade\": \"3200W Â· ROTARY FLAME\", \"guideTime\": \"Protokol Keamanan Api\", \"sizeLabel\": \"Paket Standar\", \"guideSteps\": [{\"desc\": \"Pastikan keran pengatur gas dalam posisi tertutup penuh (+) sebelum memasang tabung gas.\", \"step\": \"01 Â· Tutup Katup Dulu\"}, {\"desc\": \"Buka kaki penyangga panci penuh dan kunci tabung gas hingga tidak terdengar desisan.\", \"step\": \"02 Â· Pasang di Permukaan Rata\"}, {\"desc\": \"Putar keran gas perlahan 1/4 putaran lalu tekan tombol pemantik hingga api biru menyala stabil.\", \"step\": \"03 Â· Nyalakan Pemantik Piezo\"}, {\"desc\": \"Matikan keran gas, tunggu tungku dingin 3 menit, lalu lepaskan tabung sebelum dikemas.\", \"step\": \"04 Â· Lepas Tabung Setelah Dingin\"}], \"guideTitle\": \"Panduan Aman Menyalakan Kompor Kovea Spider Pro\", \"categoryKey\": \"Masak & Lampu\", \"defaultSize\": \"All-Size (Set Cookset)\", \"rentedStock\": 1, \"guideWarning\": \"Wajib digunakan di luar tenda atau di area vestibule terbuka dengan sirkulasi udara lancar.\"}',1,12500.00,25000.00,310000.00,1,'/images/products/stove-portable/1-stove-portable-1.jpg','2026-12-03 12:36:42','2026-12-03 12:36:42'),(7,1,'Naturehike Cloud Up Ultralight','naturehike-cloud-up-ultralight-7','Flysheet: 20D Silicone Coated Nylon PU 4000mm Â· Pole: 7001 Aluminum Y-Structure Â· Bobot: 1.45 kg.','NATUREHIKE','both','active','{\"specs\": \"Flysheet: 20D Silicone Coated Nylon PU 4000mm Â· Pole: 7001 Aluminum Y-Structure Â· Bobot: 1.45 kg.\", \"serial\": \"GR-EQ//TND-07\", \"gallery\": [\"/images/products/tenda/3-tenda-3.jpg\", \"/images/products/tenda/4-tenda-4.jpg\", \"/images/products/tenda/5-tenda-5.jpg\"], \"hasSize\": true, \"condition\": \"Baik Â· Frame DAC Y-Pole & Footprint Lengkap\", \"elevGrade\": \"ULTRALIGHT 20D Â· SILNYLON\", \"guideTime\": \"Â± 5 Menit Pemasangan Cepat Â· 1 Orang\", \"sizeLabel\": \"Kapasitas Ultralight\", \"guideSteps\": [{\"desc\": \"Bentangkan footprint sesuai bentuk heksagonal inner tent dan pasak kedua sudut belakang.\", \"step\": \"01 Â· Gelar Footprint & Inner\"}, {\"desc\": \"Sambungkan rangkaian frame Y-Pole tunggal hingga terkunci otomatis oleh shock-cord.\", \"step\": \"02 Â· Rangkai Satu Frame Y-Pole\"}, {\"desc\": \"Pasang seluruh kait plastik inner tent ke batang Y-Pole sampai kubah berdiri tegak.\", \"step\": \"03 Â· Cantolkan Hook Inner\"}, {\"desc\": \"Pasang flysheet 20D Silnylon, kaitkan buckle sudut, dan tarik pasak vestibule depan.\", \"step\": \"04 Â· Tutup Flysheet & Vestibule\"}], \"guideTitle\": \"Panduan Mendirikan Tenda Naturehike Cloud Up Y-Pole\", \"categoryKey\": \"Tenda\", \"defaultSize\": \"2P Ultralight\", \"rentedStock\": 2, \"guideWarning\": \"Hindari menarik ritsleting vestibule secara paksa saat kain flysheet terlalu tegang.\"}',1,35000.00,70000.00,1480000.00,0,'/images/products/tenda/3-tenda-3.jpg','2026-12-03 12:36:42','2026-12-03 12:36:42'),(8,1,'REI Co-op Base Camp Dome','rei-co-op-base-camp-dome-8','Struktur 4-Pole Geodesic Dome Â· 2 Pintu Vestibule Luas Â· Rainfly 75D Polyester Taffeta PU 3500mm.','REI CO-OP','both','active','{\"specs\": \"Struktur 4-Pole Geodesic Dome Â· 2 Pintu Vestibule Luas Â· Rainfly 75D Polyester Taffeta PU 3500mm.\", \"serial\": \"GR-EQ//TND-08\", \"gallery\": [\"/images/products/tenda/6-tenda-6.jpg\", \"/images/products/tenda/7-tenda-7.jpg\", \"/images/products/tenda/8-tenda-8.jpg\"], \"hasSize\": true, \"condition\": \"Baik Â· 4-Pole Geodesic Tahan Angin Kencang\", \"elevGrade\": \"BASECAMP DOME Â· WIND-SHIELD\", \"guideTime\": \"Â± 10 Menit Pemasangan Â· 2â€“3 Orang\", \"sizeLabel\": \"Kapasitas Tim / Keluarga\", \"guideSteps\": [{\"desc\": \"Pilih area lapang minimal 3x3 meter dan gelar lantai tenda beserta footprint pelindung.\", \"step\": \"01 Â· Bentangkan Tapak Utama\"}, {\"desc\": \"Masukkan 2 frame utama diagonal melalui sleeve tengah untuk membentuk kubah dasar.\", \"step\": \"02 Â· Silangkan 2 Frame Utama\"}, {\"desc\": \"Tambahkan 2 frame penyangga sisi untuk memperluas ruang kepala dan teras vestibule.\", \"step\": \"03 Â· Pasang 2 Frame Sayap\"}, {\"desc\": \"Pasang flysheet penuh dan tancapkan pasak badai di ke-8 sudut untuk stabilitas puncak.\", \"step\": \"04 Â· Kencangkan 8 Titik Guyline\"}], \"guideTitle\": \"Panduan Pemasangan Tenda Tim REI Co-op Base Camp Dome\", \"categoryKey\": \"Tenda\", \"defaultSize\": \"4P Dome\", \"rentedStock\": 1, \"guideWarning\": \"Bagi beban bawaan tenda (inner, flysheet, dan frame) ke 2 anggota tim agar distribusi beban carrier merata.\"}',1,55000.00,110000.00,2450000.00,0,'/images/products/tenda/6-tenda-6.jpg','2026-12-03 12:36:42','2026-12-03 12:36:42'),(9,2,'Deuter Aircontact Core','deuter-aircontact-core-9','Material: 500D Textura Polyamide Â· Sistem Torso VariQuick Adjustable Â· Y-Frame Aluminum Â· Bukaan Depan J-Zip.','DEUTER','both','active','{\"specs\": \"Material: 500D Textura Polyamide Â· Sistem Torso VariQuick Adjustable Â· Y-Frame Aluminum Â· Bukaan Depan J-Zip.\", \"serial\": \"GR-EQ//CRR-09\", \"gallery\": [\"/images/products/backpack-carrier/3-backpack-carrier-3.jpg\", \"/images/products/backpack-carrier/4-backpack-carrier-4.jpg\", \"/images/products/backpack-carrier/5-backpack-carrier-5.jpg\"], \"hasSize\": true, \"condition\": \"Baik Â· Busa Aircontact & Raincover Lengkap\", \"elevGrade\": \"AIRCONTACT Â· VARIQUICK\", \"guideTime\": \"Â± 4 Menit Penyesuaian Torso\", \"sizeLabel\": \"Kapasitas Liter\", \"guideSteps\": [{\"desc\": \"Lepas velcro panel punggung dan sesuaikan ketinggian shoulder strap dengan panjang tulang punggung.\", \"step\": \"01 Â· Atur Tinggi VariQuick\"}, {\"desc\": \"Gunakan ritsleting depan berbentuk J untuk mengambil barang di tengah carrier tanpa membongkar isi atas.\", \"step\": \"02 Â· Manfaatkan Bukaan J-Zip\"}, {\"desc\": \"Posisikan bantalan pinggul tepat di tulang iliaka lalu tarik tali pengencang ke arah depan.\", \"step\": \"03 Â· Kunci VariFlex Hipfin\"}, {\"desc\": \"Kencangkan tali penarik di atas bahu hingga membentuk sudut 45 derajat agar carrier rapat ke punggung.\", \"step\": \"04 Â· Tarik Load Lifter 45Â°\"}], \"guideTitle\": \"Panduan Penyetelan VariQuick & Packing Deuter Aircontact\", \"categoryKey\": \"Carrier\", \"defaultSize\": \"50+10L\", \"rentedStock\": 2, \"guideWarning\": \"Pastikan beban maksimum tidak melebihi 22 kg dan seluruh strap dikencangkan agar tidak tersangkut dahan.\"}',1,32500.00,65000.00,1380000.00,0,'/images/products/backpack-carrier/3-backpack-carrier-3.jpg','2026-12-03 12:36:42','2026-12-03 12:36:42'),(10,2,'Gregory Zulu Trekking Pack','gregory-zulu-trekking-pack-10','FreeFloat Dynamic Suspension Â· 400D Ripstop Polyester Â· Kantong Hipbelt Lebar Â· Kompatibel Water Bladder 3L.','GREGORY','both','active','{\"specs\": \"FreeFloat Dynamic Suspension Â· 400D Ripstop Polyester Â· Kantong Hipbelt Lebar Â· Kompatibel Water Bladder 3L.\", \"serial\": \"GR-EQ//CRR-10\", \"gallery\": [\"/images/products/backpack-carrier/6-backpack-carrier-6.jpg\", \"/images/products/backpack-carrier/7-backpack-carrier-7.jpg\", \"/images/products/backpack-carrier/8-backpack-carrier-8.jpg\"], \"hasSize\": true, \"condition\": \"Baik Â· Jaring Ventilasi Punggung Kencang\", \"elevGrade\": \"FREEFLOAT Â· SUMMIT PACK\", \"guideTime\": \"Â± 3 Menit Persiapan Jalur\", \"sizeLabel\": \"Kapasitas Daypack / Semi-Carrier\", \"guideSteps\": [{\"desc\": \"Gantung kantong air di slot internal dan keluarkan selang minum melalui lubang H2O di bahu kanan.\", \"step\": \"01 Â· Pasang Water Bladder\"}, {\"desc\": \"Tempatkan jaket cadangan dan logistik berat di dekat jaring punggung FreeFloat.\", \"step\": \"02 Â· Distribusi Beban Tengah\"}, {\"desc\": \"Gunakan loop elastis di sisi depan kiri untuk mengikat trekking pole saat melewati jalur scrambling.\", \"step\": \"03 Â· Kaitkan Trekking Pole\"}, {\"desc\": \"Geser klip dada setinggi 5 cm di bawah tulang selangka agar pernapasan tetap lega saat menanjak.\", \"step\": \"04 Â· Sesuaikan Sternum Strap\"}], \"guideTitle\": \"Panduan Packing Ringkas & Summit Attack Gregory Zulu\", \"categoryKey\": \"Carrier\", \"defaultSize\": \"45L Multi-Day\", \"rentedStock\": 1, \"guideWarning\": \"Jangan menaruh benda tajam tanpa pelindung langsung menempel pada jaring mesh punggung.\"}',1,22500.00,45000.00,980000.00,0,'/images/products/backpack-carrier/6-backpack-carrier-6.jpg','2026-12-03 12:36:42','2026-12-03 12:36:42'),(11,3,'Eiger Sleep Sack Mummy 600','eiger-sleep-sack-mummy-600-11','Insulasi: Hollow Fiber Dacron 600g Â· Comfort: 5Â°C Â· Extreme: -2Â°C Â· Ritsleting Anti-Snag Dua Arah.','EIGER','both','active','{\"specs\": \"Insulasi: Hollow Fiber Dacron 600g Â· Comfort: 5Â°C Â· Extreme: -2Â°C Â· Ritsleting Anti-Snag Dua Arah.\", \"serial\": \"GR-EQ//SLB-11\", \"gallery\": [\"/images/products/sleeping-bag/3-sleeping-bag-3.jpg\", \"/images/products/sleeping-bag/4-sleeping-bag-4.jpg\"], \"hasSize\": true, \"condition\": \"Baik Â· Ritsleting 2-Arah & Bersih Wangi\", \"elevGrade\": \"THERMAL HOOD Â· SLEEP SYSTEM\", \"guideTime\": \"Â± 2 Menit Pengemasan Kompresi\", \"sizeLabel\": \"Ukuran Kantong Tidur\", \"guideSteps\": [{\"desc\": \"Keluarkan dari kantong dan kebaskan 3â€“4 kali agar serat hollow fiber kembali mengembang rata.\", \"step\": \"01 Â· Kebaskan Sebelum Dipakai\"}, {\"desc\": \"Rapatkan velcro di bagian kerah agar udara hangat tubuh tidak keluar saat tidur miring.\", \"step\": \"02 Â· Tutup Draft Collar Leher\"}, {\"desc\": \"Buka ritsleting penuh selama 10 menit di pagi hari untuk menghilangkan kelembapan sisa napas.\", \"step\": \"03 Â· Angin-anginkan Pagi Hari\"}, {\"desc\": \"Setelah masuk ke kantong, tarik 4 tali kompresi secara menyilang hingga ukurannya ringkas.\", \"step\": \"04 Â· Tarik 4 Strap Kompresi\"}], \"guideTitle\": \"Panduan Penggunaan & Pengemasan Eiger Sleep Sack 600\", \"categoryKey\": \"Sleeping Bag\", \"defaultSize\": \"Regular (205Ã—75cm)\", \"rentedStock\": 2, \"guideWarning\": \"Hindari tidur menggunakan pakaian basah terkena hujan di dalam sleeping bag karena menurunkan daya insulasi.\"}',1,12500.00,25000.00,365000.00,0,'/images/products/sleeping-bag/3-sleeping-bag-3.jpg','2026-12-03 12:36:42','2026-12-03 12:36:42'),(12,3,'Sea to Summit Ultralight Mat & Pillow','sea-to-summit-ultralight-mat-pillow-12','Air Sprung Cells 40D Ripstop Nylon Â· Termasuk Pompa Airstream Sack & Bantal Aeros Ultralight Â· Berat 480g.','SEA TO SUMMIT','both','active','{\"specs\": \"Air Sprung Cells 40D Ripstop Nylon Â· Termasuk Pompa Airstream Sack & Bantal Aeros Ultralight Â· Berat 480g.\", \"serial\": \"GR-EQ//SLB-12\", \"gallery\": [\"/images/products/sleeping-bag/5-sleeping-bag-5.jpg\", \"/images/products/sleeping-bag/2-sleeping-bag-2.jpg\"], \"hasSize\": true, \"condition\": \"Baik Â· Katup Multi-Function Anti Bocor\", \"elevGrade\": \"R-VALUE 4.2 Â· ULTRALIGHT PAD\", \"guideTime\": \"Â± 2 Menit Pompa Kantong Udara\", \"sizeLabel\": \"Paket Matras & Bantal\", \"guideSteps\": [{\"desc\": \"Periksa tidak ada kerikil tajam atau duri di bawah lantai tenda sebelum menggelar matras udara.\", \"step\": \"01 Â· Pastikan Lantai Tenda Bersih\"}, {\"desc\": \"Buka penutup katup bagian atas (mode inflate) dan hubungkan ujung kantong pompa Airstream.\", \"step\": \"02 Â· Gunakan Katup Satu Arah\"}, {\"desc\": \"Tangkap udara ke dalam kantong pompa, gulung ujungnya, dan dorong udara masuk ke sel matras.\", \"step\": \"03 Â· Pompa 3â€“4 Kali Tiupan Kantong\"}, {\"desc\": \"Saat berkemas, tarik katup bagian dasar untuk membuang seluruh udara dalam 3 detik lalu gulung.\", \"step\": \"04 Â· Kempeskan Instan (Deflate)\"}], \"guideTitle\": \"Panduan Mengembangkan Matras Udara Sea to Summit\", \"categoryKey\": \"Sleeping Bag\", \"defaultSize\": \"Regular Pad + Pillow\", \"rentedStock\": 1, \"guideWarning\": \"Gunakan kantong pompa bawaan (jangan ditiup langsung dengan mulut) agar uap air napas tidak mengembun di dalam matras.\"}',1,11000.00,22000.00,490000.00,0,'/images/products/sleeping-bag/5-sleeping-bag-5.jpg','2026-12-03 12:36:42','2026-12-03 12:36:42'),(13,4,'The North Face Summit Down Parka','the-north-face-summit-down-parka-13','Insulasi: 700-Fill ProDown Water-Repellent Â· Shell: Pertex Quantum Ripstop Windproof Â· Kantong Internal Goggle.','THE NORTH FACE','both','active','{\"specs\": \"Insulasi: 700-Fill ProDown Water-Repellent Â· Shell: Pertex Quantum Ripstop Windproof Â· Kantong Internal Goggle.\", \"serial\": \"GR-EQ//JKT-13\", \"gallery\": [\"/images/products/jacket/2-jacket-2.jpg\", \"/images/products/jacket/3-jacket-3.jpg\", \"/images/products/jacket/4-jacket-4.jpg\"], \"hasSize\": true, \"condition\": \"Baik Â· Loft Bulu Angsa Mengembang Penuh\", \"elevGrade\": \"700-FILL DOWN Â· SUMMIT THERMAL\", \"guideTime\": \"Insulasi Suhu Dingin Ekstrem (-5Â°C)\", \"sizeLabel\": \"Ukuran Jaket Down\", \"guideSteps\": [{\"desc\": \"Gunakan jaket down saat berhenti istirahat di camp atau saat summit attack dini hari yang membeku.\", \"step\": \"01 Â· Kenakan Saat Camp / Summit\"}, {\"desc\": \"Lepas jaket down ketika trekking siang hari yang terik agar bulu angsa tidak lembap oleh keringat.\", \"step\": \"02 Â· Hindari Keringat Berlebih\"}, {\"desc\": \"Jika turun hujan deras, lapisi bagian luar dengan jaket hardshell waterproof.\", \"step\": \"03 Â· Lapisi Hardshell Saat Hujan\"}, {\"desc\": \"Kemas ke dalam stuff-sack kedap air saat dimasukkan ke dalam carrier.\", \"step\": \"04 Â· Simpan di Kantong Drysack\"}], \"guideTitle\": \"Panduan Pemakaian Jaket Bulu Angsa TNF Summit Parka\", \"categoryKey\": \"Jaket\", \"defaultSize\": \"L\", \"rentedStock\": 2, \"guideWarning\": \"Jangan menindih jaket down dengan beban berat dalam keadaan basah agar loft bulu angsa tetap awet.\"}',1,27500.00,55000.00,1580000.00,0,'/images/products/jacket/2-jacket-2.jpg','2026-12-03 12:36:42','2026-12-03 12:36:42'),(14,4,'Patagonia Torrentshell 3L Jacket','patagonia-torrentshell-3l-jacket-14','H2No Performance Standard 3-Layer Waterproof/Breathable Â· 100% Recycled Nylon Ripstop Â· Dual Pit-Zips.','PATAGONIA','both','active','{\"specs\": \"H2No Performance Standard 3-Layer Waterproof/Breathable Â· 100% Recycled Nylon Ripstop Â· Dual Pit-Zips.\", \"serial\": \"GR-EQ//JKT-14\", \"gallery\": [\"/images/products/jacket/5-jacket-5.jpg\", \"/images/products/jacket/6-jacket-6.jpg\", \"/images/products/jacket/7-jacket-7.jpg\"], \"hasSize\": true, \"condition\": \"Baik Â· Lapisan DWR Anti-Air Aktif\", \"elevGrade\": \"H2NO SHELL Â· ALPINE ANORAK\", \"guideTime\": \"Perlindungan Hujan & Angin Puncak\", \"sizeLabel\": \"Ukuran Jaket (Unisex)\", \"guideSteps\": [{\"desc\": \"Atur kawat visor di tudung kepala dan tarik cord belakang agar pandangan tetap luas saat hujan.\", \"step\": \"01 Â· Sesuaikan Visor Tudung\"}, {\"desc\": \"Buka ritsleting ventilasi di bawah lengan untuk membuang uap panas tubuh tanpa kemasukan air.\", \"step\": \"02 Â· Buka Pit-Zip Saat Menanjak\"}, {\"desc\": \"Tarik tali karet di pinggang bawah jaket agar angin lembah tidak masuk dari bawah.\", \"step\": \"03 Â· Kunci Hem Drawcord\"}, {\"desc\": \"Saat cuaca cerah, lipat jaket masuk ke dalam saku kiri yang dilengkapi loop carabiner.\", \"step\": \"04 Â· Lipat ke Kantong Sendiri\"}], \"guideTitle\": \"Panduan Pengaturan Ventilasi Patagonia Torrentshell 3L\", \"categoryKey\": \"Jaket\", \"defaultSize\": \"M\", \"rentedStock\": 2, \"guideWarning\": \"Jauhkan kain jaket dari percikan bara api unggun atau kompor lapangan.\"}',1,22500.00,45000.00,1220000.00,0,'/images/products/jacket/5-jacket-5.jpg','2026-12-03 12:36:42','2026-12-03 12:36:42'),(15,5,'Merrell Moab 3 Mid GTX','merrell-moab-3-mid-gtx-15','Pig Suede Leather & Breathable Mesh Â· GORE-TEX Waterproof Membrane Â· Vibram TC5+ Outsole 5mm Lug.','MERRELL','both','active','{\"specs\": \"Pig Suede Leather & Breathable Mesh Â· GORE-TEX Waterproof Membrane Â· Vibram TC5+ Outsole 5mm Lug.\", \"serial\": \"GR-EQ//BOT-15\", \"gallery\": [\"/images/products/hiking-shoes/2-hiking-shoes-2.jpg\", \"/images/products/hiking-shoes/3-hiking-shoes-3.jpg\", \"/images/products/hiking-shoes/4-hiking-shoes-4.jpg\"], \"hasSize\": true, \"condition\": \"Baik Â· Sol Vibram & Insole Nyaman\", \"elevGrade\": \"VIBRAM TC5+ Â· MID WATERPROOF\", \"guideTime\": \"All-Day Trekking Support\", \"sizeLabel\": \"Ukuran Sepatu (EUR)\", \"guideSteps\": [{\"desc\": \"Gunakan ukuran setengah atau satu nomor di atas sepatu harian untuk ruang gerak jari saat turun.\", \"step\": \"01 Â· Pilih Ukuran +0.5/1 Nomor\"}, {\"desc\": \"Pastikan lipatan lidah sepatu (bellows tongue) rapi agar kerikil dan pasir vulkanik tidak masuk.\", \"step\": \"02 Â· Masukkan Lidah Bellows\"}, {\"desc\": \"Silangkan tali sepatu pada dua hook besi teratas untuk menopang engkel di jalur berbatu.\", \"step\": \"03 Â· Kaitkan Hook Ankle\"}, {\"desc\": \"Keluarkan insole Kinetic Fit saat malam di tenda agar bagian dalam sepatu tetap segar.\", \"step\": \"04 Â· Lepas Insole Saat Menganginkan\"}], \"guideTitle\": \"Panduan Kenyamanan Trekking Merrell Moab 3 Mid GTX\", \"categoryKey\": \"Sepatu\", \"defaultSize\": \"42\", \"rentedStock\": 2, \"guideWarning\": \"Cuci lumpur hanya menggunakan air bersih dan sikat halus sebelum dikembalikan ke basecamp.\"}',1,25000.00,50000.00,1050000.00,0,'/images/products/hiking-shoes/2-hiking-shoes-2.jpg','2026-12-03 12:36:42','2026-12-03 12:36:42'),(16,5,'Salomon Speedcross 6 Trail Run','salomon-speedcross-6-trail-run-16','Mud Contagrip Deep Chevron Lugs Â· EnergyCell+ Midsole Â· SensiFit Construction Â· Quicklace One-Pull.','SALOMON','both','active','{\"specs\": \"Mud Contagrip Deep Chevron Lugs Â· EnergyCell+ Midsole Â· SensiFit Construction Â· Quicklace One-Pull.\", \"serial\": \"GR-EQ//TRS-16\", \"gallery\": [\"/images/products/trail-run-shoes/1-trail-run-shoes-1.jpg\", \"/images/products/trail-run-shoes/2-trail-run-shoes-2.jpg\", \"/images/products/trail-run-shoes/3-trail-run-shoes-3.jpg\"], \"hasSize\": true, \"condition\": \"Baik Â· Sistem Quicklace & Lug Tajam\", \"elevGrade\": \"QUICKLACE Â· MUD CONTAGRIP\", \"guideTime\": \"Fast-Hike & Trail Running\", \"sizeLabel\": \"Ukuran Trail Run (EUR)\", \"guideSteps\": [{\"desc\": \"Pegang pengunci tengah dan tarik tali kevlar Quicklace hingga sepatu memeluk punggung kaki secara merata.\", \"step\": \"01 Â· Tarik Tuas Quicklace\"}, {\"desc\": \"Selipkan pengunci dan sisa loop tali ke dalam kantong kecil di lidah sepatu agar tidak tersangkut akar.\", \"step\": \"02 Â· Simpan Sisa Tali di Lace Pocket\"}, {\"desc\": \"Manfaatkan tapak chevron agresif saat menapak tanah basah, rumput savana, dan jalur kerikil.\", \"step\": \"03 Â· Pijakan Lug Chevron\"}, {\"desc\": \"Tekan kedua sisi klip pengunci saat akan melepas sepatu tanpa perlu membuka ikatan manual.\", \"step\": \"04 Â· Longgarkan dengan Tekan Tombol\"}], \"guideTitle\": \"Panduan Penguncian Quicklace Salomon Speedcross 6\", \"categoryKey\": \"Sepatu\", \"defaultSize\": \"41\", \"rentedStock\": 1, \"guideWarning\": \"Jangan menggunting atau menyimpulkan tali Quicklace kevlar; gunakan kantong lidah sepatu.\"}',1,22500.00,45000.00,990000.00,0,'/images/products/trail-run-shoes/1-trail-run-shoes-1.jpg','2026-12-03 12:36:42','2026-12-03 12:36:42'),(17,5,'Hoka Speedgoat 5 Trail Shoes','hoka-speedgoat-5-trail-shoes-17','Vibram Megagrip with Traction Lug 5mm Â· Double-Layer Jacquard Engineered Mesh Â· Late-Stage Meta-Rocker.','HOKA','both','active','{\"specs\": \"Vibram Megagrip with Traction Lug 5mm Â· Double-Layer Jacquard Engineered Mesh Â· Late-Stage Meta-Rocker.\", \"serial\": \"GR-EQ//TRS-17\", \"gallery\": [\"/images/products/trail-run-shoes/4-trail-run-shoes-4.jpg\", \"/images/products/trail-run-shoes/5-trail-run-shoes-5.jpg\", \"/images/products/trail-run-shoes/6-trail-run-shoes-6.jpg\"], \"hasSize\": true, \"condition\": \"Baik Â· Bantalan CMEVA Empuk & Megagrip Utuh\", \"elevGrade\": \"VIBRAM MEGAGRIP Â· MAX CUSHION\", \"guideTime\": \"Redaman Lutut Maksimal\", \"sizeLabel\": \"Ukuran Sepatu (EUR)\", \"guideSteps\": [{\"desc\": \"Ketukkan tumit ke tanah sebelum mengikat tali agar tumit terkunci di heel-cup.\", \"step\": \"01 Â· Posisikan Tumit ke Belakang\"}, {\"desc\": \"Masukkan tali ke lubang ekstra di kerah sepatu untuk mencegah selip saat turunan curam.\", \"step\": \"02 Â· Gunakan Lubang Lace Terakhir\"}, {\"desc\": \"Biarkan geometri sol melengkung membantu transisi langkah dari tumit ke ujung kaki secara efisien.\", \"step\": \"03 Â· Nikmati Roll Meta-Rocker\"}, {\"desc\": \"Ketukkan kedua sol sepatu setelah melewati tanah liat agar daya cengkeram Vibram Megagrip tetap optimal.\", \"step\": \"04 Â· Bersihkan Sela Traction Lug\"}], \"guideTitle\": \"Panduan Penggunaan Hoka Speedgoat 5 untuk Long-Trail\", \"categoryKey\": \"Sepatu\", \"defaultSize\": \"42\", \"rentedStock\": 1, \"guideWarning\": \"Hindari merendam sepatu dengan deterjen keras agar daya rekat midsole CMEVA tetap prima.\"}',1,24000.00,48000.00,1080000.00,0,'/images/products/trail-run-shoes/4-trail-run-shoes-4.jpg','2026-12-03 12:36:42','2026-12-03 12:36:42'),(18,6,'Jetboil Flash Cooking System','jetboil-flash-cooking-system-18','Mendidihkan 0.5L Air dalam 100 Detik Â· FluxRing Heat Exchanger Â· Lapisan Neoprene dengan Indikator Suhu.','JETBOIL','both','active','{\"specs\": \"Mendidihkan 0.5L Air dalam 100 Detik Â· FluxRing Heat Exchanger Â· Lapisan Neoprene dengan Indikator Suhu.\", \"serial\": \"GR-EQ//STV-18\", \"gallery\": [\"/images/products/stove-portable/2-stove-portable-2.jpg\", \"/images/products/stove-portable/3-stove-portable-3.jpg\", \"/images/products/stove-portable/4-stove-portable-4.jpg\"], \"hasSize\": true, \"condition\": \"Baik Â· Indikator Panas Thermochromatic Aktif\", \"elevGrade\": \"FLUXRING Â· 100-SEC BOIL\", \"guideTime\": \"Â± 100 Detik Air Mendidih\", \"sizeLabel\": \"Kapasitas Cup FluxRing\", \"guideSteps\": [{\"desc\": \"Buka tutup atas cup Jetboil dan keluarkan unit burner, kaki stabilizer, serta penyangga panci.\", \"step\": \"01 Â· Keluarkan Burner dari Cup\"}, {\"desc\": \"Kaitkan kaki segitiga stabilizer di bawah tabung gas canister lalu putar burner ke katup tabung.\", \"step\": \"02 Â· Pasang Stabilizer & Gas\"}, {\"desc\": \"Isi air maksimal batas garis dalam cup, nyalakan pemantik piezo, lalu putar cup 90Â° ke atas burner.\", \"step\": \"03 Â· Kunci Cup & Nyalakan Api\"}, {\"desc\": \"Logo api di sarung neoprene akan berubah warna menjadi oranye terang saat air di dalam sudah mendidih.\", \"step\": \"04 Â· Pantau Indikator Oranye\"}], \"guideTitle\": \"Panduan Memasak Cepat Jetboil Flash Cooking System\", \"categoryKey\": \"Masak & Lampu\", \"defaultSize\": \"1.0L FluxRing Set\", \"rentedStock\": 1, \"guideWarning\": \"Jangan pernah menyalakan burner Jetboil dengan cup dalam keadaan kosong tanpa air.\"}',1,17500.00,35000.00,780000.00,0,'/images/products/stove-portable/2-stove-portable-2.jpg','2026-12-03 12:36:42','2026-12-03 12:36:42'),(19,6,'Black Diamond Spot 400 Headlamp','black-diamond-spot-400-headlamp-19','Output Maks: 400â€“450 Lumens Â· Jarak Sorot: 100m Â· Mode Red Night-Vision Â· PowerTap Touch Â· IP67 Waterproof.','BLACK DIAMOND','both','active','{\"specs\": \"Output Maks: 400â€“450 Lumens Â· Jarak Sorot: 100m Â· Mode Red Night-Vision Â· PowerTap Touch Â· IP67 Waterproof.\", \"serial\": \"GR-EQ//HDL-19\", \"gallery\": [\"/images/products/headlamp/1-headlamp-1.jpg\", \"/images/products/headlamp/2-headlamp-2.jpg\", \"/images/products/headlamp/3-headlamp-3.jpg\"], \"hasSize\": true, \"condition\": \"Baik Â· Baterai Penuh 100% & Strap Elastis Bersih\", \"elevGrade\": \"450 LUMENS Â· IP67 WATERPROOF\", \"guideTime\": \"Summit Attack Night-Vision\", \"sizeLabel\": \"Paket Baterai\", \"guideSteps\": [{\"desc\": \"Tekan kedua tombol atas bersamaan selama 3 detik saat disimpan di carrier agar tidak menyala sendiri.\", \"step\": \"01 Â· Aktifkan Digital Lock\"}, {\"desc\": \"Tahan tombol utama untuk menurunkan atau menaikkan intensitas lumen sesuai jarak pandang kabut.\", \"step\": \"02 Â· Atur Dimming Redup/Terang\"}, {\"desc\": \"Ketuk bodi samping kanan headlamp satu kali untuk beralih instan ke sorotan maksimal 400 lumen.\", \"step\": \"03 Â· Sentuh Sisi Kanan (PowerTap)\"}, {\"desc\": \"Aktifkan lampu merah saat berada di dalam tenda atau camp agar tidak menyilaukan mata rekan tim.\", \"step\": \"04 Â· Gunakan Mode Lampu Merah\"}], \"guideTitle\": \"Panduan Mode Cahaya & Lock Black Diamond Spot 400\", \"categoryKey\": \"Masak & Lampu\", \"defaultSize\": \"Unit + Rechargeable BD1500\", \"rentedStock\": 3, \"guideWarning\": \"Gunakan cahaya kuning/redup atau posisi lampu menunduk saat menembus kabut tebal agar cahaya tidak memantul balik.\"}',1,9000.00,18000.00,380000.00,0,'/images/products/headlamp/1-headlamp-1.jpg','2026-12-03 12:36:42','2026-12-03 12:36:42'),(20,6,'Fenix PD36R Pro Tactical Flashlight','fenix-pd36r-pro-tactical-flashlight-20','Output: 1600 Lumens Â· Jarak Sorot: 283 Meter Â· Baterai 21700 Li-ion 5000mAh (Tahan s.d. 42 Jam Eco) Â· IP68.','FENIX','both','active','{\"specs\": \"Output: 1600 Lumens Â· Jarak Sorot: 283 Meter Â· Baterai 21700 Li-ion 5000mAh (Tahan s.d. 42 Jam Eco) Â· IP68.\", \"serial\": \"GR-EQ//FLS-20\", \"gallery\": [\"/images/products/flashlight/1-flashlight-1.jpg\", \"/images/products/flashlight/2-flashlight-2.jpg\", \"/images/products/flashlight/3-flashlight-3.jpg\"], \"hasSize\": true, \"condition\": \"Baik Â· Bodi A6061-T6 Aluminum & Baterai Penuh\", \"elevGrade\": \"1600 LUMENS Â· USB-C TACTICAL\", \"guideTime\": \"Penerangan Jalur & Lampion Tenda\", \"sizeLabel\": \"Paket Senter & Diffuser\", \"guideSteps\": [{\"desc\": \"Tekan penuh sakelar belakang (tail switch) untuk menyalakan senter pada mode memori terakhir.\", \"step\": \"01 Â· Tombol Ekor Taktis\"}, {\"desc\": \"Klik sakelar kecil pendamping untuk berpindah dari mode Eco (30 lm), Low, Med, High, hingga Turbo.\", \"step\": \"02 Â· Pilih 5 Level Kecerahan\"}, {\"desc\": \"Tancapkan tudung diffuser putih di kepala senter untuk mengubah sorotan menjadi lampion gantung tenda.\", \"step\": \"03 Â· Pasang Cone Diffuser Putih\"}, {\"desc\": \"Perhatikan lampu indikator di leher senter (Hijau = 85â€“100%, Merah berkedip = perlu isi ulang USB-C).\", \"step\": \"04 Â· Cek Indikator Baterai LED\"}], \"guideTitle\": \"Panduan Penggunaan Senter Fenix PD36R & Diffuser Camp\", \"categoryKey\": \"Masak & Lampu\", \"defaultSize\": \"Senter + Baterai 5000mAh\", \"rentedStock\": 1, \"guideWarning\": \"Jangan menyorotkan mode Turbo 1600 Lumens langsung ke arah mata pendaki lain dari jarak dekat.\"}',1,10000.00,20000.00,460000.00,0,'/images/products/flashlight/1-flashlight-1.jpg','2026-12-03 12:36:42','2026-12-03 12:36:42'),(21,7,'Black Diamond Trail Pro Trekking Pole','black-diamond-trail-pro-trekking-pole-21','7075 Aluminum & Carbon Lower Shaft Â· FlickLock Pro Metal Lever Â· Cork Ergonomic Grip Â· Panjang 65â€“140 cm.','BLACK DIAMOND','both','active','{\"specs\": \"7075 Aluminum & Carbon Lower Shaft Â· FlickLock Pro Metal Lever Â· Cork Ergonomic Grip Â· Panjang 65â€“140 cm.\", \"serial\": \"GR-EQ//TRK-21\", \"gallery\": [\"/images/products/tracking-pole/1-tracking-pole-1.jpg\", \"/images/products/tracking-pole/2-tracking-pole-2.jpg\", \"/images/products/tracking-pole/3-tracking-pole-3.jpg\"], \"hasSize\": true, \"condition\": \"Baik Â· Pengunci FlickLock Pro & Mud Basket Utuh\", \"elevGrade\": \"CARBON Z-POLE Â· FLICKLOCK PRO\", \"guideTime\": \"Mengurangi Beban Lutut 25%\", \"sizeLabel\": \"Pilihan Paket Pole\", \"guideSteps\": [{\"desc\": \"Masukkan telapak tangan dari arah bawah tali wrist-strap lalu genggam grip gabus agar beban ditopang pergelangan.\", \"step\": \"01 Â· Masukkan Tangan dari Bawah Strap\"}, {\"desc\": \"Buka tuas FlickLock Pro, tarik batang bawah hingga siku membentuk sudut 90 derajat, lalu kunci tuas.\", \"step\": \"02 Â· Sudut Siku 90Â° di Jalur Datar\"}, {\"desc\": \"Kurangi panjang pole sekitar 5â€“10 cm pada tanjakan curam untuk daya dorong maksimal.\", \"step\": \"03 Â· Pendekkan 5â€“10 cm Saat Menanjak\"}, {\"desc\": \"Tambah panjang pole 5â€“10 cm ketika turun gunung agar pole menumpu tanah lebih dulu dan menahan beban lutut.\", \"step\": \"04 Â· Panjangkan 5â€“10 cm Saat Turun\"}], \"guideTitle\": \"Panduan Mengatur Panjang Trekking Pole Black Diamond\", \"categoryKey\": \"Trekking & Aksesori\", \"defaultSize\": \"Sepasang (2 Batang / Pair)\", \"rentedStock\": 3, \"guideWarning\": \"Jangan memanjangkan batang melewati garis batas \\\"STOP\\\" agar batang tidak melengkung atau patah.\"}',1,10000.00,20000.00,410000.00,0,'/images/products/tracking-pole/1-tracking-pole-1.jpg','2026-12-03 12:36:42','2026-12-03 12:36:42'),(22,7,'The North Face Montana Gore-Tex Gloves','the-north-face-montana-gore-tex-gloves-22','DryVent & Windstopper Insert Â· Heatseeker Eco Thermal Insulation Â· Etip Touchscreen Compatible Thumb & Index.','THE NORTH FACE','both','active','{\"specs\": \"DryVent & Windstopper Insert Â· Heatseeker Eco Thermal Insulation Â· Etip Touchscreen Compatible Thumb & Index.\", \"serial\": \"GR-EQ//GLV-22\", \"gallery\": [\"/images/products/gloves/1-gloves-1.jpg\", \"/images/products/gloves/2-gloves-2.jpg\", \"/images/products/gloves/3-gloves-3.jpg\"], \"hasSize\": true, \"condition\": \"Baik Â· Bagian Dalam Fleece Hangat & Steril\", \"elevGrade\": \"WINDSTOPPER Â· E-TIP TOUCH\", \"guideTime\": \"Perlindungan Frostnip & Angin Puncak\", \"sizeLabel\": \"Ukuran Sarung Tangan\", \"guideSteps\": [{\"desc\": \"Kenakan sarung tangan sebelum memulai perjalanan summit dini hari agar panas alami jari tetap terjaga.\", \"step\": \"01 Â· Pakai Sebelum Tangan Membeku\"}, {\"desc\": \"Tarik tali pengunci di ujung pergelangan sarung tangan di atas manset jaket untuk menutup celah angin.\", \"step\": \"02 Â· Kencangkan Gauntlet Pergelangan\"}, {\"desc\": \"Ujung ibu jari dan telunjuk dilengkapi konduktor E-Tip sehingga tetap bisa mengoperasikan kamera/HP.\", \"step\": \"03 Â· Gunakan Jari E-Tip untuk Layar\"}, {\"desc\": \"Kaitkan buckle kecil penggabung kiri-kanan saat sarung tangan dilepas agar tidak tercecer satu sisi.\", \"step\": \"04 Â· Kaitkan Klip Pasangan\"}], \"guideTitle\": \"Panduan Pemakaian Sarung Tangan Puncak TNF Montana\", \"categoryKey\": \"Trekking & Aksesori\", \"defaultSize\": \"L\", \"rentedStock\": 2, \"guideWarning\": \"Jangan memegang panci panas atau bara kompor langsung menggunakan telapak sarung tangan sintetis.\"}',1,7500.00,15000.00,285000.00,0,'/images/products/gloves/1-gloves-1.jpg','2026-12-03 12:36:42','2026-12-03 12:36:42'),(23,7,'Eiger Rimba Tropic Field Hat','eiger-rimba-tropic-field-hat-23','Ripstop Quick-Dry Nylon Â· UPF 50+ Sun Protection Â· Mesh Side Vents Â· Adjustable Chin Strap Anti-Terbang.','EIGER','both','active','{\"specs\": \"Ripstop Quick-Dry Nylon Â· UPF 50+ Sun Protection Â· Mesh Side Vents Â· Adjustable Chin Strap Anti-Terbang.\", \"serial\": \"GR-EQ//HAT-23\", \"gallery\": [\"/images/products/hat/1-hat-1.jpg\", \"/images/products/hat/2-hat-2.jpg\", \"/images/products/hat/3-hat-3.jpg\"], \"hasSize\": true, \"condition\": \"Baik Â· Sudah Dicuci Steril & Chin-Strap Lengkap\", \"elevGrade\": \"UPF 50+ Â· TROPICAL VENT\", \"guideTime\": \"Perlindungan UV & Angin Punggungan\", \"sizeLabel\": \"Ukuran Lingkar Kepala\", \"guideSteps\": [{\"desc\": \"Sesuaikan karet pengencang di bagian belakang kepala agar topi duduk nyaman di atas alis.\", \"step\": \"01 Â· Atur Stopper Belakang\"}, {\"desc\": \"Naikkan stopper tali dagu saat melintasi punggungan terbuka agar topi tidak terbang tertiup angin.\", \"step\": \"02 Â· Kunci Chin-Strap di Punggungan\"}, {\"desc\": \"Kancingkan kedua sisi daun topi ke atas saat melewati hutan rapat untuk memperluas pandangan samping.\", \"step\": \"03 Â· Lipat Brim Samping (Snap Button)\"}, {\"desc\": \"Bahan ripstop quick-dry akan kering dalam 15 menit saat dianginkan di luar tenda.\", \"step\": \"04 Â· Cuci & Keringkan Cepat\"}], \"guideTitle\": \"Panduan Pemakaian Topi Rimba Eiger di Jalur Savana\", \"categoryKey\": \"Trekking & Aksesori\", \"defaultSize\": \"M/L (56â€“58cm)\", \"rentedStock\": 1, \"guideWarning\": \"Selalu kaitkan tali dagu saat berada di area puncak kawah atau tebing berangin kencang.\"}',1,6000.00,12000.00,175000.00,0,'/images/products/hat/1-hat-1.jpg','2026-12-03 12:36:42','2026-12-03 12:36:42'),(24,7,'Ulanzi Zero Y Carbon Travel Tripod','ulanzi-zero-y-carbon-travel-tripod-24','Full Carbon Fiber Legs Â· Bobot Hanya 1.1 kg Â· Tinggi Maks 156 cm Â· Beban Maks 18 kg Â· Termasuk Holder Smartphone.','ULANZI','both','active','{\"specs\": \"Full Carbon Fiber Legs Â· Bobot Hanya 1.1 kg Â· Tinggi Maks 156 cm Â· Beban Maks 18 kg Â· Termasuk Holder Smartphone.\", \"serial\": \"GR-EQ//TRP-24\", \"gallery\": [\"/images/products/tripod/1-tripod-1.jpg\", \"/images/products/tripod/2-tripod-2.jpg\", \"/images/products/tripod/3-tripod-3.jpg\"], \"hasSize\": true, \"condition\": \"Baik Â· Kaki Carbon Ringan & Kunci Flip Rapat\", \"elevGrade\": \"CARBON TRAVEL Â· 360 BALLHEAD\", \"guideTime\": \"Stabilitas Angin Puncak\", \"sizeLabel\": \"Paket Mount Kamera / HP\", \"guideSteps\": [{\"desc\": \"Panjangkan segmen kaki karbon yang paling tebal terlebih dahulu untuk stabilitas maksimal.\", \"step\": \"01 Â· Buka Kunci Flip dari Atas\"}, {\"desc\": \"Kaitkan tas daypack atau kantong air di pengait bawah tiang tengah agar tripod tahan guncangan angin puncak.\", \"step\": \"02 Â· Gantungkan Beban di Center Hook\"}, {\"desc\": \"Pasang plate kamera atau holder HP pada ballhead 360Â° dan pastikan tuas pengunci terkunci rapat.\", \"step\": \"03 Â· Kunci Quick-Release Arca\"}, {\"desc\": \"Seka debu vulkanik pada kaki karbon sebelum menutup segmen agar mekanisme flip-lock tetap halus.\", \"step\": \"04 Â· Bersihkan Pasir Sebelum Melipat\"}], \"guideTitle\": \"Panduan Dokumentasi Sunrise & Astrophotography Tripod\", \"categoryKey\": \"Trekking & Aksesori\", \"defaultSize\": \"Tripod + Arca Plate + Clamp HP\", \"rentedStock\": 1, \"guideWarning\": \"Jangan meninggalkan kamera di atas tripod tanpa pemberat di bawah center-hook saat angin puncak bertiup kencang.\"}',1,15000.00,30000.00,650000.00,0,'/images/products/tripod/1-tripod-1.jpg','2026-12-03 12:36:42','2026-12-03 12:36:42');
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rental_assets`
--

LOCK TABLES `rental_assets` WRITE;
/*!40000 ALTER TABLE `rental_assets` DISABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rental_order_items`
--

LOCK TABLES `rental_order_items` WRITE;
/*!40000 ALTER TABLE `rental_order_items` DISABLE KEYS */;
INSERT INTO `rental_order_items` VALUES (1,1,1,2,'Eiger Stormhaven','4P',80000.00,2,2,1000000.00,'2026-12-03 12:36:44','2026-12-03 12:36:44'),(2,2,1,2,'Eiger Stormhaven','4P',80000.00,1,1,80000.00,'2026-12-03 12:36:44','2026-12-03 12:36:44'),(3,3,2,5,'Osprey Atmos AG','65L (M/L)',60000.00,1,2,180000.00,'2026-12-03 12:36:44','2026-12-03 12:36:44'),(4,4,4,15,'Salomon Quest 4 GTX','42',55000.00,1,2,110000.00,'2026-12-03 12:36:44','2026-12-03 12:36:44'),(5,5,6,20,'Kovea Spider Pro','All-Size (Set Cookset)',25000.00,1,2,50000.00,'2026-12-03 12:36:44','2026-12-03 12:36:44');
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
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rental_orders`
--

LOCK TABLES `rental_orders` WRITE;
/*!40000 ALTER TABLE `rental_orders` DISABLE KEYS */;
INSERT INTO `rental_orders` VALUES (1,'GR-2026-0041',1,'2026-11-26','2026-11-28','2026-11-28',2,1000000.00,500000.00,1000000.00,'pending_payment','{\"itemsSummary\":\"2x Eiger Stormhaven (Size 4P), 4x Arc\'teryx Beta AR (Size L), 2x Salomon Quest 4 (Size 42)\",\"payStatus\":\"Jaminan 50% Masuk\",\"paidAmount\":500000,\"dailyRate\":80000,\"lateDays\":0,\"condFee\":0,\"stockRestored\":false,\"protoStatus\":\"Diajukan\"}',NULL,NULL,'2026-12-03 12:36:44','2026-12-03 12:36:44'),(2,'GR-2026-0040',3,'2026-11-27','2026-11-28','2026-11-28',1,80000.00,40000.00,80000.00,'confirmed','{\"itemsSummary\":\"1x Eiger Stormhaven (Size 4P)\",\"payStatus\":\"Lunas Jaminan 50%\",\"paidAmount\":40000,\"dailyRate\":80000,\"lateDays\":0,\"condFee\":0,\"stockRestored\":false,\"protoStatus\":\"Dikonfirmasi\"}',NULL,NULL,'2026-12-03 12:36:44','2026-12-03 12:36:44'),(3,'GR-2026-0039',2,'2026-11-24','2026-11-26','2026-11-26',2,180000.00,90000.00,180000.00,'picked_up','{\"itemsSummary\":\"1x Osprey Atmos AG (Size 65L), 1x Naturehike Polar (Size Regular)\",\"payStatus\":\"Lunas Jaminan 50%\",\"paidAmount\":90000,\"dailyRate\":60000,\"lateDays\":0,\"condFee\":0,\"stockRestored\":false,\"protoStatus\":\"Disewa\"}',NULL,NULL,'2026-12-03 12:36:44','2026-12-03 12:36:44'),(4,'GR-2026-0037',4,'2026-11-25','2026-11-27','2026-11-27',2,110000.00,55000.00,110000.00,'picked_up','{\"itemsSummary\":\"1x Salomon Quest 4 GTX (Size 42)\",\"payStatus\":\"Lunas Jaminan 50%\",\"paidAmount\":55000,\"dailyRate\":55000,\"lateDays\":1,\"condFee\":0,\"stockRestored\":false,\"protoStatus\":\"Disewa\"}',NULL,NULL,'2026-12-03 12:36:44','2026-12-03 12:36:44'),(5,'GR-2026-0035',1,'2026-11-18','2026-11-20','2026-11-20',2,50000.00,25000.00,50000.00,'completed','{\"itemsSummary\":\"1x Kovea Spider Pro (All-Size)\",\"payStatus\":\"Lunas 100%\",\"paidAmount\":50000,\"dailyRate\":25000,\"lateDays\":0,\"condFee\":0,\"stockRestored\":true,\"protoStatus\":\"Selesai\"}',NULL,NULL,'2026-12-03 12:36:44','2026-12-03 12:36:44');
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
INSERT INTO `role_user` VALUES (4,1),(4,2),(4,3),(4,4),(2,5),(3,6),(1,7);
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
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_order_items`
--

LOCK TABLES `sales_order_items` WRITE;
/*!40000 ALTER TABLE `sales_order_items` DISABLE KEYS */;
INSERT INTO `sales_order_items` VALUES (1,1,1,1,'1x Eiger Stormhaven (Size 4P)','2P','GR-1-1-2P',1250000,1,1250000,'2026-12-03 12:36:44','2026-12-03 12:36:44'),(2,2,4,12,'1x Salomon Quest 4 GTX (Size 42)','39','GR-4-1-39',1120000,1,1120000,'2026-12-03 12:36:44','2026-12-03 12:36:44'),(3,3,3,7,'2x Arc\'teryx Beta AR (Size L)','S','GR-3-1-S',1450000,2,2900000,'2026-12-03 12:36:44','2026-12-03 12:36:44'),(4,4,2,4,'1x Osprey Atmos AG (Size 65L) + 1x Naturehike Polar','50L (S/M)','GR-2-1-50L-SM',790000,2,1580000,'2026-12-03 12:36:44','2026-12-03 12:36:44');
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
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_orders`
--

LOCK TABLES `sales_orders` WRITE;
/*!40000 ALTER TABLE `sales_orders` DISABLE KEYS */;
INSERT INTO `sales_orders` VALUES (1,'SL-2026-0019',6,1250000,0,1250000,'verified','completed','{\"buyerLabel\":\"Salman\",\"dateLabel\":\"25 Nov 2026\",\"itemSummary\":\"1x Eiger Stormhaven (Size 4P)\",\"brand\":\"EIGER\",\"methodLabel\":\"Transfer BCA\",\"statusLabel\":\"Lunas\"}','2026-12-01 12:36:44',NULL,'2026-12-02 12:36:44',NULL,NULL,NULL,NULL,'2026-12-03 12:36:44','2026-12-03 12:36:44'),(2,'SL-2026-0018',3,1120000,0,1120000,'verified','completed','{\"buyerLabel\":\"Bima Sakti\",\"dateLabel\":\"20 Nov 2026\",\"itemSummary\":\"1x Salomon Quest 4 GTX (Size 42)\",\"brand\":\"SALOMON\",\"methodLabel\":\"QRIS Instant\",\"statusLabel\":\"Lunas\"}','2026-11-30 12:36:44',NULL,'2026-12-01 12:36:44',NULL,NULL,NULL,NULL,'2026-12-03 12:36:44','2026-12-03 12:36:44'),(3,'SL-2026-0017',1,2900000,0,2900000,'verified','completed','{\"buyerLabel\":\"Heikmatiar Rabbaniy\",\"dateLabel\":\"15 Nov 2026\",\"itemSummary\":\"2x Arc\'teryx Beta AR (Size L)\",\"brand\":\"ARC\'TERYX\",\"methodLabel\":\"Transfer BCA\",\"statusLabel\":\"Lunas\"}','2026-11-29 12:36:44',NULL,'2026-11-30 12:36:44',NULL,NULL,NULL,NULL,'2026-12-03 12:36:44','2026-12-03 12:36:44'),(4,'SL-2026-0016',4,1580000,0,1580000,'verified','completed','{\"buyerLabel\":\"Raka Pratama\",\"dateLabel\":\"09 Nov 2026\",\"itemSummary\":\"1x Osprey Atmos AG (Size 65L) + 1x Naturehike Polar\",\"brand\":\"OSPREY\",\"methodLabel\":\"QRIS Instant\",\"statusLabel\":\"Lunas\"}','2026-11-28 12:36:44',NULL,'2026-11-29 12:36:44',NULL,NULL,NULL,NULL,'2026-12-03 12:36:44','2026-12-03 12:36:44');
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
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_payments`
--

LOCK TABLES `sales_payments` WRITE;
/*!40000 ALTER TABLE `sales_payments` DISABLE KEYS */;
INSERT INTO `sales_payments` VALUES (1,1,'transfer',1250000,'verified',NULL,'SLPAY-1',NULL,NULL,NULL,'2026-12-03 12:36:44','2026-12-03 12:36:44',NULL,'2026-12-03 12:36:44','2026-12-03 12:36:44'),(2,2,'midtrans',1120000,'verified',NULL,'SLPAY-2',NULL,NULL,NULL,'2026-12-03 12:36:44','2026-12-03 12:36:44',NULL,'2026-12-03 12:36:44','2026-12-03 12:36:44'),(3,3,'transfer',2900000,'verified',NULL,'SLPAY-3',NULL,NULL,NULL,'2026-12-03 12:36:44','2026-12-03 12:36:44',NULL,'2026-12-03 12:36:44','2026-12-03 12:36:44'),(4,4,'midtrans',1580000,'verified',NULL,'SLPAY-4',NULL,NULL,NULL,'2026-12-03 12:36:44','2026-12-03 12:36:44',NULL,'2026-12-03 12:36:44','2026-12-03 12:36:44');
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_stock_reservations`
--

LOCK TABLES `sales_stock_reservations` WRITE;
/*!40000 ALTER TABLE `sales_stock_reservations` DISABLE KEYS */;
/*!40000 ALTER TABLE `sales_stock_reservations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `settings`
--

LOCK TABLES `settings` WRITE;
/*!40000 ALTER TABLE `settings` DISABLE KEYS */;
INSERT INTO `settings` VALUES (1,'site_name','GEARORA','general','string','2026-11-22 12:35:19','2026-11-22 12:35:19'),(2,'site_tagline','Gear Up. Explore More.','general','string','2026-11-22 12:35:19','2026-11-22 12:35:19'),(3,'bank_name',NULL,'payment','string','2026-11-22 12:35:19','2026-11-22 12:35:19'),(4,'bank_account_number',NULL,'payment','string','2026-11-22 12:35:19','2026-11-22 12:35:19'),(5,'bank_account_name',NULL,'payment','string','2026-11-22 12:35:19','2026-11-22 12:35:19'),(6,'cash_location',NULL,'payment','string','2026-11-22 12:35:19','2026-11-22 12:35:19'),(7,'webfiks_category_meta','{\"1\":{\"catKey\":\"Tenda\",\"code\":\"GR-CAT\\/\\/01\",\"elev\":\"2.500â€“3.700 MDPL\",\"tag\":\"STORM SHELTER\"},\"2\":{\"catKey\":\"Carrier\",\"code\":\"GR-CAT\\/\\/02\",\"elev\":\"MULTI-DAY TREK\",\"tag\":\"LOAD HAULER\"},\"3\":{\"catKey\":\"Sleeping Bag\",\"code\":\"GR-CAT\\/\\/03\",\"elev\":\"-5Â°C COMFORT\",\"tag\":\"THERMAL CORE\"},\"4\":{\"catKey\":\"Jaket\",\"code\":\"GR-CAT\\/\\/04\",\"elev\":\"WIND & RAIN SHELL\",\"tag\":\"OUTER ARMOR\"},\"5\":{\"catKey\":\"Sepatu\",\"code\":\"GR-CAT\\/\\/05\",\"elev\":\"ROCK & MUD GRIP\",\"tag\":\"ALL-TERRAIN\"},\"6\":{\"catKey\":\"Masak & Lampu\",\"code\":\"GR-CAT\\/\\/06\",\"elev\":\"BASECAMP UTILS\",\"tag\":\"FIELD SUPPLY\"},\"7\":{\"catKey\":\"Trekking & Aksesori\",\"code\":\"GR-CAT\\/\\/07\",\"elev\":\"SUMMIT SUPPORT\",\"tag\":\"TRAIL ESSENTIALS\"}}','webfiks','string','2026-12-02 20:32:37','2026-12-02 20:32:37'),(8,'webfiks_customer_meta','{\"1\":{\"ktpStatus\":\"KTP & Kartu Pelajar Terverifikasi\"},\"2\":{\"ktpStatus\":\"KTP Terverifikasi\"},\"3\":{\"ktpStatus\":\"KTP Terverifikasi\"},\"4\":{\"ktpStatus\":\"SIM A Terverifikasi\"}}','webfiks','string','2026-12-02 20:32:40','2026-12-02 20:44:10'),(9,'webfiks_rekom_rules','[{\"id\":1,\"title\":\"GUNUNG PRAU (2.590 MDPL) Â· 2H1M Â· 4 ORANG\",\"gear\":\"1x Eiger Stormhaven (Size 4P), 4x Osprey Atmos AG (65L), 4x Naturehike Polar Down\"},{\"id\":2,\"title\":\"GUNUNG SLAMET (3.428 MDPL) Â· 3H2M Â· 4 ORANG\",\"gear\":\"1x Eiger Stormhaven (Size 4P), 4x Arc\'teryx Beta AR (Size L), 4x Salomon Quest 4 GTX, 1x Kovea Spider Pro\"}]','webfiks','string','2026-12-02 20:32:40','2026-12-02 20:32:40'),(10,'webfiks_initialized','1','webfiks','string','2026-12-02 20:32:40','2026-12-02 20:32:40');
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
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock_movements`
--

LOCK TABLES `stock_movements` WRITE;
/*!40000 ALTER TABLE `stock_movements` DISABLE KEYS */;
INSERT INTO `stock_movements` VALUES (1,1,NULL,'adjustment',3,3,NULL,'SERVIS PASAK','1 unit Eiger Stormhaven (Size 2P) ditandai Perlu Servis oleh Salman (Gudang).',NULL,'2026-12-03 12:36:44'),(2,1,NULL,'rental_out',3,3,NULL,'-4 DISEWA','Arc\'teryx Beta AR (Size L) diserahkan ke Heikmatiar (#GR-2026-0041).',NULL,'2026-12-03 12:36:44'),(3,1,NULL,'rental_return',3,3,NULL,'+1 STOK KEMBALI','Eiger Stormhaven (Size 4P) dikembalikan kondisi BAIK oleh Queenza.',NULL,'2026-12-03 12:36:44');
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
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Heikmatiar Rabbaniy','541251139@student.smktelkom-pwt.sch.id','0812-3456-7890','Jl. DI Panjaitan No. 128, Purwokerto Selatan',1,NULL,NULL,'$2y$12$cB2PMCSZ5oQWjaEOOAS.XetvKNvD.nkphXmakCki2RvCzZ9E/gwN.',NULL,'2026-12-03 12:36:42','2026-12-03 12:36:44'),(2,'Queenza','queenza@student.smktelkom-pwt.sch.id','0813-9876-5432','Jl. Jenderal Sudirman No. 45, Sokaraja',1,NULL,NULL,'$2y$12$s1petljSjH5SMOXd./J2/uHkmxmC.Uxm6rPyQ/Z6I9u2ZAQeDD00O',NULL,'2026-12-03 12:36:43','2026-12-03 12:36:43'),(3,'Bima Sakti','bima.sakti@gmail.com','0857-1122-3344','Jl. HR Bunyamin No. 19, Purwokerto Utara',1,NULL,NULL,'$2y$12$rtMEueB/Rga/RnLfQrkpSubxYjAL.NlABCzyMx3zIlioXvSJYLG4G',NULL,'2026-12-03 12:36:43','2026-12-03 12:36:43'),(4,'Raka Pratama','raka.trek@gmail.com','0821-7788-9900','Jl. Kampus Unsoed, Grendeng',1,NULL,NULL,'$2y$12$R.LFQjCcCnakGy.ElbnmYuyqKUwzmVejUTKOOGFuUVi0wahhk27ry',NULL,'2026-12-03 12:36:43','2026-12-03 12:36:43'),(5,'Kiandra Gagah','kiandra@gearora.id','0812-0000-1111','Basecamp GEARORA Purwokerto',1,NULL,NULL,'$2y$12$YpAbf5DlxGDxEEci0Nij2.ylE/00n6IGVF775KZSDxlcAX0XDauBK',NULL,'2026-12-03 12:36:43','2026-12-03 12:36:43'),(6,'Salman','salman.gudang@gearora.id','0812-0000-1111','Basecamp GEARORA Purwokerto',1,NULL,NULL,'$2y$12$pf81GCrX.cQDexPm5VJV5urGl5BiqQjCe4kYQQshetMce3xg7vf1C',NULL,'2026-12-03 12:36:44','2026-12-03 12:36:44'),(7,'Queenza','queenza.owner@gearora.id','0812-0000-1111','Basecamp GEARORA Purwokerto',1,NULL,NULL,'$2y$12$tBWE4.zg/1acmpcAvAlQ3u1xVANCGU6itxwduUQjjdxVNJiq2hs0C',NULL,'2026-12-03 12:36:44','2026-12-03 12:36:44');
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

-- Dump completed on 2026-12-03 19:36:45

