-- MySQL dump 10.13  Distrib 8.4.3, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: gearora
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
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activity_logs`
--

LOCK TABLES `activity_logs` WRITE;
/*!40000 ALTER TABLE `activity_logs` DISABLE KEYS */;
INSERT INTO `activity_logs` VALUES (1,NULL,'owner.provisioned','App\\Models\\User',1,'Akun Owner georora@admin.id disiapkan.','[]',NULL,NULL,'2026-11-17 06:08:39'),(2,1,'auth.admin_login','App\\Models\\User',1,'Staf masuk ke Admin Console.','[]','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','2026-11-17 06:10:25'),(3,1,'product_variant.deactivated','App\\Models\\ProductVariant',1,'Varian DEMO-1-STD dinonaktifkan karena memiliki riwayat.','[]','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','2026-11-17 06:11:34'),(4,1,'product_variant.deactivated','App\\Models\\ProductVariant',5,'Varian DEMO-5-STD dinonaktifkan karena memiliki riwayat.','[]','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','2026-11-17 06:11:48'),(5,1,'product_variant.deactivated','App\\Models\\ProductVariant',2,'Varian DEMO-2-STD dinonaktifkan karena memiliki riwayat.','[]','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','2026-11-17 06:12:10'),(6,1,'product_variant.deactivated','App\\Models\\ProductVariant',2,'Varian DEMO-2-STD dinonaktifkan karena memiliki riwayat.','[]','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','2026-11-17 06:12:23'),(7,1,'product_variant.deactivated','App\\Models\\ProductVariant',2,'Varian DEMO-2-STD dinonaktifkan karena memiliki riwayat.','[]','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','2026-11-17 06:12:38'),(8,1,'product_variant.deactivated','App\\Models\\ProductVariant',2,'Varian DEMO-2-STD dinonaktifkan karena memiliki riwayat.','[]','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','2026-11-17 06:15:26'),(9,1,'product_variant.deactivated','App\\Models\\ProductVariant',2,'Varian DEMO-2-STD dinonaktifkan karena memiliki riwayat.','[]','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','2026-11-17 06:15:46'),(10,NULL,'auth.admin_login','App\\Models\\User',2,'Staf masuk ke Admin Console.','[]','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/157.0.0.0 Safari/537.36','2026-11-17 08:08:45'),(11,1,'auth.logout','App\\Models\\User',1,'Pelanggan keluar.','[]','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','2026-11-17 08:31:52'),(12,1,'auth.admin_login','App\\Models\\User',1,'Staf masuk ke Admin Console.','[]','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','2026-11-17 08:32:41'),(13,1,'product.archived','App\\Models\\Product',1,'Produk Tenda Arunika 4P (Demo) diarsipkan.','[]','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','2026-11-17 08:33:17'),(14,1,'product.archived','App\\Models\\Product',2,'Produk Tenda Rimba 2P (Demo) diarsipkan.','[]','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','2026-11-17 08:33:35'),(15,1,'product.archived','App\\Models\\Product',3,'Produk Carrier Altitude 55L (Demo) diarsipkan.','[]','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','2026-11-17 08:33:37'),(16,1,'product.archived','App\\Models\\Product',4,'Produk Sleeping Bag Bromo -5C (Demo) diarsipkan.','[]','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','2026-11-17 08:33:40'),(17,1,'product.archived','App\\Models\\Product',5,'Produk Kompor Trail Mini (Demo) diarsipkan.','[]','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','2026-11-17 08:33:43'),(18,1,'auth.login','App\\Models\\User',1,'Pelanggan masuk.','{\"email\": \"georora@admin.id\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.146.0 Chrome/150.0.7871.250 Electron/43.8.6 Safari/537.36','2026-11-18 07:59:34'),(19,1,'auth.logout','App\\Models\\User',1,'Pelanggan keluar.','[]','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.146.0 Chrome/150.0.7871.250 Electron/43.8.6 Safari/537.36','2026-11-18 07:59:42'),(20,1,'auth.admin_login','App\\Models\\User',1,'Staf masuk ke Admin Console.','[]','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.146.0 Chrome/150.0.7871.250 Electron/43.8.6 Safari/537.36','2026-11-18 07:59:55'),(21,1,'auth.admin_login','App\\Models\\User',1,'Staf masuk ke Admin Console.','[]','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','2026-11-19 00:18:59'),(22,1,'auth.admin_login','App\\Models\\User',1,'Staf masuk ke Admin Console.','[]','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','2026-11-19 06:48:25'),(23,1,'auth.login','App\\Models\\User',1,'Pelanggan masuk.','{\"email\": \"georora@admin.id\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','2026-11-19 20:16:49'),(24,1,'auth.logout','App\\Models\\User',1,'Pelanggan keluar.','[]','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','2026-11-19 20:17:03'),(25,1,'auth.admin_login','App\\Models\\User',1,'Staf masuk ke Admin Console.','[]','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','2026-11-19 20:17:21'),(26,NULL,'auth.registered','App\\Models\\User',3,'Akun pelanggan baru terdaftar.','{\"email\": \"qa.phase8.browser@gearora-test.invalid\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/157.0.0.0 Safari/537.36','2026-11-19 22:10:33'),(27,NULL,'auth.login','App\\Models\\User',3,'Pelanggan masuk.','{\"email\": \"qa.phase8.browser@gearora-test.invalid\"}','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/157.0.0.0 Safari/537.36','2026-11-19 22:23:49'),(28,1,'auth.admin_login','App\\Models\\User',1,'Staf masuk ke Admin Console.','[]','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','2026-11-20 05:39:20'),(29,1,'auth.admin_login','App\\Models\\User',1,'Staf masuk ke Admin Console.','[]','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','2026-11-23 01:38:14');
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
INSERT INTO `cache` VALUES ('gearora_cache_login:georora@admin|127.0.0.1','i:1;',1794988707),('gearora_cache_login:georora@admin|127.0.0.1:timer','i:1794988707;',1794988707);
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
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Tenda','tenda',NULL,'tent',NULL,1,0,'2026-11-17 05:27:39','2026-11-17 05:27:39'),(2,'Tas & Carrier','tas-carrier',NULL,'bag',NULL,1,1,'2026-11-17 05:27:39','2026-11-17 05:27:39'),(3,'Tidur & Shelter','tidur-shelter',NULL,'package',NULL,1,2,'2026-11-17 05:27:39','2026-11-17 05:27:39'),(4,'Peralatan Masak','peralatan-masak',NULL,'fire',NULL,1,3,'2026-11-17 05:27:39','2026-11-17 05:27:39');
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
INSERT INTO `equipment_guides` VALUES (1,1,'Memilih Tenda Sesuai Kondisi (Demo)','memilih-tenda-sesuai-kondisi-demo','Panduan ringkas membaca spesifikasi tenda sebelum menyewa.','# Memilih Tenda\n\nPerhatikan jumlah orang, cuaca, dan bobot.\n\n## Tips\n\n- Sesuaikan kapasitas dengan peserta\n- Cek lapisan anti air\n','markdown',NULL,'published',NULL,NULL,'2026-11-18 15:10:06',NULL,NULL,'2026-11-18 15:10:06','2026-11-18 15:10:06'),(2,2,'Merawat Sleeping Bag (Demo)','merawat-sleeping-bag-demo','Langkah sederhana menjaga kehangatan dan kebersihan.','# Merawat Sleeping Bag\n\nKeringkan sebelum disimpan dan hindari sinar matahari langsung.\n','markdown',NULL,'published',NULL,NULL,'2026-11-18 15:10:06',NULL,NULL,'2026-11-18 15:10:06','2026-11-18 15:10:06');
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
INSERT INTO `guide_categories` VALUES (1,'Dasar Camping','dasar-camping','Mulai dari memilih tenda sampai mendirikan shelter. (Demo)',1,1,'2026-11-18 15:10:06','2026-11-18 15:10:06'),(2,'Perawatan Gear','perawatan-gear','Cara merawat dan menyimpan perlengkapan. (Demo)',2,1,'2026-11-18 15:10:06','2026-11-18 15:10:06'),(3,'Keselamatan','keselamatan','Persiapan dan keselamatan di alam terbuka. (Demo)',3,1,'2026-11-18 15:10:06','2026-11-18 15:10:06');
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
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2026_11_17_000100_create_roles_table',2),(5,'2026_11_17_000200_create_permissions_table',2),(6,'2026_11_17_000300_create_permission_role_table',2),(7,'2026_11_17_000400_create_role_user_table',2),(8,'2026_11_17_000500_add_profile_fields_to_users_table',2),(9,'2026_11_17_000600_create_activity_logs_table',2),(10,'2026_11_17_000700_create_settings_table',2),(11,'2026_11_17_000800_create_categories_table',2),(12,'2026_11_17_000900_create_products_table',2),(13,'2026_11_17_001000_create_product_variants_table',2),(14,'2026_11_17_001100_create_product_images_table',2),(15,'2026_11_17_001200_create_rental_assets_table',2),(16,'2026_11_17_001300_create_stock_movements_table',2),(17,'2026_11_17_001400_create_rental_orders_table',2),(18,'2026_11_17_001500_create_rental_order_items_table',2),(19,'2026_11_17_001600_create_rental_asset_assignments_table',2),(20,'2026_11_17_001700_create_payments_table',2),(21,'2026_11_18_000100_expand_payment_columns',3),(22,'2026_11_18_000200_expand_order_and_asset_status',3),(23,'2026_11_18_000300_add_lifecycle_to_assignments',3),(24,'2026_11_18_000400_create_payment_attempts_table',3),(25,'2026_11_18_000500_create_payment_webhook_events_table',3),(26,'2026_11_18_000600_create_refunds_table',3),(27,'2026_11_18_000700_create_deposits_table',3),(28,'2026_11_18_000800_create_deposit_transactions_table',3),(29,'2026_11_18_000900_create_rental_handovers_table',3),(30,'2026_11_18_001000_create_rental_handover_items_table',3),(31,'2026_11_18_001100_create_rental_returns_table',3),(32,'2026_11_18_001200_create_rental_return_items_table',3),(33,'2026_11_18_001300_create_inspections_table',3),(34,'2026_11_18_001400_create_inspection_photos_table',3),(35,'2026_11_18_001500_create_additional_charges_table',3),(36,'2026_11_18_001600_create_payment_proofs_table',4),(37,'2026_11_19_000100_create_trip_recommendation_rules_table',5),(38,'2026_11_19_000200_create_guide_categories_table',5),(39,'2026_11_19_000300_create_equipment_guides_table',5),(40,'2026_11_19_000400_create_guide_sources_table',5),(41,'2026_11_19_001000_create_sales_orders_table',5),(42,'2026_11_19_001100_create_sales_order_items_table',5),(43,'2026_11_19_001200_create_sales_stock_reservations_table',5),(44,'2026_11_19_001300_create_sales_payments_table',5),(45,'2026_11_19_001400_create_sales_payment_attempts_table',5);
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
INSERT INTO `permission_role` VALUES (1,1),(2,1),(3,1),(4,1),(5,1),(6,1),(7,1),(8,1),(9,1),(10,1),(11,1),(12,1),(13,1),(14,1),(15,1),(16,1),(17,1),(18,1),(19,1),(20,1),(21,1),(22,1),(23,1),(24,1),(25,1),(26,1),(27,1),(28,1),(29,1),(30,1),(31,1),(32,1),(33,1),(34,1),(35,1),(36,1),(37,1),(38,1),(39,1),(40,1),(41,1),(42,1),(43,1),(44,1),(45,1),(46,1),(47,1),(48,1),(49,1),(50,1),(51,1),(52,1),(53,1),(54,1),(55,1),(56,1),(57,1),(58,1),(59,1),(60,1),(61,1),(62,1),(63,1),(64,1),(65,1),(66,1),(67,1),(1,2),(2,2),(4,2),(6,2),(7,2),(8,2),(9,2),(10,2),(11,2),(12,2),(13,2),(14,2),(15,2),(16,2),(17,2),(18,2),(19,2),(20,2),(21,2),(22,2),(23,2),(24,2),(25,2),(26,2),(27,2),(28,2),(29,2),(30,2),(31,2),(32,2),(33,2),(34,2),(35,2),(36,2),(37,2),(38,2),(39,2),(40,2),(41,2),(42,2),(43,2),(44,2),(45,2),(46,2),(47,2),(48,2),(49,2),(50,2),(51,2),(52,2),(53,2),(54,2),(55,2),(56,2),(57,2),(58,2),(59,2),(60,2),(61,2),(62,2),(63,2),(64,2),(65,2),(66,2),(67,2),(1,3),(6,3),(10,3),(14,3),(15,3),(16,3),(17,3),(18,3),(20,3),(29,3),(30,3),(32,3),(33,3),(40,3),(41,3);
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
) ENGINE=InnoDB AUTO_INCREMENT=68 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permissions`
--

