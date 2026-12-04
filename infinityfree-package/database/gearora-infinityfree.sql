-- GEARORA InfinityFree import package
-- Schema from local MySQL 8.4.3; compatible target: InfinityFree MySQL/MariaDB.
-- Data policy: demo/catalog/RBAC/settings only. Users, sessions, orders, payment records, logs, and other personal/operational data omitted.
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS=0;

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
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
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
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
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
) ENGINE=InnoDB AUTO_INCREMENT=114 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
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
) ENGINE=InnoDB AUTO_INCREMENT=114 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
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
) ENGINE=InnoDB AUTO_INCREMENT=347 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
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
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;


-- Curated non-sensitive data follows.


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

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2026_11_17_000100_create_roles_table',2),(5,'2026_11_17_000200_create_permissions_table',2),(6,'2026_11_17_000300_create_permission_role_table',2),(7,'2026_11_17_000400_create_role_user_table',2),(8,'2026_11_17_000500_add_profile_fields_to_users_table',2),(9,'2026_11_17_000600_create_activity_logs_table',2),(10,'2026_11_17_000700_create_settings_table',2),(11,'2026_11_17_000800_create_categories_table',2),(12,'2026_11_17_000900_create_products_table',2),(13,'2026_11_17_001000_create_product_variants_table',2),(14,'2026_11_17_001100_create_product_images_table',2),(15,'2026_11_17_001200_create_rental_assets_table',2),(16,'2026_11_17_001300_create_stock_movements_table',2),(17,'2026_11_17_001400_create_rental_orders_table',2),(18,'2026_11_17_001500_create_rental_order_items_table',2),(19,'2026_11_17_001600_create_rental_asset_assignments_table',2),(20,'2026_11_17_001700_create_payments_table',2),(21,'2026_11_18_000100_expand_payment_columns',3),(22,'2026_11_18_000200_expand_order_and_asset_status',3),(23,'2026_11_18_000300_add_lifecycle_to_assignments',3),(24,'2026_11_18_000400_create_payment_attempts_table',3),(25,'2026_11_18_000500_create_payment_webhook_events_table',3),(26,'2026_11_18_000600_create_refunds_table',3),(27,'2026_11_18_000700_create_deposits_table',3),(28,'2026_11_18_000800_create_deposit_transactions_table',3),(29,'2026_11_18_000900_create_rental_handovers_table',3),(30,'2026_11_18_001000_create_rental_handover_items_table',3),(31,'2026_11_18_001100_create_rental_returns_table',3),(32,'2026_11_18_001200_create_rental_return_items_table',3),(33,'2026_11_18_001300_create_inspections_table',3),(34,'2026_11_18_001400_create_inspection_photos_table',3),(35,'2026_11_18_001500_create_additional_charges_table',3),(36,'2026_11_18_001600_create_payment_proofs_table',4),(37,'2026_11_19_000100_create_trip_recommendation_rules_table',5),(38,'2026_11_19_000200_create_guide_categories_table',5),(39,'2026_11_19_000300_create_equipment_guides_table',5),(40,'2026_11_19_000400_create_guide_sources_table',5),(41,'2026_11_19_001000_create_sales_orders_table',5),(42,'2026_11_19_001100_create_sales_order_items_table',5),(43,'2026_11_19_001200_create_sales_stock_reservations_table',5),(44,'2026_11_19_001300_create_sales_payments_table',5),(45,'2026_11_19_001400_create_sales_payment_attempts_table',5),(46,'2026_11_20_000000_add_required_experience_levels_to_trip_recommendation_rules_table',6),(47,'2026_11_20_000100_create_trip_packages_table',6),(48,'2026_11_20_000200_add_is_featured_to_equipment_guides_table',6),(49,'2026_11_21_000100_add_departure_time_to_trip_packages_table',7);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'owner','Owner','Kontrol tertinggi aplikasi.',1,'2026-11-17 05:27:39','2026-11-17 05:27:39'),(2,'admin','Admin','Operasional bisnis sesuai permission.',1,'2026-11-17 05:27:39','2026-11-17 05:27:39'),(3,'warehouse_staff','Petugas Gudang','Operasional inventaris dan unit rental.',1,'2026-11-17 05:27:39','2026-11-17 05:27:39'),(4,'customer','Pelanggan','Pemesanan dan akses data milik sendiri.',1,'2026-11-17 05:27:39','2026-11-17 05:27:39');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `permissions` WRITE;
/*!40000 ALTER TABLE `permissions` DISABLE KEYS */;
INSERT INTO `permissions` VALUES (1,'dashboard.view','Melihat dashboard','dashboard','2026-11-17 05:27:38','2026-11-17 05:27:38'),(2,'users.view','Melihat pengguna','users','2026-11-17 05:27:38','2026-11-17 05:27:38'),(3,'users.create','Membuat pengguna','users','2026-11-17 05:27:38','2026-11-17 05:27:38'),(4,'users.update','Mengubah pengguna','users','2026-11-17 05:27:38','2026-11-17 05:27:38'),(5,'users.manage_roles','Mengatur role & permission','users','2026-11-17 05:27:38','2026-11-17 05:27:38'),(6,'categories.view','Melihat kategori','categories','2026-11-17 05:27:38','2026-11-17 05:27:38'),(7,'categories.create','Membuat kategori','categories','2026-11-17 05:27:38','2026-11-17 05:27:38'),(8,'categories.update','Mengubah kategori','categories','2026-11-17 05:27:38','2026-11-17 05:27:38'),(9,'categories.delete','Menonaktifkan kategori','categories','2026-11-17 05:27:38','2026-11-17 05:27:38'),(10,'products.view','Melihat produk','products','2026-11-17 05:27:39','2026-11-17 05:27:39'),(11,'products.create','Membuat produk','products','2026-11-17 05:27:39','2026-11-17 05:27:39'),(12,'products.update','Mengubah produk','products','2026-11-17 05:27:39','2026-11-17 05:27:39'),(13,'products.archive','Mengarsipkan produk','products','2026-11-17 05:27:39','2026-11-17 05:27:39'),(14,'inventory.view','Melihat inventaris','inventory','2026-11-17 05:27:39','2026-11-17 05:27:39'),(15,'inventory.manage','Mengelola inventaris','inventory','2026-11-17 05:27:39','2026-11-17 05:27:39'),(16,'inventory.adjust_stock','Menyesuaikan stok','inventory','2026-11-17 05:27:39','2026-11-17 05:27:39'),(17,'inventory.manage_assets','Mengelola unit rental','inventory','2026-11-17 05:27:39','2026-11-17 05:27:39'),(18,'rentals.view','Melihat rental order','rentals','2026-11-17 05:27:39','2026-11-17 05:27:39'),(19,'rentals.create','Membuat rental order','rentals','2026-11-17 05:27:39','2026-11-17 05:27:39'),(20,'rentals.update','Mengubah rental order','rentals','2026-11-17 05:27:39','2026-11-17 05:27:39'),(21,'rentals.cancel','Membatalkan rental order','rentals','2026-11-17 05:27:39','2026-11-17 05:27:39'),(22,'payments.view','Melihat pembayaran','payments','2026-11-17 05:27:39','2026-11-17 05:27:39'),(23,'payments.verify','Memverifikasi pembayaran','payments','2026-11-17 05:27:39','2026-11-17 05:27:39'),(24,'payments.reject','Menolak pembayaran','payments','2026-11-17 05:27:39','2026-11-17 05:27:39'),(25,'customers.view','Melihat pelanggan','customers','2026-11-17 05:27:39','2026-11-17 05:27:39'),(26,'products.delete','Menghapus produk permanen','products','2026-11-18 05:48:54','2026-11-18 05:48:54'),(27,'payments.refund','Memproses refund pembayaran','payments','2026-11-18 05:48:54','2026-11-18 05:48:54'),(28,'payments.settings.manage','Mengelola pengaturan pembayaran','payments','2026-11-18 05:48:54','2026-11-18 05:48:54'),(29,'rentals.handover','Melakukan serah terima rental','rentals','2026-11-18 05:48:54','2026-11-18 05:48:54'),(30,'rentals.return','Menerima pengembalian rental','rentals','2026-11-18 05:48:54','2026-11-18 05:48:54'),(31,'rentals.complete','Menyelesaikan rental','rentals','2026-11-18 05:48:54','2026-11-18 05:48:54'),(32,'inspections.view','Melihat inspeksi','inspections','2026-11-18 05:48:54','2026-11-18 05:48:54'),(33,'inspections.create','Membuat inspeksi','inspections','2026-11-18 05:48:54','2026-11-18 05:48:54'),(34,'inspections.approve','Menyetujui hasil inspeksi','inspections','2026-11-18 05:48:54','2026-11-18 05:48:54'),(35,'deposits.view','Melihat deposit','deposits','2026-11-18 05:48:54','2026-11-18 05:48:54'),(36,'deposits.manage','Mengelola deposit','deposits','2026-11-18 05:48:54','2026-11-18 05:48:54'),(37,'deposits.refund','Mengembalikan deposit','deposits','2026-11-18 05:48:54','2026-11-18 05:48:54'),(38,'deposits.deduct','Memotong deposit','deposits','2026-11-18 05:48:54','2026-11-18 05:48:54'),(39,'deposits.approve','Menyetujui transaksi deposit','deposits','2026-11-18 05:48:54','2026-11-18 05:48:54'),(40,'charges.view','Melihat biaya tambahan','charges','2026-11-18 05:48:54','2026-11-18 05:48:54'),(41,'charges.create','Membuat biaya tambahan','charges','2026-11-18 05:48:54','2026-11-18 05:48:54'),(42,'charges.approve','Menyetujui biaya tambahan','charges','2026-11-18 05:48:54','2026-11-18 05:48:54'),(43,'charges.reject','Menolak biaya tambahan','charges','2026-11-18 05:48:54','2026-11-18 05:48:54'),(44,'reports.rentals.view','Melihat laporan rental','reports','2026-11-18 05:48:54','2026-11-18 05:48:54'),(45,'reports.payments.view','Melihat laporan pembayaran','reports','2026-11-18 05:48:54','2026-11-18 05:48:54'),(46,'reports.deposits.view','Melihat laporan deposit','reports','2026-11-18 05:48:54','2026-11-18 05:48:54'),(47,'reports.sales.view','Melihat laporan penjualan','reports','2026-11-18 15:10:06','2026-11-18 15:10:06'),(48,'reports.inventory.view','Melihat laporan inventaris','reports','2026-11-18 15:10:06','2026-11-18 15:10:06'),(49,'reports.rental_operations.view','Melihat laporan operasional rental','reports','2026-11-18 15:10:06','2026-11-18 15:10:06'),(50,'reports.export','Ekspor laporan','reports','2026-11-18 15:10:06','2026-11-18 15:10:06'),(51,'trip_recommendations.view','Melihat aturan rekomendasi trip','trip_recommendations','2026-11-18 15:10:06','2026-11-18 15:10:06'),(52,'trip_recommendations.create','Membuat aturan rekomendasi trip','trip_recommendations','2026-11-18 15:10:06','2026-11-18 15:10:06'),(53,'trip_recommendations.update','Mengubah aturan rekomendasi trip','trip_recommendations','2026-11-18 15:10:06','2026-11-18 15:10:06'),(54,'trip_recommendations.delete','Menghapus aturan rekomendasi trip','trip_recommendations','2026-11-18 15:10:06','2026-11-18 15:10:06'),(55,'guides.view','Melihat panduan','guides','2026-11-18 15:10:06','2026-11-18 15:10:06'),(56,'guides.create','Membuat panduan','guides','2026-11-18 15:10:06','2026-11-18 15:10:06'),(57,'guides.update','Mengubah panduan','guides','2026-11-18 15:10:06','2026-11-18 15:10:06'),(58,'guides.publish','Menerbitkan panduan','guides','2026-11-18 15:10:06','2026-11-18 15:10:06'),(59,'guides.archive','Mengarsipkan panduan','guides','2026-11-18 15:10:06','2026-11-18 15:10:06'),(60,'guides.delete','Menghapus panduan','guides','2026-11-18 15:10:06','2026-11-18 15:10:06'),(61,'guide_categories.manage','Mengelola kategori panduan','guide_categories','2026-11-18 15:10:06','2026-11-18 15:10:06'),(62,'sales.view','Melihat sales order','sales','2026-11-18 15:10:06','2026-11-18 15:10:06'),(63,'sales.create','Membuat sales order','sales','2026-11-18 15:10:06','2026-11-18 15:10:06'),(64,'sales.update','Mengubah sales order','sales','2026-11-18 15:10:06','2026-11-18 15:10:06'),(65,'sales.cancel','Membatalkan sales order','sales','2026-11-18 15:10:06','2026-11-18 15:10:06'),(66,'sales.complete','Menyelesaikan sales order','sales','2026-11-18 15:10:06','2026-11-18 15:10:06'),(67,'sales.manage','Mengelola sales order','sales','2026-11-18 15:10:06','2026-11-18 15:10:06');
/*!40000 ALTER TABLE `permissions` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `permission_role` WRITE;
/*!40000 ALTER TABLE `permission_role` DISABLE KEYS */;
INSERT INTO `permission_role` VALUES (1,1),(2,1),(3,1),(4,1),(5,1),(6,1),(7,1),(8,1),(9,1),(10,1),(11,1),(12,1),(13,1),(14,1),(15,1),(16,1),(17,1),(18,1),(19,1),(20,1),(21,1),(22,1),(23,1),(24,1),(25,1),(26,1),(27,1),(28,1),(29,1),(30,1),(31,1),(32,1),(33,1),(34,1),(35,1),(36,1),(37,1),(38,1),(39,1),(40,1),(41,1),(42,1),(43,1),(44,1),(45,1),(46,1),(47,1),(48,1),(49,1),(50,1),(51,1),(52,1),(53,1),(54,1),(55,1),(56,1),(57,1),(58,1),(59,1),(60,1),(61,1),(62,1),(63,1),(64,1),(65,1),(66,1),(67,1),(1,2),(2,2),(4,2),(6,2),(7,2),(8,2),(9,2),(10,2),(11,2),(12,2),(13,2),(14,2),(15,2),(16,2),(17,2),(18,2),(19,2),(20,2),(21,2),(22,2),(23,2),(24,2),(25,2),(26,2),(27,2),(28,2),(29,2),(30,2),(31,2),(32,2),(33,2),(34,2),(35,2),(36,2),(37,2),(38,2),(39,2),(40,2),(41,2),(42,2),(43,2),(44,2),(45,2),(46,2),(47,2),(48,2),(49,2),(50,2),(51,2),(52,2),(53,2),(54,2),(55,2),(56,2),(57,2),(58,2),(59,2),(60,2),(61,2),(62,2),(63,2),(64,2),(65,2),(66,2),(67,2),(1,3),(6,3),(10,3),(14,3),(15,3),(16,3),(17,3),(18,3),(20,3),(29,3),(30,3),(32,3),(33,3),(40,3),(41,3);
/*!40000 ALTER TABLE `permission_role` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `settings` WRITE;
/*!40000 ALTER TABLE `settings` DISABLE KEYS */;
INSERT INTO `settings` VALUES (1,'site_name','GEARORA','general','string','2026-11-17 05:27:39','2026-11-17 05:27:39'),(2,'site_tagline','Gear Up. Explore More.','general','string','2026-11-17 05:27:39','2026-11-17 05:27:39'),(3,'bank_name',NULL,'payment','string','2026-11-17 05:27:39','2026-11-17 05:27:39'),(4,'bank_account_number',NULL,'payment','string','2026-11-17 05:27:39','2026-11-17 05:27:39'),(5,'bank_account_name',NULL,'payment','string','2026-11-17 05:27:39','2026-11-17 05:27:39'),(6,'cash_location',NULL,'payment','string','2026-11-17 05:27:39','2026-11-17 05:27:39');
/*!40000 ALTER TABLE `settings` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Tenda','tenda',NULL,'tent',NULL,1,9,'2026-11-17 05:27:39','2026-11-23 07:50:58'),(2,'Tas & Carrier','tas-carrier',NULL,'bag',NULL,1,1,'2026-11-17 05:27:39','2026-11-17 05:27:39'),(3,'Tidur & Shelter','tidur-shelter',NULL,'package',NULL,1,2,'2026-11-17 05:27:39','2026-11-17 05:27:39'),(4,'Peralatan Masak','peralatan-masak',NULL,'fire',NULL,1,3,'2026-11-17 05:27:39','2026-11-17 05:27:39'),(5,'Backpack & Carrier','backpack-carrier',NULL,'bag',NULL,1,0,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(6,'Flashlight','flashlight',NULL,'light',NULL,1,1,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(7,'Gloves','gloves',NULL,'glove',NULL,1,2,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(8,'Hat','hat',NULL,'hat',NULL,1,3,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(9,'Headlamp','headlamp',NULL,'light',NULL,1,4,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(10,'Hiking Shoes','hiking-shoes',NULL,'shoe',NULL,1,5,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(11,'Jacket','jacket',NULL,'jacket',NULL,1,6,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(12,'Sleeping Bag','sleeping-bag',NULL,'package',NULL,1,7,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(13,'Stove Portable','stove-portable',NULL,'fire',NULL,1,8,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(14,'Tracking Pole','tracking-pole',NULL,'pole',NULL,1,10,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(15,'Trail Run Shoes','trail-run-shoes',NULL,'shoe',NULL,1,11,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(16,'Tripod','tripod',NULL,'camera',NULL,1,12,'2026-11-23 07:50:58','2026-11-23 07:50:58');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,1,'Tenda Arunika 4P (Demo)','tenda-arunika-4p-demo','Produk contoh untuk pengembangan. Ganti dengan data nyata sebelum produksi.','GEARORA Demo','rental','active','{\"Catatan\": \"Data demo\"}',0,NULL,85000.00,NULL,1,NULL,'2026-11-17 05:27:39','2026-11-18 15:10:06'),(2,1,'Tenda Rimba 2P (Demo)','tenda-rimba-2p-demo','Produk contoh untuk pengembangan. Ganti dengan data nyata sebelum produksi.','GEARORA Demo','rental','active','{\"Catatan\": \"Data demo\"}',0,NULL,65000.00,NULL,0,NULL,'2026-11-17 05:27:39','2026-11-18 15:10:06'),(3,2,'Carrier Altitude 55L (Demo)','carrier-altitude-55l-demo','Produk contoh untuk pengembangan. Ganti dengan data nyata sebelum produksi.','GEARORA Demo','rental','active','{\"Catatan\": \"Data demo\"}',0,NULL,55000.00,NULL,1,NULL,'2026-11-17 05:27:39','2026-11-18 15:10:06'),(4,3,'Sleeping Bag Bromo -5C (Demo)','sleeping-bag-bromo-5c-demo','Produk contoh untuk pengembangan. Ganti dengan data nyata sebelum produksi.','GEARORA Demo','both','active','{\"Catatan\": \"Data demo\"}',0,NULL,35000.00,425000.00,1,NULL,'2026-11-17 05:27:39','2026-11-18 15:10:06'),(5,4,'Kompor Trail Mini (Demo)','kompor-trail-mini-demo','Produk contoh untuk pengembangan. Ganti dengan data nyata sebelum produksi.','GEARORA Demo','both','active','{\"Catatan\": \"Data demo\"}',0,NULL,28000.00,289000.00,1,NULL,'2026-11-17 05:27:39','2026-11-18 15:10:06'),(6,5,'Backpack & Carrier Series #1','backpack-carrier-1','Perlengkapan outdoor kategori Backpack & Carrier yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Backpack & Carrier\"}',0,NULL,55000.00,1300000.00,1,NULL,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(7,5,'Backpack & Carrier Series #2','backpack-carrier-2','Perlengkapan outdoor kategori Backpack & Carrier yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Backpack & Carrier\"}',0,NULL,60000.00,1350000.00,0,NULL,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(8,5,'Amazon com Mardingtop 28L Tactical Backpacks','backpack-carrier-3','Perlengkapan outdoor kategori Backpack & Carrier yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Backpack & Carrier\"}',0,NULL,50000.00,1250000.00,0,NULL,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(9,5,'Herman Yung','backpack-carrier-4','Perlengkapan outdoor kategori Backpack & Carrier yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Backpack & Carrier\"}',0,NULL,55000.00,1300000.00,0,NULL,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(10,5,'Men s 50 L + 10 L Hiking Backpack, MT 900 Symbium','backpack-carrier-5','Perlengkapan outdoor kategori Backpack & Carrier yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Backpack & Carrier\"}',0,NULL,60000.00,1350000.00,0,NULL,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(11,5,'Ready for your next adventure Check out this durable 50L h','backpack-carrier-6','Perlengkapan outdoor kategori Backpack & Carrier yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Backpack & Carrier\"}',0,NULL,50000.00,1250000.00,0,NULL,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(12,5,'Rei Pack','backpack-carrier-7','Perlengkapan outdoor kategori Backpack & Carrier yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Backpack & Carrier\"}',0,NULL,55000.00,1300000.00,0,NULL,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(13,5,'RUSH100 BACKPACK 60L','backpack-carrier-8','Perlengkapan outdoor kategori Backpack & Carrier yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Backpack & Carrier\"}',0,NULL,60000.00,1350000.00,0,NULL,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(14,6,'GTmini Pro (Discontinued) - Lumintop','flashlight-1','Perlengkapan outdoor kategori Flashlight yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Flashlight\"}',0,NULL,25000.00,400000.00,0,NULL,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(15,6,'MAYTHANK Lampe Torche Led Ultra Puissante USB C Rechargeab','flashlight-2','Perlengkapan outdoor kategori Flashlight yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Flashlight\"}',0,NULL,30000.00,450000.00,0,NULL,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(16,6,'Nebo Torchy MossyOak 2K Rechargeable Pocket Flashlight (1)','flashlight-3','Perlengkapan outdoor kategori Flashlight yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Flashlight\"}',0,NULL,20000.00,350000.00,0,NULL,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(17,6,'Suprabeam Q2 Flashlight','flashlight-4','Perlengkapan outdoor kategori Flashlight yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Flashlight\"}',0,NULL,25000.00,400000.00,0,NULL,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(18,6,'The Ultimate Guide to Choosing the Best Tactical (1)','flashlight-5','Perlengkapan outdoor kategori Flashlight yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Flashlight\"}',0,NULL,30000.00,450000.00,0,NULL,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(19,6,'The Ultimate Guide to Choosing the Best Tactical','flashlight-6','Perlengkapan outdoor kategori Flashlight yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Flashlight\"}',0,NULL,20000.00,350000.00,0,NULL,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(20,7,'Craftsman Gloves - Orange','gloves-1','Perlengkapan outdoor kategori Gloves yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Gloves\"}',0,NULL,20000.00,215000.00,0,NULL,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(21,7,'Laksen Moscow Waterproof Gloves - Green Small','gloves-2','Perlengkapan outdoor kategori Gloves yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Gloves\"}',0,NULL,25000.00,265000.00,0,NULL,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(22,7,'Men\'s Gloves Simons','gloves-3','Perlengkapan outdoor kategori Gloves yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Gloves\"}',0,NULL,15000.00,165000.00,0,NULL,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(23,7,'Natural Wool Men\'s Gloves','gloves-4','Perlengkapan outdoor kategori Gloves yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Gloves\"}',0,NULL,20000.00,215000.00,0,NULL,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(24,7,'The North Face Flashdry Running Gloves','gloves-5','Perlengkapan outdoor kategori Gloves yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Gloves\"}',0,NULL,25000.00,265000.00,0,NULL,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(25,8,'Hat Series #1','hat-1','Perlengkapan outdoor kategori Hat yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hat\"}',0,NULL,20000.00,235000.00,0,NULL,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(26,8,'1PC Camouflage Army Hat Men Women Baseball Cap Camo Milita','hat-2','Perlengkapan outdoor kategori Hat yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hat\"}',0,NULL,25000.00,285000.00,0,NULL,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(27,8,'Hat Series #3','hat-3','Perlengkapan outdoor kategori Hat yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hat\"}',0,NULL,15000.00,185000.00,0,NULL,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(28,8,'Abisko Summer Hat - dark grey XXL','hat-4','Perlengkapan outdoor kategori Hat yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hat\"}',0,NULL,20000.00,235000.00,0,NULL,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(29,8,'Emersongear Lichtgewicht Tactische Baseballpet Ademend Sne','hat-5','Perlengkapan outdoor kategori Hat yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hat\"}',0,NULL,25000.00,285000.00,0,NULL,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(30,8,'FURTALK Mountain Embroidery Baseball Cap Washed Denim-Styl','hat-6','Perlengkapan outdoor kategori Hat yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hat\"}',0,NULL,15000.00,185000.00,0,NULL,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(31,8,'IDOGEAR Wide Brim Boonie Hat Sun Hat for Men Women Fishing','hat-7','Perlengkapan outdoor kategori Hat yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hat\"}',0,NULL,20000.00,235000.00,0,NULL,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(32,8,'Soaking up the great outdoors','hat-8','Perlengkapan outdoor kategori Hat yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hat\"}',0,NULL,25000.00,285000.00,0,NULL,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(33,8,'Unique Military Design Cotton Cap - Dark Gray One Size','hat-9','Perlengkapan outdoor kategori Hat yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hat\"}',0,NULL,15000.00,185000.00,0,NULL,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(34,8,'Wallowa Trail Hat - Tillak','hat-10','Perlengkapan outdoor kategori Hat yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hat\"}',0,NULL,20000.00,235000.00,0,NULL,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(35,8,'Womens High Coast Wind Cap','hat-11','Perlengkapan outdoor kategori Hat yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hat\"}',0,NULL,25000.00,285000.00,0,NULL,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(36,9,'Coast Rechargeable Mid-Size Headlamp - 144 Black','headlamp-1','Perlengkapan outdoor kategori Headlamp yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Headlamp\"}',0,NULL,25000.00,370000.00,0,NULL,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(37,9,'LED Headlamp Learn more by visiting the image','headlamp-2','Perlengkapan outdoor kategori Headlamp yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Headlamp\"}',0,NULL,30000.00,420000.00,0,NULL,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(38,9,'Headlamp Series #3','headlamp-3','Perlengkapan outdoor kategori Headlamp yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Headlamp\"}',0,NULL,20000.00,320000.00,0,NULL,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(39,9,'Rechargeable LED Cap Mining Lamp for Hard Hat Helmet, Wate','headlamp-4','Perlengkapan outdoor kategori Headlamp yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Headlamp\"}',0,NULL,25000.00,370000.00,0,NULL,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(40,9,'USB Rechargeable LED Headlamp Headlight Lamp Torch Flashli','headlamp-5','Perlengkapan outdoor kategori Headlamp yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Headlamp\"}',0,NULL,30000.00,420000.00,0,NULL,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(41,10,'Adventurer Mens Waterproof Boots','hiking-shoes-1','Perlengkapan outdoor kategori Hiking Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hiking Shoes\"}',0,NULL,55000.00,1230000.00,1,NULL,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(42,10,'Aigle Altavio Mid high Gore-Tex Boots hiking, trail, walki','hiking-shoes-2','Perlengkapan outdoor kategori Hiking Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hiking Shoes\"}',0,NULL,60000.00,1280000.00,0,NULL,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(43,10,'BORCEGO BREITHORN MARRON - 41 MARRON','hiking-shoes-3','Perlengkapan outdoor kategori Hiking Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hiking Shoes\"}',0,NULL,50000.00,1180000.00,0,NULL,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(44,10,'grisport brown crusader wide fit walking boots','hiking-shoes-4','Perlengkapan outdoor kategori Hiking Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hiking Shoes\"}',0,NULL,55000.00,1230000.00,0,NULL,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(45,10,'KEEN Herren Targhee 4 Mid Height Durable Comfortable Water','hiking-shoes-5','Perlengkapan outdoor kategori Hiking Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hiking Shoes\"}',0,NULL,60000.00,1280000.00,0,NULL,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(46,10,'Men\'s Headout Waterproof Hiking Boot Black Olive Fossil Or','hiking-shoes-6','Perlengkapan outdoor kategori Hiking Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hiking Shoes\"}',0,NULL,50000.00,1180000.00,0,NULL,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(47,10,'Men\'s Targhee II Mid Hiking Boots Olive','hiking-shoes-7','Perlengkapan outdoor kategori Hiking Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hiking Shoes\"}',0,NULL,55000.00,1230000.00,0,NULL,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(48,10,'Mountain Warehouse Brown Mens Rapid Waterproof Boots 13 EU','hiking-shoes-8','Perlengkapan outdoor kategori Hiking Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hiking Shoes\"}',0,NULL,60000.00,1280000.00,0,NULL,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(49,10,'NORTIV 8 Men\'s Ankle High Waterproof Boots Hiking Boots Me','hiking-shoes-9','Perlengkapan outdoor kategori Hiking Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hiking Shoes\"}',0,NULL,50000.00,1180000.00,0,NULL,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(50,10,'Snowdon Mens Vegan Waterproof Hiking Boots Mountain Wareho','hiking-shoes-10','Perlengkapan outdoor kategori Hiking Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Hiking Shoes\"}',0,NULL,55000.00,1230000.00,0,NULL,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(51,11,'66 North Dyngja Shell Jacket','jacket-1','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,50000.00,830000.00,1,NULL,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(52,11,'A Great Raincoat Makes Bad Weather Look Good','jacket-2','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,55000.00,880000.00,0,NULL,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(53,11,'Alle Beitr ge Instagram','jacket-3','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,45000.00,780000.00,0,NULL,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(54,11,'AURION Premium Hard Shell Jacket 3-Layer Waterproof Outdoo','jacket-4','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,50000.00,830000.00,0,NULL,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(55,11,'Keb GTX Jacket Women\'s','jacket-5','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,55000.00,880000.00,0,NULL,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(56,11,'make a ray! 76 ALL WEATHER-TEX MEN','jacket-6','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,45000.00,780000.00,0,NULL,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(57,11,'Men\'s Lightweight Windbreaker Jacket with Hood, Zip Pocket','jacket-7','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,50000.00,830000.00,0,NULL,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(58,11,'Men\'s Stormbird Waterproof Jacket - S Olive','jacket-8','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,55000.00,880000.00,0,NULL,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(59,11,'Patagonia Mens size XL Extra Large Army Green H2NO Torrent','jacket-9','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,45000.00,780000.00,0,NULL,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(60,11,'Patagonia Torrentshell 3L Jacket - Dark Walnut - S Brown','jacket-10','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,50000.00,830000.00,0,NULL,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(61,11,'thisisneverthat x GORETEX 2L Wet Weather Jacket Brown','jacket-11','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,55000.00,880000.00,0,NULL,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(62,11,'Veste Homme recycl e de randonn e TETRAS','jacket-12','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,45000.00,780000.00,0,NULL,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(63,11,'Waterproof Jacket','jacket-13','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,50000.00,830000.00,0,NULL,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(64,11,'Jacket Series #14','jacket-14','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,55000.00,880000.00,0,NULL,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(65,11,'Jacket Series #15','jacket-15','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,45000.00,780000.00,0,NULL,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(66,11,'! 6 LEON Web','jacket-16','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,50000.00,830000.00,0,NULL,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(67,11,'Jacket Series #17','jacket-17','Perlengkapan outdoor kategori Jacket yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Jacket\"}',0,NULL,55000.00,880000.00,0,NULL,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(68,12,'Sleeping Bag Series #1','sleeping-bag-1','Perlengkapan outdoor kategori Sleeping Bag yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Sleeping Bag\"}',0,NULL,40000.00,470000.00,0,NULL,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(69,12,'195 85 cm Snugpak bivvi Bag, Sleeping Bag Cover, Portable','sleeping-bag-2','Perlengkapan outdoor kategori Sleeping Bag yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Sleeping Bag\"}',0,NULL,45000.00,520000.00,0,NULL,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(70,12,'Sleeping Bag Series #3','sleeping-bag-3','Perlengkapan outdoor kategori Sleeping Bag yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Sleeping Bag\"}',0,NULL,35000.00,420000.00,0,NULL,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(71,12,'Sleeping Bag Series #4','sleeping-bag-4','Perlengkapan outdoor kategori Sleeping Bag yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Sleeping Bag\"}',0,NULL,40000.00,470000.00,0,NULL,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(72,12,'Lightweight Sleeping Bag Compact 4-Season Gear for Hiking','sleeping-bag-5','Perlengkapan outdoor kategori Sleeping Bag yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Sleeping Bag\"}',0,NULL,45000.00,520000.00,0,NULL,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(73,13,'Stove Portable Series #1','stove-portable-1','Perlengkapan outdoor kategori Stove Portable yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Stove Portable\"}',0,NULL,33000.00,340000.00,0,NULL,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(74,13,'Stove Portable Series #2','stove-portable-2','Perlengkapan outdoor kategori Stove Portable yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Stove Portable\"}',0,NULL,38000.00,390000.00,0,NULL,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(75,13,'Stove Portable Series #3','stove-portable-3','Perlengkapan outdoor kategori Stove Portable yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Stove Portable\"}',0,NULL,28000.00,290000.00,0,NULL,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(76,13,'chinacoal03 Portable gas stove outdoor picnic','stove-portable-4','Perlengkapan outdoor kategori Stove Portable yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Stove Portable\"}',0,NULL,33000.00,340000.00,0,NULL,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(77,13,'Coleman Triton 2-Burner Propane Camping Stove, Portable Ca','stove-portable-5','Perlengkapan outdoor kategori Stove Portable yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Stove Portable\"}',0,NULL,38000.00,390000.00,0,NULL,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(78,13,'Foldable cassette gas stove portable stove outdoor camping','stove-portable-6','Perlengkapan outdoor kategori Stove Portable yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Stove Portable\"}',0,NULL,28000.00,290000.00,0,NULL,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(79,13,'MSR Dragonfly Stove','stove-portable-7','Perlengkapan outdoor kategori Stove Portable yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Stove Portable\"}',0,NULL,33000.00,340000.00,0,NULL,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(80,13,'Outdoor Mini Square Portable Folding Gas Stove Ultra-Light','stove-portable-8','Perlengkapan outdoor kategori Stove Portable yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Stove Portable\"}',0,NULL,38000.00,390000.00,0,NULL,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(81,13,'Single Burner Camping Stove','stove-portable-9','Perlengkapan outdoor kategori Stove Portable yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Stove Portable\"}',0,NULL,28000.00,290000.00,0,NULL,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(82,13,'The Best Portable Stoves and Burners for Cooking On the Go','stove-portable-10','Perlengkapan outdoor kategori Stove Portable yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Stove Portable\"}',0,NULL,33000.00,340000.00,0,NULL,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(83,1,'Tenda Series #1','tenda-1','Perlengkapan outdoor kategori Tenda yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tenda\"}',0,NULL,80000.00,1200000.00,1,NULL,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(84,1,'Tenda Series #2','tenda-2','Perlengkapan outdoor kategori Tenda yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tenda\"}',0,NULL,85000.00,1250000.00,0,NULL,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(85,1,'Tenda Series #3','tenda-3','Perlengkapan outdoor kategori Tenda yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tenda\"}',0,NULL,75000.00,1150000.00,0,NULL,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(86,1,'Cabela\'s','tenda-4','Perlengkapan outdoor kategori Tenda yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tenda\"}',0,NULL,80000.00,1200000.00,0,NULL,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(87,1,'Camping Hot Tent, 2 Persons Cabin Tent with Stove Jack & P','tenda-5','Perlengkapan outdoor kategori Tenda yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tenda\"}',0,NULL,85000.00,1250000.00,0,NULL,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(88,1,'OHS 2 Person Tent - Black','tenda-6','Perlengkapan outdoor kategori Tenda yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tenda\"}',0,NULL,75000.00,1150000.00,0,NULL,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(89,1,'SNOW PEAK Tuga Inner Mat & Floor Mat Set - Inner mat & flo','tenda-7','Perlengkapan outdoor kategori Tenda yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tenda\"}',0,NULL,80000.00,1200000.00,0,NULL,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(90,1,'Top 8 Solar-Powered Gadgets for Your Bug Out Kit','tenda-8','Perlengkapan outdoor kategori Tenda yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tenda\"}',0,NULL,85000.00,1250000.00,0,NULL,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(91,14,'Tracking Pole Series #1','tracking-pole-1','Perlengkapan outdoor kategori Tracking Pole yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tracking Pole\"}',0,NULL,30000.00,360000.00,0,NULL,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(92,14,'Hammers HP5 Anti-Shock Hiking Pole with Compass','tracking-pole-2','Perlengkapan outdoor kategori Tracking Pole yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tracking Pole\"}',0,NULL,35000.00,410000.00,0,NULL,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(93,14,'Pair of Trekrite Antishock Hiking Sticks Walking Poles - B','tracking-pole-3','Perlengkapan outdoor kategori Tracking Pole yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tracking Pole\"}',0,NULL,25000.00,310000.00,0,NULL,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(94,14,'Powrx Attrac Nordic Walking Poles Aluminium Hiking Sticks','tracking-pole-4','Perlengkapan outdoor kategori Tracking Pole yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tracking Pole\"}',0,NULL,30000.00,360000.00,0,NULL,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(95,14,'Season Adjustable Ski Poles','tracking-pole-5','Perlengkapan outdoor kategori Tracking Pole yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tracking Pole\"}',0,NULL,35000.00,410000.00,0,NULL,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(96,14,'The Best Trekking Poles for Backpackers','tracking-pole-6','Perlengkapan outdoor kategori Tracking Pole yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tracking Pole\"}',0,NULL,25000.00,310000.00,0,NULL,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(97,14,'Unisex Carbon Fibre Trekking Poles - 2 Pack Black','tracking-pole-7','Perlengkapan outdoor kategori Tracking Pole yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tracking Pole\"}',0,NULL,30000.00,360000.00,0,NULL,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(98,15,'Domin el terreno Las Salomon Speedcross 6 W','trail-run-shoes-1','Perlengkapan outdoor kategori Trail Run Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Trail Run Shoes\"}',0,NULL,50000.00,1300000.00,0,NULL,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(99,15,'Feels like heaven Runs like hell','trail-run-shoes-2','Perlengkapan outdoor kategori Trail Run Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Trail Run Shoes\"}',0,NULL,55000.00,1350000.00,0,NULL,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(100,15,'grip the walk with style','trail-run-shoes-3','Perlengkapan outdoor kategori Trail Run Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Trail Run Shoes\"}',0,NULL,45000.00,1250000.00,0,NULL,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(101,15,'Men s Luxury Leather Hiking Sneakers with Rugged Sole Grey','trail-run-shoes-4','Perlengkapan outdoor kategori Trail Run Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Trail Run Shoes\"}',0,NULL,50000.00,1300000.00,0,NULL,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(102,15,'Merrell Men\'s Moab 3 Hiking Shoe','trail-run-shoes-5','Perlengkapan outdoor kategori Trail Run Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Trail Run Shoes\"}',0,NULL,55000.00,1350000.00,0,NULL,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(103,15,'Mountain Warehouse Field Mens Shoes - Waterproof','trail-run-shoes-6','Perlengkapan outdoor kategori Trail Run Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Trail Run Shoes\"}',0,NULL,45000.00,1250000.00,0,NULL,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(104,15,'Salomon rebaja de 110 a 75 euros las zapatillas m s c moda','trail-run-shoes-7','Perlengkapan outdoor kategori Trail Run Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Trail Run Shoes\"}',0,NULL,50000.00,1300000.00,0,NULL,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(105,15,'The Ultimate Pacific Crest Trail Packing List for 2026 Hal','trail-run-shoes-8','Perlengkapan outdoor kategori Trail Run Shoes yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Trail Run Shoes\"}',0,NULL,55000.00,1350000.00,0,NULL,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(106,16,'Tripod Series #1','tripod-1','Perlengkapan outdoor kategori Tripod yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tripod\"}',0,NULL,30000.00,330000.00,0,NULL,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(107,16,'Tripod Series #2','tripod-2','Perlengkapan outdoor kategori Tripod yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tripod\"}',0,NULL,35000.00,380000.00,0,NULL,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(108,16,'9 acess rios para melhorar a qualidade das fotos - Carpe M','tripod-3','Perlengkapan outdoor kategori Tripod yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tripod\"}',0,NULL,25000.00,280000.00,0,NULL,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(109,16,'Mobile Tripod Stand with Selfie Stick','tripod-4','Perlengkapan outdoor kategori Tripod yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tripod\"}',0,NULL,30000.00,330000.00,0,NULL,'2026-11-23 07:50:59','2026-11-23 07:50:59'),(110,16,'Tripod Series #5','tripod-5','Perlengkapan outdoor kategori Tripod yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tripod\"}',0,NULL,35000.00,380000.00,0,NULL,'2026-11-23 07:50:59','2026-11-23 07:50:59'),(111,16,'Tripod Series #6','tripod-6','Perlengkapan outdoor kategori Tripod yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tripod\"}',0,NULL,25000.00,280000.00,0,NULL,'2026-11-23 07:50:59','2026-11-23 07:50:59'),(112,16,'ULANZI MT-44 Tripod for Smartphone & Camera Portable Vlogg','tripod-7','Perlengkapan outdoor kategori Tripod yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tripod\"}',0,NULL,30000.00,330000.00,0,NULL,'2026-11-23 07:50:59','2026-11-23 07:50:59'),(113,16,'Universal Adjustable Iron Tripod Stand With Phone Holder C','tripod-8','Perlengkapan outdoor kategori Tripod yang terkurasi, bersih, dan siap digunakan untuk kegiatan alam terbuka maupun pendakian.','GEARORA Select','both','active','{\"Kondisi\": \"Terinspeksi & Siap Pakai\", \"Kategori\": \"Tripod\"}',0,NULL,35000.00,380000.00,0,NULL,'2026-11-23 07:50:59','2026-11-23 07:50:59');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `product_variants` WRITE;
/*!40000 ALTER TABLE `product_variants` DISABLE KEYS */;
INSERT INTO `product_variants` VALUES (1,1,'Standar','DEMO-1-STD',NULL,NULL,NULL,0,1,0,'2026-11-17 05:27:39','2026-11-18 15:10:06'),(2,2,'Standar','DEMO-2-STD',NULL,NULL,NULL,0,1,0,'2026-11-17 05:27:39','2026-11-18 15:10:06'),(3,3,'Standar','DEMO-3-STD',NULL,NULL,NULL,0,1,0,'2026-11-17 05:27:39','2026-11-17 05:27:39'),(4,4,'Standar','DEMO-4-STD',NULL,NULL,425000.00,10,1,0,'2026-11-17 05:27:39','2026-11-17 05:27:39'),(5,5,'Standar','DEMO-5-STD',NULL,NULL,289000.00,10,1,0,'2026-11-17 05:27:39','2026-11-18 15:10:06'),(6,6,'Standar','GEAR-6-STD',NULL,NULL,1300000.00,8,1,0,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(7,7,'Standar','GEAR-7-STD',NULL,NULL,1350000.00,8,1,0,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(8,8,'Standar','GEAR-8-STD',NULL,NULL,1250000.00,8,1,0,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(9,9,'Standar','GEAR-9-STD',NULL,NULL,1300000.00,8,1,0,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(10,10,'Standar','GEAR-10-STD',NULL,NULL,1350000.00,8,1,0,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(11,11,'Standar','GEAR-11-STD',NULL,NULL,1250000.00,8,1,0,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(12,12,'Standar','GEAR-12-STD',NULL,NULL,1300000.00,8,1,0,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(13,13,'Standar','GEAR-13-STD',NULL,NULL,1350000.00,8,1,0,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(14,14,'Standar','GEAR-14-STD',NULL,NULL,400000.00,8,1,0,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(15,15,'Standar','GEAR-15-STD',NULL,NULL,450000.00,8,1,0,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(16,16,'Standar','GEAR-16-STD',NULL,NULL,350000.00,8,1,0,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(17,17,'Standar','GEAR-17-STD',NULL,NULL,400000.00,8,1,0,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(18,18,'Standar','GEAR-18-STD',NULL,NULL,450000.00,8,1,0,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(19,19,'Standar','GEAR-19-STD',NULL,NULL,350000.00,8,1,0,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(20,20,'Standar','GEAR-20-STD',NULL,NULL,215000.00,8,1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(21,21,'Standar','GEAR-21-STD',NULL,NULL,265000.00,8,1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(22,22,'Standar','GEAR-22-STD',NULL,NULL,165000.00,8,1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(23,23,'Standar','GEAR-23-STD',NULL,NULL,215000.00,8,1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(24,24,'Standar','GEAR-24-STD',NULL,NULL,265000.00,8,1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(25,25,'Standar','GEAR-25-STD',NULL,NULL,235000.00,8,1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(26,26,'Standar','GEAR-26-STD',NULL,NULL,285000.00,8,1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(27,27,'Standar','GEAR-27-STD',NULL,NULL,185000.00,8,1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(28,28,'Standar','GEAR-28-STD',NULL,NULL,235000.00,8,1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(29,29,'Standar','GEAR-29-STD',NULL,NULL,285000.00,8,1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(30,30,'Standar','GEAR-30-STD',NULL,NULL,185000.00,8,1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(31,31,'Standar','GEAR-31-STD',NULL,NULL,235000.00,8,1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(32,32,'Standar','GEAR-32-STD',NULL,NULL,285000.00,8,1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(33,33,'Standar','GEAR-33-STD',NULL,NULL,185000.00,8,1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(34,34,'Standar','GEAR-34-STD',NULL,NULL,235000.00,8,1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(35,35,'Standar','GEAR-35-STD',NULL,NULL,285000.00,8,1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(36,36,'Standar','GEAR-36-STD',NULL,NULL,370000.00,8,1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(37,37,'Standar','GEAR-37-STD',NULL,NULL,420000.00,8,1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(38,38,'Standar','GEAR-38-STD',NULL,NULL,320000.00,8,1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(39,39,'Standar','GEAR-39-STD',NULL,NULL,370000.00,8,1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(40,40,'Standar','GEAR-40-STD',NULL,NULL,420000.00,8,1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(41,41,'Standar','GEAR-41-STD',NULL,NULL,1230000.00,8,1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(42,42,'Standar','GEAR-42-STD',NULL,NULL,1280000.00,8,1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(43,43,'Standar','GEAR-43-STD',NULL,NULL,1180000.00,8,1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(44,44,'Standar','GEAR-44-STD',NULL,NULL,1230000.00,8,1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(45,45,'Standar','GEAR-45-STD',NULL,NULL,1280000.00,8,1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(46,46,'Standar','GEAR-46-STD',NULL,NULL,1180000.00,8,1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(47,47,'Standar','GEAR-47-STD',NULL,NULL,1230000.00,8,1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(48,48,'Standar','GEAR-48-STD',NULL,NULL,1280000.00,8,1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(49,49,'Standar','GEAR-49-STD',NULL,NULL,1180000.00,8,1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(50,50,'Standar','GEAR-50-STD',NULL,NULL,1230000.00,8,1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(51,51,'Standar','GEAR-51-STD',NULL,NULL,830000.00,8,1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(52,52,'Standar','GEAR-52-STD',NULL,NULL,880000.00,8,1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(53,53,'Standar','GEAR-53-STD',NULL,NULL,780000.00,8,1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(54,54,'Standar','GEAR-54-STD',NULL,NULL,830000.00,8,1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(55,55,'Standar','GEAR-55-STD',NULL,NULL,880000.00,8,1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(56,56,'Standar','GEAR-56-STD',NULL,NULL,780000.00,8,1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(57,57,'Standar','GEAR-57-STD',NULL,NULL,830000.00,8,1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(58,58,'Standar','GEAR-58-STD',NULL,NULL,880000.00,8,1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(59,59,'Standar','GEAR-59-STD',NULL,NULL,780000.00,8,1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(60,60,'Standar','GEAR-60-STD',NULL,NULL,830000.00,8,1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(61,61,'Standar','GEAR-61-STD',NULL,NULL,880000.00,8,1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(62,62,'Standar','GEAR-62-STD',NULL,NULL,780000.00,8,1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(63,63,'Standar','GEAR-63-STD',NULL,NULL,830000.00,8,1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(64,64,'Standar','GEAR-64-STD',NULL,NULL,880000.00,8,1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(65,65,'Standar','GEAR-65-STD',NULL,NULL,780000.00,8,1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(66,66,'Standar','GEAR-66-STD',NULL,NULL,830000.00,8,1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(67,67,'Standar','GEAR-67-STD',NULL,NULL,880000.00,8,1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(68,68,'Standar','GEAR-68-STD',NULL,NULL,470000.00,8,1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(69,69,'Standar','GEAR-69-STD',NULL,NULL,520000.00,8,1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(70,70,'Standar','GEAR-70-STD',NULL,NULL,420000.00,8,1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(71,71,'Standar','GEAR-71-STD',NULL,NULL,470000.00,8,1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(72,72,'Standar','GEAR-72-STD',NULL,NULL,520000.00,8,1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(73,73,'Standar','GEAR-73-STD',NULL,NULL,340000.00,8,1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(74,74,'Standar','GEAR-74-STD',NULL,NULL,390000.00,8,1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(75,75,'Standar','GEAR-75-STD',NULL,NULL,290000.00,8,1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(76,76,'Standar','GEAR-76-STD',NULL,NULL,340000.00,8,1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(77,77,'Standar','GEAR-77-STD',NULL,NULL,390000.00,8,1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(78,78,'Standar','GEAR-78-STD',NULL,NULL,290000.00,8,1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(79,79,'Standar','GEAR-79-STD',NULL,NULL,340000.00,8,1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(80,80,'Standar','GEAR-80-STD',NULL,NULL,390000.00,8,1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(81,81,'Standar','GEAR-81-STD',NULL,NULL,290000.00,8,1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(82,82,'Standar','GEAR-82-STD',NULL,NULL,340000.00,8,1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(83,83,'Standar','GEAR-83-STD',NULL,NULL,1200000.00,8,1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(84,84,'Standar','GEAR-84-STD',NULL,NULL,1250000.00,8,1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(85,85,'Standar','GEAR-85-STD',NULL,NULL,1150000.00,8,1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(86,86,'Standar','GEAR-86-STD',NULL,NULL,1200000.00,8,1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(87,87,'Standar','GEAR-87-STD',NULL,NULL,1250000.00,8,1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(88,88,'Standar','GEAR-88-STD',NULL,NULL,1150000.00,8,1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(89,89,'Standar','GEAR-89-STD',NULL,NULL,1200000.00,8,1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(90,90,'Standar','GEAR-90-STD',NULL,NULL,1250000.00,8,1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(91,91,'Standar','GEAR-91-STD',NULL,NULL,360000.00,8,1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(92,92,'Standar','GEAR-92-STD',NULL,NULL,410000.00,8,1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(93,93,'Standar','GEAR-93-STD',NULL,NULL,310000.00,8,1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(94,94,'Standar','GEAR-94-STD',NULL,NULL,360000.00,8,1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(95,95,'Standar','GEAR-95-STD',NULL,NULL,410000.00,8,1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(96,96,'Standar','GEAR-96-STD',NULL,NULL,310000.00,8,1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(97,97,'Standar','GEAR-97-STD',NULL,NULL,360000.00,8,1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(98,98,'Standar','GEAR-98-STD',NULL,NULL,1300000.00,8,1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(99,99,'Standar','GEAR-99-STD',NULL,NULL,1350000.00,8,1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(100,100,'Standar','GEAR-100-STD',NULL,NULL,1250000.00,8,1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(101,101,'Standar','GEAR-101-STD',NULL,NULL,1300000.00,8,1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(102,102,'Standar','GEAR-102-STD',NULL,NULL,1350000.00,8,1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(103,103,'Standar','GEAR-103-STD',NULL,NULL,1250000.00,8,1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(104,104,'Standar','GEAR-104-STD',NULL,NULL,1300000.00,8,1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(105,105,'Standar','GEAR-105-STD',NULL,NULL,1350000.00,8,1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(106,106,'Standar','GEAR-106-STD',NULL,NULL,330000.00,8,1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(107,107,'Standar','GEAR-107-STD',NULL,NULL,380000.00,8,1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(108,108,'Standar','GEAR-108-STD',NULL,NULL,280000.00,8,1,0,'2026-11-23 07:50:59','2026-11-23 07:50:59'),(109,109,'Standar','GEAR-109-STD',NULL,NULL,330000.00,8,1,0,'2026-11-23 07:50:59','2026-11-23 07:50:59'),(110,110,'Standar','GEAR-110-STD',NULL,NULL,380000.00,8,1,0,'2026-11-23 07:50:59','2026-11-23 07:50:59'),(111,111,'Standar','GEAR-111-STD',NULL,NULL,280000.00,8,1,0,'2026-11-23 07:50:59','2026-11-23 07:50:59'),(112,112,'Standar','GEAR-112-STD',NULL,NULL,330000.00,8,1,0,'2026-11-23 07:50:59','2026-11-23 07:50:59'),(113,113,'Standar','GEAR-113-STD',NULL,NULL,380000.00,8,1,0,'2026-11-23 07:50:59','2026-11-23 07:50:59');
/*!40000 ALTER TABLE `product_variants` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `product_images` WRITE;
/*!40000 ALTER TABLE `product_images` DISABLE KEYS */;
INSERT INTO `product_images` VALUES (1,6,'products/backpack-carrier/1-backpack-carrier-1.jpg','Backpack & Carrier Series #1',1,0,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(2,7,'products/backpack-carrier/2-backpack-carrier-2.jpg','Backpack & Carrier Series #2',1,0,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(3,8,'products/backpack-carrier/3-backpack-carrier-3.jpg','Amazon com Mardingtop 28L Tactical Backpacks',1,0,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(4,9,'products/backpack-carrier/4-backpack-carrier-4.jpg','Herman Yung',1,0,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(5,10,'products/backpack-carrier/5-backpack-carrier-5.jpg','Men s 50 L + 10 L Hiking Backpack, MT 900 Symbium',1,0,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(6,11,'products/backpack-carrier/6-backpack-carrier-6.jpg','Ready for your next adventure Check out this durable 50L h',1,0,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(7,12,'products/backpack-carrier/7-backpack-carrier-7.jpg','Rei Pack',1,0,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(8,13,'products/backpack-carrier/8-backpack-carrier-8.jpg','RUSH100 BACKPACK 60L',1,0,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(9,14,'products/flashlight/1-flashlight-1.jpg','GTmini Pro (Discontinued) - Lumintop',1,0,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(10,15,'products/flashlight/2-flashlight-2.jpg','MAYTHANK Lampe Torche Led Ultra Puissante USB C Rechargeab',1,0,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(11,16,'products/flashlight/3-flashlight-3.jpg','Nebo Torchy MossyOak 2K Rechargeable Pocket Flashlight (1)',1,0,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(12,17,'products/flashlight/4-flashlight-4.jpg','Suprabeam Q2 Flashlight',1,0,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(13,18,'products/flashlight/5-flashlight-5.jpg','The Ultimate Guide to Choosing the Best Tactical (1)',1,0,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(14,19,'products/flashlight/6-flashlight-6.jpg','The Ultimate Guide to Choosing the Best Tactical',1,0,'2026-11-23 07:50:55','2026-11-23 07:50:55'),(15,20,'products/gloves/1-gloves-1.jpg','Craftsman Gloves - Orange',1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(16,21,'products/gloves/2-gloves-2.jpg','Laksen Moscow Waterproof Gloves - Green Small',1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(17,22,'products/gloves/3-gloves-3.jpg','Men\'s Gloves Simons',1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(18,23,'products/gloves/4-gloves-4.jpg','Natural Wool Men\'s Gloves',1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(19,24,'products/gloves/5-gloves-5.jpg','The North Face Flashdry Running Gloves',1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(20,25,'products/hat/1-hat-1.jpg','Hat Series #1',1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(21,26,'products/hat/2-hat-2.jpg','1PC Camouflage Army Hat Men Women Baseball Cap Camo Milita',1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(22,27,'products/hat/3-hat-3.jpg','Hat Series #3',1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(23,28,'products/hat/4-hat-4.jpg','Abisko Summer Hat - dark grey XXL',1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(24,29,'products/hat/5-hat-5.jpg','Emersongear Lichtgewicht Tactische Baseballpet Ademend Sne',1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(25,30,'products/hat/6-hat-6.jpg','FURTALK Mountain Embroidery Baseball Cap Washed Denim-Styl',1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(26,31,'products/hat/7-hat-7.jpg','IDOGEAR Wide Brim Boonie Hat Sun Hat for Men Women Fishing',1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(27,32,'products/hat/8-hat-8.jpg','Soaking up the great outdoors',1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(28,33,'products/hat/9-hat-9.jpg','Unique Military Design Cotton Cap - Dark Gray One Size',1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(29,34,'products/hat/10-hat-10.jpg','Wallowa Trail Hat - Tillak',1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(30,35,'products/hat/11-hat-11.jpg','Womens High Coast Wind Cap',1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(31,36,'products/headlamp/1-headlamp-1.jpg','Coast Rechargeable Mid-Size Headlamp - 144 Black',1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(32,37,'products/headlamp/2-headlamp-2.jpg','LED Headlamp Learn more by visiting the image',1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(33,38,'products/headlamp/3-headlamp-3.jpg','Headlamp Series #3',1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(34,39,'products/headlamp/4-headlamp-4.jpg','Rechargeable LED Cap Mining Lamp for Hard Hat Helmet, Wate',1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(35,40,'products/headlamp/5-headlamp-5.jpg','USB Rechargeable LED Headlamp Headlight Lamp Torch Flashli',1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(36,41,'products/hiking-shoes/1-hiking-shoes-1.jpg','Adventurer Mens Waterproof Boots',1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(37,42,'products/hiking-shoes/2-hiking-shoes-2.jpg','Aigle Altavio Mid high Gore-Tex Boots hiking, trail, walki',1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(38,43,'products/hiking-shoes/3-hiking-shoes-3.jpg','BORCEGO BREITHORN MARRON - 41 MARRON',1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(39,44,'products/hiking-shoes/4-hiking-shoes-4.jpg','grisport brown crusader wide fit walking boots',1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(40,45,'products/hiking-shoes/5-hiking-shoes-5.jpg','KEEN Herren Targhee 4 Mid Height Durable Comfortable Water',1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(41,46,'products/hiking-shoes/6-hiking-shoes-6.jpg','Men\'s Headout Waterproof Hiking Boot Black Olive Fossil Or',1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(42,47,'products/hiking-shoes/7-hiking-shoes-7.jpg','Men\'s Targhee II Mid Hiking Boots Olive',1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(43,48,'products/hiking-shoes/8-hiking-shoes-8.jpg','Mountain Warehouse Brown Mens Rapid Waterproof Boots 13 EU',1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(44,49,'products/hiking-shoes/9-hiking-shoes-9.jpg','NORTIV 8 Men\'s Ankle High Waterproof Boots Hiking Boots Me',1,0,'2026-11-23 07:50:56','2026-11-23 07:50:56'),(45,50,'products/hiking-shoes/10-hiking-shoes-10.jpg','Snowdon Mens Vegan Waterproof Hiking Boots Mountain Wareho',1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(46,51,'products/jacket/1-jacket-1.jpg','66 North Dyngja Shell Jacket',1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(47,52,'products/jacket/2-jacket-2.jpg','A Great Raincoat Makes Bad Weather Look Good',1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(48,53,'products/jacket/3-jacket-3.jpg','Alle Beitr ge Instagram',1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(49,54,'products/jacket/4-jacket-4.jpg','AURION Premium Hard Shell Jacket 3-Layer Waterproof Outdoo',1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(50,55,'products/jacket/5-jacket-5.jpg','Keb GTX Jacket Women\'s',1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(51,56,'products/jacket/6-jacket-6.jpg','make a ray! 76 ALL WEATHER-TEX MEN',1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(52,57,'products/jacket/7-jacket-7.jpg','Men\'s Lightweight Windbreaker Jacket with Hood, Zip Pocket',1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(53,58,'products/jacket/8-jacket-8.jpg','Men\'s Stormbird Waterproof Jacket - S Olive',1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(54,59,'products/jacket/9-jacket-9.jpg','Patagonia Mens size XL Extra Large Army Green H2NO Torrent',1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(55,60,'products/jacket/10-jacket-10.jpg','Patagonia Torrentshell 3L Jacket - Dark Walnut - S Brown',1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(56,61,'products/jacket/11-jacket-11.jpg','thisisneverthat x GORETEX 2L Wet Weather Jacket Brown',1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(57,62,'products/jacket/12-jacket-12.jpg','Veste Homme recycl e de randonn e TETRAS',1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(58,63,'products/jacket/13-jacket-13.jpg','Waterproof Jacket',1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(59,64,'products/jacket/14-jacket-14.jpg','Jacket Series #14',1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(60,65,'products/jacket/15-jacket-15.jpg','Jacket Series #15',1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(61,66,'products/jacket/16-jacket-16.jpg','! 6 LEON Web',1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(62,67,'products/jacket/17-jacket-17.jpg','Jacket Series #17',1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(63,68,'products/sleeping-bag/1-sleeping-bag-1.jpg','Sleeping Bag Series #1',1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(64,69,'products/sleeping-bag/2-sleeping-bag-2.jpg','195 85 cm Snugpak bivvi Bag, Sleeping Bag Cover, Portable',1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(65,70,'products/sleeping-bag/3-sleeping-bag-3.jpg','Sleeping Bag Series #3',1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(66,71,'products/sleeping-bag/4-sleeping-bag-4.jpg','Sleeping Bag Series #4',1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(67,72,'products/sleeping-bag/5-sleeping-bag-5.jpg','Lightweight Sleeping Bag Compact 4-Season Gear for Hiking',1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(68,73,'products/stove-portable/1-stove-portable-1.jpg','Stove Portable Series #1',1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(69,74,'products/stove-portable/2-stove-portable-2.jpg','Stove Portable Series #2',1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(70,75,'products/stove-portable/3-stove-portable-3.jpg','Stove Portable Series #3',1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(71,76,'products/stove-portable/4-stove-portable-4.jpg','chinacoal03 Portable gas stove outdoor picnic',1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(72,77,'products/stove-portable/5-stove-portable-5.jpg','Coleman Triton 2-Burner Propane Camping Stove, Portable Ca',1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(73,78,'products/stove-portable/6-stove-portable-6.jpg','Foldable cassette gas stove portable stove outdoor camping',1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(74,79,'products/stove-portable/7-stove-portable-7.jpg','MSR Dragonfly Stove',1,0,'2026-11-23 07:50:57','2026-11-23 07:50:57'),(75,80,'products/stove-portable/8-stove-portable-8.jpg','Outdoor Mini Square Portable Folding Gas Stove Ultra-Light',1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(76,81,'products/stove-portable/9-stove-portable-9.jpg','Single Burner Camping Stove',1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(77,82,'products/stove-portable/10-stove-portable-10.jpg','The Best Portable Stoves and Burners for Cooking On the Go',1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(78,83,'products/tenda/1-tenda-1.jpg','Tenda Series #1',1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(79,84,'products/tenda/2-tenda-2.jpg','Tenda Series #2',1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(80,85,'products/tenda/3-tenda-3.jpg','Tenda Series #3',1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(81,86,'products/tenda/4-tenda-4.jpg','Cabela\'s',1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(82,87,'products/tenda/5-tenda-5.jpg','Camping Hot Tent, 2 Persons Cabin Tent with Stove Jack & P',1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(83,88,'products/tenda/6-tenda-6.jpg','OHS 2 Person Tent - Black',1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(84,89,'products/tenda/7-tenda-7.jpg','SNOW PEAK Tuga Inner Mat & Floor Mat Set - Inner mat & flo',1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(85,90,'products/tenda/8-tenda-8.jpg','Top 8 Solar-Powered Gadgets for Your Bug Out Kit',1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(86,91,'products/tracking-pole/1-tracking-pole-1.jpg','Tracking Pole Series #1',1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(87,92,'products/tracking-pole/2-tracking-pole-2.jpg','Hammers HP5 Anti-Shock Hiking Pole with Compass',1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(88,93,'products/tracking-pole/3-tracking-pole-3.jpg','Pair of Trekrite Antishock Hiking Sticks Walking Poles - B',1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(89,94,'products/tracking-pole/4-tracking-pole-4.jpg','Powrx Attrac Nordic Walking Poles Aluminium Hiking Sticks',1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(90,95,'products/tracking-pole/5-tracking-pole-5.jpg','Season Adjustable Ski Poles',1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(91,96,'products/tracking-pole/6-tracking-pole-6.jpg','The Best Trekking Poles for Backpackers',1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(92,97,'products/tracking-pole/7-tracking-pole-7.jpg','Unisex Carbon Fibre Trekking Poles - 2 Pack Black',1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(93,98,'products/trail-run-shoes/1-trail-run-shoes-1.jpg','Domin el terreno Las Salomon Speedcross 6 W',1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(94,99,'products/trail-run-shoes/2-trail-run-shoes-2.jpg','Feels like heaven Runs like hell',1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(95,100,'products/trail-run-shoes/3-trail-run-shoes-3.jpg','grip the walk with style',1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(96,101,'products/trail-run-shoes/4-trail-run-shoes-4.jpg','Men s Luxury Leather Hiking Sneakers with Rugged Sole Grey',1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(97,102,'products/trail-run-shoes/5-trail-run-shoes-5.jpg','Merrell Men\'s Moab 3 Hiking Shoe',1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(98,103,'products/trail-run-shoes/6-trail-run-shoes-6.jpg','Mountain Warehouse Field Mens Shoes - Waterproof',1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(99,104,'products/trail-run-shoes/7-trail-run-shoes-7.jpg','Salomon rebaja de 110 a 75 euros las zapatillas m s c moda',1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(100,105,'products/trail-run-shoes/8-trail-run-shoes-8.jpg','The Ultimate Pacific Crest Trail Packing List for 2026 Hal',1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(101,106,'products/tripod/1-tripod-1.jpg','Tripod Series #1',1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(102,107,'products/tripod/2-tripod-2.jpg','Tripod Series #2',1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(103,108,'products/tripod/3-tripod-3.jpg','9 acess rios para melhorar a qualidade das fotos - Carpe M',1,0,'2026-11-23 07:50:58','2026-11-23 07:50:58'),(104,109,'products/tripod/4-tripod-4.jpg','Mobile Tripod Stand with Selfie Stick',1,0,'2026-11-23 07:50:59','2026-11-23 07:50:59'),(105,110,'products/tripod/5-tripod-5.jpg','Tripod Series #5',1,0,'2026-11-23 07:50:59','2026-11-23 07:50:59'),(106,111,'products/tripod/6-tripod-6.jpg','Tripod Series #6',1,0,'2026-11-23 07:50:59','2026-11-23 07:50:59'),(107,112,'products/tripod/7-tripod-7.jpg','ULANZI MT-44 Tripod for Smartphone & Camera Portable Vlogg',1,0,'2026-11-23 07:50:59','2026-11-23 07:50:59'),(108,113,'products/tripod/8-tripod-8.jpg','Universal Adjustable Iron Tripod Stand With Phone Holder C',1,0,'2026-11-23 07:50:59','2026-11-23 07:50:59');
/*!40000 ALTER TABLE `product_images` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `rental_assets` WRITE;
/*!40000 ALTER TABLE `rental_assets` DISABLE KEYS */;
INSERT INTO `rental_assets` VALUES (1,1,'DEMO-1-01','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(2,1,'DEMO-1-02','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(3,1,'DEMO-1-03','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(4,1,'DEMO-1-04','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(5,2,'DEMO-2-01','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(6,2,'DEMO-2-02','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(7,2,'DEMO-2-03','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(8,3,'DEMO-3-01','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(9,3,'DEMO-3-02','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(10,3,'DEMO-3-03','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(11,3,'DEMO-3-04','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(12,4,'DEMO-4-01','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(13,4,'DEMO-4-02','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(14,4,'DEMO-4-03','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(15,4,'DEMO-4-04','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(16,4,'DEMO-4-05','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(17,5,'DEMO-5-01','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(18,5,'DEMO-5-02','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(19,5,'DEMO-5-03','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(20,5,'DEMO-5-04','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(21,5,'DEMO-5-05','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(22,5,'DEMO-5-06','good','available',NULL,'Unit demo','2026-11-17 05:27:39','2026-11-17 05:27:39'),(23,6,'GEAR-6-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(24,6,'GEAR-6-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(25,6,'GEAR-6-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(26,7,'GEAR-7-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(27,7,'GEAR-7-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(28,7,'GEAR-7-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(29,8,'GEAR-8-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(30,8,'GEAR-8-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(31,8,'GEAR-8-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(32,9,'GEAR-9-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(33,9,'GEAR-9-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(34,9,'GEAR-9-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(35,10,'GEAR-10-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(36,10,'GEAR-10-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(37,10,'GEAR-10-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(38,11,'GEAR-11-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(39,11,'GEAR-11-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(40,11,'GEAR-11-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(41,12,'GEAR-12-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(42,12,'GEAR-12-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(43,12,'GEAR-12-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(44,13,'GEAR-13-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(45,13,'GEAR-13-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(46,13,'GEAR-13-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(47,14,'GEAR-14-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(48,14,'GEAR-14-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(49,14,'GEAR-14-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(50,15,'GEAR-15-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(51,15,'GEAR-15-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(52,15,'GEAR-15-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(53,16,'GEAR-16-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(54,16,'GEAR-16-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(55,16,'GEAR-16-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(56,17,'GEAR-17-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(57,17,'GEAR-17-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(58,17,'GEAR-17-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(59,18,'GEAR-18-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(60,18,'GEAR-18-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(61,18,'GEAR-18-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(62,19,'GEAR-19-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(63,19,'GEAR-19-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(64,19,'GEAR-19-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:55','2026-11-23 07:50:55'),(65,20,'GEAR-20-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(66,20,'GEAR-20-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(67,20,'GEAR-20-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(68,21,'GEAR-21-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(69,21,'GEAR-21-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(70,21,'GEAR-21-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(71,22,'GEAR-22-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(72,22,'GEAR-22-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(73,22,'GEAR-22-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(74,23,'GEAR-23-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(75,23,'GEAR-23-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(76,23,'GEAR-23-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(77,24,'GEAR-24-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(78,24,'GEAR-24-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(79,24,'GEAR-24-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(80,25,'GEAR-25-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(81,25,'GEAR-25-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(82,25,'GEAR-25-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(83,26,'GEAR-26-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(84,26,'GEAR-26-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(85,26,'GEAR-26-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(86,27,'GEAR-27-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(87,27,'GEAR-27-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(88,27,'GEAR-27-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(89,28,'GEAR-28-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(90,28,'GEAR-28-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(91,28,'GEAR-28-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(92,29,'GEAR-29-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(93,29,'GEAR-29-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(94,29,'GEAR-29-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(95,30,'GEAR-30-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(96,30,'GEAR-30-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(97,30,'GEAR-30-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(98,31,'GEAR-31-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(99,31,'GEAR-31-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(100,31,'GEAR-31-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(101,32,'GEAR-32-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(102,32,'GEAR-32-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(103,32,'GEAR-32-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(104,33,'GEAR-33-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(105,33,'GEAR-33-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(106,33,'GEAR-33-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(107,34,'GEAR-34-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(108,34,'GEAR-34-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(109,34,'GEAR-34-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(110,35,'GEAR-35-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(111,35,'GEAR-35-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(112,35,'GEAR-35-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(113,36,'GEAR-36-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(114,36,'GEAR-36-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(115,36,'GEAR-36-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(116,37,'GEAR-37-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(117,37,'GEAR-37-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(118,37,'GEAR-37-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(119,38,'GEAR-38-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(120,38,'GEAR-38-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(121,38,'GEAR-38-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(122,39,'GEAR-39-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(123,39,'GEAR-39-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(124,39,'GEAR-39-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(125,40,'GEAR-40-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(126,40,'GEAR-40-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(127,40,'GEAR-40-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(128,41,'GEAR-41-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(129,41,'GEAR-41-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(130,41,'GEAR-41-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(131,42,'GEAR-42-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(132,42,'GEAR-42-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(133,42,'GEAR-42-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(134,43,'GEAR-43-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(135,43,'GEAR-43-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(136,43,'GEAR-43-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(137,44,'GEAR-44-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(138,44,'GEAR-44-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(139,44,'GEAR-44-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(140,45,'GEAR-45-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(141,45,'GEAR-45-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(142,45,'GEAR-45-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(143,46,'GEAR-46-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(144,46,'GEAR-46-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(145,46,'GEAR-46-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(146,47,'GEAR-47-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(147,47,'GEAR-47-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(148,47,'GEAR-47-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(149,48,'GEAR-48-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(150,48,'GEAR-48-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(151,48,'GEAR-48-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:56','2026-11-23 07:50:56'),(152,49,'GEAR-49-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(153,49,'GEAR-49-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(154,49,'GEAR-49-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(155,50,'GEAR-50-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(156,50,'GEAR-50-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(157,50,'GEAR-50-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(158,51,'GEAR-51-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(159,51,'GEAR-51-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(160,51,'GEAR-51-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(161,52,'GEAR-52-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(162,52,'GEAR-52-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(163,52,'GEAR-52-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(164,53,'GEAR-53-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(165,53,'GEAR-53-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(166,53,'GEAR-53-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(167,54,'GEAR-54-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(168,54,'GEAR-54-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(169,54,'GEAR-54-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(170,55,'GEAR-55-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(171,55,'GEAR-55-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(172,55,'GEAR-55-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(173,56,'GEAR-56-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(174,56,'GEAR-56-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(175,56,'GEAR-56-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(176,57,'GEAR-57-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(177,57,'GEAR-57-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(178,57,'GEAR-57-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(179,58,'GEAR-58-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(180,58,'GEAR-58-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(181,58,'GEAR-58-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(182,59,'GEAR-59-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(183,59,'GEAR-59-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(184,59,'GEAR-59-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(185,60,'GEAR-60-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(186,60,'GEAR-60-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(187,60,'GEAR-60-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(188,61,'GEAR-61-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(189,61,'GEAR-61-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(190,61,'GEAR-61-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(191,62,'GEAR-62-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(192,62,'GEAR-62-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(193,62,'GEAR-62-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(194,63,'GEAR-63-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(195,63,'GEAR-63-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(196,63,'GEAR-63-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(197,64,'GEAR-64-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(198,64,'GEAR-64-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(199,64,'GEAR-64-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(200,65,'GEAR-65-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(201,65,'GEAR-65-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(202,65,'GEAR-65-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(203,66,'GEAR-66-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(204,66,'GEAR-66-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(205,66,'GEAR-66-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(206,67,'GEAR-67-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(207,67,'GEAR-67-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(208,67,'GEAR-67-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(209,68,'GEAR-68-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(210,68,'GEAR-68-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(211,68,'GEAR-68-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(212,69,'GEAR-69-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(213,69,'GEAR-69-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(214,69,'GEAR-69-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(215,70,'GEAR-70-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(216,70,'GEAR-70-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(217,70,'GEAR-70-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(218,71,'GEAR-71-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(219,71,'GEAR-71-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(220,71,'GEAR-71-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(221,72,'GEAR-72-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(222,72,'GEAR-72-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(223,72,'GEAR-72-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(224,73,'GEAR-73-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(225,73,'GEAR-73-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(226,73,'GEAR-73-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(227,74,'GEAR-74-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(228,74,'GEAR-74-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(229,74,'GEAR-74-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(230,75,'GEAR-75-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(231,75,'GEAR-75-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(232,75,'GEAR-75-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(233,76,'GEAR-76-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(234,76,'GEAR-76-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(235,76,'GEAR-76-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(236,77,'GEAR-77-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(237,77,'GEAR-77-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(238,77,'GEAR-77-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(239,78,'GEAR-78-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(240,78,'GEAR-78-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(241,78,'GEAR-78-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:57','2026-11-23 07:50:57'),(242,79,'GEAR-79-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(243,79,'GEAR-79-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(244,79,'GEAR-79-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(245,80,'GEAR-80-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(246,80,'GEAR-80-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(247,80,'GEAR-80-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(248,81,'GEAR-81-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(249,81,'GEAR-81-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(250,81,'GEAR-81-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(251,82,'GEAR-82-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(252,82,'GEAR-82-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(253,82,'GEAR-82-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(254,83,'GEAR-83-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(255,83,'GEAR-83-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(256,83,'GEAR-83-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(257,84,'GEAR-84-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(258,84,'GEAR-84-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(259,84,'GEAR-84-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(260,85,'GEAR-85-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(261,85,'GEAR-85-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(262,85,'GEAR-85-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(263,86,'GEAR-86-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(264,86,'GEAR-86-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(265,86,'GEAR-86-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(266,87,'GEAR-87-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(267,87,'GEAR-87-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(268,87,'GEAR-87-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(269,88,'GEAR-88-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(270,88,'GEAR-88-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(271,88,'GEAR-88-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(272,89,'GEAR-89-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(273,89,'GEAR-89-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(274,89,'GEAR-89-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(275,90,'GEAR-90-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(276,90,'GEAR-90-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(277,90,'GEAR-90-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(278,91,'GEAR-91-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(279,91,'GEAR-91-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(280,91,'GEAR-91-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(281,92,'GEAR-92-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(282,92,'GEAR-92-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(283,92,'GEAR-92-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(284,93,'GEAR-93-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(285,93,'GEAR-93-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(286,93,'GEAR-93-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(287,94,'GEAR-94-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(288,94,'GEAR-94-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(289,94,'GEAR-94-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(290,95,'GEAR-95-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(291,95,'GEAR-95-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(292,95,'GEAR-95-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(293,96,'GEAR-96-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(294,96,'GEAR-96-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(295,96,'GEAR-96-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(296,97,'GEAR-97-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(297,97,'GEAR-97-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(298,97,'GEAR-97-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(299,98,'GEAR-98-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(300,98,'GEAR-98-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(301,98,'GEAR-98-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(302,99,'GEAR-99-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(303,99,'GEAR-99-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(304,99,'GEAR-99-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(305,100,'GEAR-100-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(306,100,'GEAR-100-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(307,100,'GEAR-100-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(308,101,'GEAR-101-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(309,101,'GEAR-101-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(310,101,'GEAR-101-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(311,102,'GEAR-102-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(312,102,'GEAR-102-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(313,102,'GEAR-102-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(314,103,'GEAR-103-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(315,103,'GEAR-103-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(316,103,'GEAR-103-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(317,104,'GEAR-104-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(318,104,'GEAR-104-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(319,104,'GEAR-104-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(320,105,'GEAR-105-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(321,105,'GEAR-105-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(322,105,'GEAR-105-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(323,106,'GEAR-106-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(324,106,'GEAR-106-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(325,106,'GEAR-106-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(326,107,'GEAR-107-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(327,107,'GEAR-107-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(328,107,'GEAR-107-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:58','2026-11-23 07:50:58'),(329,108,'GEAR-108-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:59','2026-11-23 07:50:59'),(330,108,'GEAR-108-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:59','2026-11-23 07:50:59'),(331,108,'GEAR-108-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:59','2026-11-23 07:50:59'),(332,109,'GEAR-109-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:59','2026-11-23 07:50:59'),(333,109,'GEAR-109-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:59','2026-11-23 07:50:59'),(334,109,'GEAR-109-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:59','2026-11-23 07:50:59'),(335,110,'GEAR-110-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:59','2026-11-23 07:50:59'),(336,110,'GEAR-110-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:59','2026-11-23 07:50:59'),(337,110,'GEAR-110-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:59','2026-11-23 07:50:59'),(338,111,'GEAR-111-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:59','2026-11-23 07:50:59'),(339,111,'GEAR-111-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:59','2026-11-23 07:50:59'),(340,111,'GEAR-111-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:59','2026-11-23 07:50:59'),(341,112,'GEAR-112-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:59','2026-11-23 07:50:59'),(342,112,'GEAR-112-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:59','2026-11-23 07:50:59'),(343,112,'GEAR-112-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:59','2026-11-23 07:50:59'),(344,113,'GEAR-113-01','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:59','2026-11-23 07:50:59'),(345,113,'GEAR-113-02','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:59','2026-11-23 07:50:59'),(346,113,'GEAR-113-03','good','available',NULL,'Unit siap sewa','2026-11-23 07:50:59','2026-11-23 07:50:59');
/*!40000 ALTER TABLE `rental_assets` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `guide_categories` WRITE;
/*!40000 ALTER TABLE `guide_categories` DISABLE KEYS */;
INSERT INTO `guide_categories` VALUES (1,'Dasar Camping','dasar-camping','Mulai dari memilih tenda sampai mendirikan shelter. (Demo)',1,1,'2026-11-18 15:10:06','2026-11-18 15:10:06'),(2,'Perawatan Gear','perawatan-gear','Cara merawat dan menyimpan perlengkapan. (Demo)',2,1,'2026-11-18 15:10:06','2026-11-18 15:10:06'),(3,'Keselamatan','keselamatan','Persiapan dan keselamatan di alam terbuka. (Demo)',3,1,'2026-11-18 15:10:06','2026-11-18 15:10:06');
/*!40000 ALTER TABLE `guide_categories` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `equipment_guides` WRITE;
/*!40000 ALTER TABLE `equipment_guides` DISABLE KEYS */;
INSERT INTO `equipment_guides` VALUES (1,1,'Memilih Tenda Sesuai Kondisi (Demo)','memilih-tenda-sesuai-kondisi-demo','Panduan ringkas membaca spesifikasi tenda sebelum menyewa.','# Memilih Tenda\n\nPerhatikan jumlah orang, cuaca, dan bobot.\n\n## Tips\n\n- Sesuaikan kapasitas dengan peserta\n- Cek lapisan anti air\n','markdown',NULL,'published',0,NULL,NULL,'2026-11-18 15:10:06',NULL,NULL,'2026-11-18 15:10:06','2026-11-18 15:10:06'),(2,2,'Merawat Sleeping Bag (Demo)','merawat-sleeping-bag-demo','Langkah sederhana menjaga kehangatan dan kebersihan.','# Merawat Sleeping Bag\n\nKeringkan sebelum disimpan dan hindari sinar matahari langsung.\n','markdown',NULL,'published',0,NULL,NULL,'2026-11-18 15:10:06',NULL,NULL,'2026-11-18 15:10:06','2026-11-18 15:10:06');
/*!40000 ALTER TABLE `equipment_guides` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `guide_sources` WRITE;
/*!40000 ALTER TABLE `guide_sources` DISABLE KEYS */;
/*!40000 ALTER TABLE `guide_sources` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `trip_recommendation_rules` WRITE;
/*!40000 ALTER TABLE `trip_recommendation_rules` DISABLE KEYS */;
INSERT INTO `trip_recommendation_rules` VALUES (1,'Tenda untuk camping',NULL,'camping',1,NULL,1,NULL,NULL,NULL,1,NULL,NULL,'sewa',1,0,200,'Tenda utama untuk :participants peserta selama :duration hari di :destination.',1,NULL,NULL,'2026-11-18 15:10:06','2026-11-18 15:10:06'),(2,'Perlengkapan tidur',NULL,'semua',1,NULL,1,NULL,NULL,NULL,3,NULL,NULL,'semua',1,1,100,'Satu set perlengkapan tidur per peserta (:participants orang).',1,NULL,NULL,'2026-11-18 15:10:06','2026-11-18 15:10:06');
/*!40000 ALTER TABLE `trip_recommendation_rules` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;


SET FOREIGN_KEY_CHECKS=1;