LOCK TABLES `permissions` WRITE;
/*!40000 ALTER TABLE `permissions` DISABLE KEYS */;
INSERT INTO `permissions` VALUES (1,'dashboard.view','Melihat dashboard','dashboard','2026-11-17 05:27:38','2026-11-17 05:27:38'),(2,'users.view','Melihat pengguna','users','2026-11-17 05:27:38','2026-11-17 05:27:38'),(3,'users.create','Membuat pengguna','users','2026-11-17 05:27:38','2026-11-17 05:27:38'),(4,'users.update','Mengubah pengguna','users','2026-11-17 05:27:38','2026-11-17 05:27:38'),(5,'users.manage_roles','Mengatur role & permission','users','2026-11-17 05:27:38','2026-11-17 05:27:38'),(6,'categories.view','Melihat kategori','categories','2026-11-17 05:27:38','2026-11-17 05:27:38'),(7,'categories.create','Membuat kategori','categories','2026-11-17 05:27:38','2026-11-17 05:27:38'),(8,'categories.update','Mengubah kategori','categories','2026-11-17 05:27:38','2026-11-17 05:27:38'),(9,'categories.delete','Menonaktifkan kategori','categories','2026-11-17 05:27:38','2026-11-17 05:27:38'),(10,'products.view','Melihat produk','products','2026-11-17 05:27:39','2026-11-17 05:27:39'),(11,'products.create','Membuat produk','products','2026-11-17 05:27:39','2026-11-17 05:27:39'),(12,'products.update','Mengubah produk','products','2026-11-17 05:27:39','2026-11-17 05:27:39'),(13,'products.archive','Mengarsipkan produk','products','2026-11-17 05:27:39','2026-11-17 05:27:39'),(14,'inventory.view','Melihat inventaris','inventory','2026-11-17 05:27:39','2026-11-17 05:27:39'),(15,'inventory.manage','Mengelola inventaris','inventory','2026-11-17 05:27:39','2026-11-17 05:27:39'),(16,'inventory.adjust_stock','Menyesuaikan stok','inventory','2026-11-17 05:27:39','2026-11-17 05:27:39'),(17,'inventory.manage_assets','Mengelola unit rental','inventory','2026-11-17 05:27:39','2026-11-17 05:27:39'),(18,'rentals.view','Melihat rental order','rentals','2026-11-17 05:27:39','2026-11-17 05:27:39'),(19,'rentals.create','Membuat rental order','rentals','2026-11-17 05:27:39','2026-11-17 05:27:39'),(20,'rentals.update','Mengubah rental order','rentals','2026-11-17 05:27:39','2026-11-17 05:27:39'),(21,'rentals.cancel','Membatalkan rental order','rentals','2026-11-17 05:27:39','2026-11-17 05:27:39'),(22,'payments.view','Melihat pembayaran','payments','2026-11-17 05:27:39','2026-11-17 05:27:39'),(23,'payments.verify','Memverifikasi pembayaran','payments','2026-11-17 05:27:39','2026-11-17 05:27:39'),(24,'payments.reject','Menolak pembayaran','payments','2026-11-17 05:27:39','2026-11-17 05:27:39'),(25,'customers.view','Melihat pelanggan','customers','2026-11-17 05:27:39','2026-11-17 05:27:39'),(26,'products.delete','Menghapus produk permanen','products','2026-11-18 05:48:54','2026-11-18 05:48:54'),(27,'payments.refund','Memproses refund pembayaran','payments','2026-11-18 05:48:54','2026-11-18 05:48:54'),(28,'payments.settings.manage','Mengelola pengaturan pembayaran','payments','2026-11-18 05:48:54','2026-11-18 05:48:54'),(29,'rentals.handover','Melakukan serah terima rental','rentals','2026-11-18 05:48:54','2026-11-18 05:48:54'),(30,'rentals.return','Menerima pengembalian rental','rentals','2026-11-18 05:48:54','2026-11-18 05:48:54'),(31,'rentals.complete','Menyelesaikan rental','rentals','2026-11-18 05:48:54','2026-11-18 05:48:54'),(32,'inspections.view','Melihat inspeksi','inspections','2026-11-18 05:48:54','2026-11-18 05:48:54'),(33,'inspections.create','Membuat inspeksi','inspections','2026-11-18 05:48:54','2026-11-18 05:48:54'),(34,'inspections.approve','Menyetujui hasil inspeksi','inspections','2026-11-18 05:48:54','2026-11-18 05:48:54'),(35,'deposits.view','Melihat deposit','deposits','2026-11-18 05:48:54','2026-11-18 05:48:54'),(36,'deposits.manage','Mengelola deposit','deposits','2026-11-18 05:48:54','2026-11-18 05:48:54'),(37,'deposits.refund','Mengembalikan deposit','deposits','2026-11-18 05:48:54','2026-11-18 05:48:54'),(38,'deposits.deduct','Memotong deposit','deposits','2026-11-18 05:48:54','2026-11-18 05:48:54'),(39,'deposits.approve','Menyetujui transaksi deposit','deposits','2026-11-18 05:48:54','2026-11-18 05:48:54'),(40,'charges.view','Melihat biaya tambahan','charges','2026-11-18 05:48:54','2026-11-18 05:48:54'),(41,'charges.create','Membuat biaya tambahan','charges','2026-11-18 05:48:54','2026-11-18 05:48:54'),(42,'charges.approve','Menyetujui biaya tambahan','charges','2026-11-18 05:48:54','2026-11-18 05:48:54'),(43,'charges.reject','Menolak biaya tambahan','charges','2026-11-18 05:48:54','2026-11-18 05:48:54'),(44,'reports.rentals.view','Melihat laporan rental','reports','2026-11-18 05:48:54','2026-11-18 05:48:54'),(45,'reports.payments.view','Melihat laporan pembayaran','reports','2026-11-18 05:48:54','2026-11-18 05:48:54'),(46,'reports.deposits.view','Melihat laporan deposit','reports','2026-11-18 05:48:54','2026-11-18 05:48:54'),(47,'reports.sales.view','Melihat laporan penjualan','reports','2026-11-18 15:10:06','2026-11-18 15:10:06'),(48,'reports.inventory.view','Melihat laporan inventaris','reports','2026-11-18 15:10:06','2026-11-18 15:10:06'),(49,'reports.rental_operations.view','Melihat laporan operasional rental','reports','2026-11-18 15:10:06','2026-11-18 15:10:06'),(50,'reports.export','Ekspor laporan','reports','2026-11-18 15:10:06','2026-11-18 15:10:06'),(51,'trip_recommendations.view','Melihat aturan rekomendasi trip','trip_recommendations','2026-11-18 15:10:06','2026-11-18 15:10:06'),(52,'trip_recommendations.create','Membuat aturan rekomendasi trip','trip_recommendations','2026-11-18 15:10:06','2026-11-18 15:10:06'),(53,'trip_recommendations.update','Mengubah aturan rekomendasi trip','trip_recommendations','2026-11-18 15:10:06','2026-11-18 15:10:06'),(54,'trip_recommendations.delete','Menghapus aturan rekomendasi trip','trip_recommendations','2026-11-18 15:10:06','2026-11-18 15:10:06'),(55,'guides.view','Melihat panduan','guides','2026-11-18 15:10:06','2026-11-18 15:10:06'),(56,'guides.create','Membuat panduan','guides','2026-11-18 15:10:06','2026-11-18 15:10:06'),(57,'guides.update','Mengubah panduan','guides','2026-11-18 15:10:06','2026-11-18 15:10:06'),(58,'guides.publish','Menerbitkan panduan','guides','2026-11-18 15:10:06','2026-11-18 15:10:06'),(59,'guides.archive','Mengarsipkan panduan','guides','2026-11-18 15:10:06','2026-11-18 15:10:06'),(60,'guides.delete','Menghapus panduan','guides','2026-11-18 15:10:06','2026-11-18 15:10:06'),(61,'guide_categories.manage','Mengelola kategori panduan','guide_categories','2026-11-18 15:10:06','2026-11-18 15:10:06'),(62,'sales.view','Melihat sales order','sales','2026-11-18 15:10:06','2026-11-18 15:10:06'),(63,'sales.create','Membuat sales order','sales','2026-11-18 15:10:06','2026-11-18 15:10:06'),(64,'sales.update','Mengubah sales order','sales','2026-11-18 15:10:06','2026-11-18 15:10:06'),(65,'sales.cancel','Membatalkan sales order','sales','2026-11-18 15:10:06','2026-11-18 15:10:06'),(66,'sales.complete','Menyelesaikan sales order','sales','2026-11-18 15:10:06','2026-11-18 15:10:06'),(67,'sales.manage','Mengelola sales order','sales','2026-11-18 15:10:06','2026-11-18 15:10:06');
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_images`
--

LOCK TABLES `product_images` WRITE;
/*!40000 ALTER TABLE `product_images` DISABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_variants`
--

LOCK TABLES `product_variants` WRITE;
/*!40000 ALTER TABLE `product_variants` DISABLE KEYS */;
INSERT INTO `product_variants` VALUES (1,1,'Standar','DEMO-1-STD',NULL,NULL,NULL,0,1,0,'2026-11-17 05:27:39','2026-11-18 15:10:06'),(2,2,'Standar','DEMO-2-STD',NULL,NULL,NULL,0,1,0,'2026-11-17 05:27:39','2026-11-18 15:10:06'),(3,3,'Standar','DEMO-3-STD',NULL,NULL,NULL,0,1,0,'2026-11-17 05:27:39','2026-11-17 05:27:39'),(4,4,'Standar','DEMO-4-STD',NULL,NULL,425000.00,10,1,0,'2026-11-17 05:27:39','2026-11-17 05:27:39'),(5,5,'Standar','DEMO-5-STD',NULL,NULL,289000.00,10,1,0,'2026-11-17 05:27:39','2026-11-18 15:10:06');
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
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,1,'Tenda Arunika 4P (Demo)','tenda-arunika-4p-demo','Produk contoh untuk pengembangan. Ganti dengan data nyata sebelum produksi.','GEARORA Demo','rental','active','{\"Catatan\": \"Data demo\"}',0,NULL,85000.00,NULL,1,NULL,'2026-11-17 05:27:39','2026-11-18 15:10:06'),(2,1,'Tenda Rimba 2P (Demo)','tenda-rimba-2p-demo','Produk contoh untuk pengembangan. Ganti dengan data nyata sebelum produksi.','GEARORA Demo','rental','active','{\"Catatan\": \"Data demo\"}',0,NULL,65000.00,NULL,0,NULL,'2026-11-17 05:27:39','2026-11-18 15:10:06'),(3,2,'Carrier Altitude 55L (Demo)','carrier-altitude-55l-demo','Produk contoh untuk pengembangan. Ganti dengan data nyata sebelum produksi.','GEARORA Demo','rental','active','{\"Catatan\": \"Data demo\"}',0,NULL,55000.00,NULL,1,NULL,'2026-11-17 05:27:39','2026-11-18 15:10:06'),(4,3,'Sleeping Bag Bromo -5C (Demo)','sleeping-bag-bromo-5c-demo','Produk contoh untuk pengembangan. Ganti dengan data nyata sebelum produksi.','GEARORA Demo','both','active','{\"Catatan\": \"Data demo\"}',0,NULL,35000.00,425000.00,1,NULL,'2026-11-17 05:27:39','2026-11-18 15:10:06'),(5,4,'Kompor Trail Mini (Demo)','kompor-trail-mini-demo','Produk contoh untuk pengembangan. Ganti dengan data nyata sebelum produksi.','GEARORA Demo','both','active','{\"Catatan\": \"Data demo\"}',0,NULL,28000.00,289000.00,1,NULL,'2026-11-17 05:27:39','2026-11-18 15:10:06');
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
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rental_assets`
--

LOCK TABLES `rental_assets` WRITE;
/*!40000 ALTER TABLE `rental_assets` DISABLE KEYS */;
INSERT INTO `rental_assets` VALUES (1,1,'DEMO-1-01','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(2,1,'DEMO-1-02','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(3,1,'DEMO-1-03','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(4,1,'DEMO-1-04','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(5,2,'DEMO-2-01','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(6,2,'DEMO-2-02','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(7,2,'DEMO-2-03','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(8,3,'DEMO-3-01','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(9,3,'DEMO-3-02','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(10,3,'DEMO-3-03','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(11,3,'DEMO-3-04','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(12,4,'DEMO-4-01','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(13,4,'DEMO-4-02','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(14,4,'DEMO-4-03','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(15,4,'DEMO-4-04','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(16,4,'DEMO-4-05','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(17,5,'DEMO-5-01','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(18,5,'DEMO-5-02','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(19,5,'DEMO-5-03','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(20,5,'DEMO-5-04','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(21,5,'DEMO-5-05','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(22,5,'DEMO-5-06','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39');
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
INSERT INTO `role_user` VALUES (1,1);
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
INSERT INTO `roles` VALUES (1,'owner','Owner','Kontrol tertinggi aplikasi.',1,'2026-11-17 05:27:39','2026-11-17 05:27:39'),(2,'admin','Admin','Operasional bisnis sesuai permission.',1,'2026-11-17 05:27:39','2026-11-17 05:27:39'),(3,'warehouse_staff','Petugas Gudang','Operasional inventaris dan unit rental.',1,'2026-11-17 05:27:39','2026-11-17 05:27:39'),(4,'customer','Pelanggan','Pemesanan dan akses data milik sendiri.',1,'2026-11-17 05:27:39','2026-11-17 05:27:39');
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_order_items`
--

LOCK TABLES `sales_order_items` WRITE;
/*!40000 ALTER TABLE `sales_order_items` DISABLE KEYS */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_orders`
--

LOCK TABLES `sales_orders` WRITE;
/*!40000 ALTER TABLE `sales_orders` DISABLE KEYS */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_payments`
--

LOCK TABLES `sales_payments` WRITE;
/*!40000 ALTER TABLE `sales_payments` DISABLE KEYS */;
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
INSERT INTO `sessions` VALUES ('7A6WIpPT15DirRLp6GxWpkPDps1qko8EydZ7TYPq',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','YTo1OntzOjY6Il90b2tlbiI7czo0MDoidUw5T2VIODdDRW0wZG5INW5KclJyN0lsRVVhb3Btc3llVlFWSWFMdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9wYW5kdWFuIjtzOjU6InJvdXRlIjtzOjEyOiJndWlkZXMuaW5kZXgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO3M6MTc6InBhc3N3b3JkX2hhc2hfd2ViIjtzOjY0OiI0ZDYxMWUzZWVjNmY0MmI4MjY4OTc4MTRlNjVmZWJiZTkxMjc4ODJhMzUxNWI0OGIyYmUyY2I2M2RhYzk1YzYyIjt9',1795398097);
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
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `settings`
--

LOCK TABLES `settings` WRITE;
/*!40000 ALTER TABLE `settings` DISABLE KEYS */;
INSERT INTO `settings` VALUES (1,'site_name','GEARORA','general','string','2026-11-17 05:27:39','2026-11-17 05:27:39'),(2,'site_tagline','Gear Up. Explore More.','general','string','2026-11-17 05:27:39','2026-11-17 05:27:39'),(3,'bank_name',NULL,'payment','string','2026-11-17 05:27:39','2026-11-17 05:27:39'),(4,'bank_account_number',NULL,'payment','string','2026-11-17 05:27:39','2026-11-17 05:27:39'),(5,'bank_account_name',NULL,'payment','string','2026-11-17 05:27:39','2026-11-17 05:27:39'),(6,'cash_location',NULL,'payment','string','2026-11-17 05:27:39','2026-11-17 05:27:39');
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
INSERT INTO `trip_recommendation_rules` VALUES (1,'Tenda untuk camping',NULL,'camping',1,NULL,1,NULL,NULL,1,NULL,NULL,'sewa',1,0,200,'Tenda utama untuk :participants peserta selama :duration hari di :destination.',1,NULL,NULL,'2026-11-18 15:10:06','2026-11-18 15:10:06'),(2,'Perlengkapan tidur',NULL,'semua',1,NULL,1,NULL,NULL,3,NULL,NULL,'semua',1,1,100,'Satu set perlengkapan tidur per peserta (:participants orang).',1,NULL,NULL,'2026-11-18 15:10:06','2026-11-18 15:10:06');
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
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Gearora Admin','georora@admin.id',NULL,NULL,1,'2026-11-23 01:38:14',NULL,'$2y$12$HA/1tPMj3hTiQ.LUcGmVXegeyP0g0rXydQ4NHOidubqsUeItcVY9u',NULL,'2026-11-17 06:08:38','2026-11-23 01:38:14');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'gearora'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-23 11:26:13
