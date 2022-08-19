-- --------------------------------------------------------
-- Host:                         localhost
-- Server version:               8.0.28 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             11.2.0.6213
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for nbes_cidb
CREATE DATABASE IF NOT EXISTS `nbes_cidb` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `nbes_cidb`;

-- Dumping structure for table nbes_cidb.categories
CREATE TABLE IF NOT EXISTS `categories` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `parent_id` int unsigned DEFAULT NULL,
  `order` int NOT NULL DEFAULT '1',
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `categories_slug_unique` (`slug`),
  KEY `categories_parent_id_foreign` (`parent_id`),
  CONSTRAINT `categories_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table nbes_cidb.categories: ~2 rows (approximately)
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` (`id`, `parent_id`, `order`, `name`, `slug`, `created_at`, `updated_at`) VALUES
	(1, NULL, 1, 'Category 1', 'category-1', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(2, NULL, 1, 'Category 2', 'category-2', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(3, NULL, 1, 'Events', 'events', '2021-09-08 04:04:42', '2021-09-08 04:04:42');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;

-- Dumping structure for table nbes_cidb.data_rows
CREATE TABLE IF NOT EXISTS `data_rows` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `data_type_id` int unsigned NOT NULL,
  `field` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `display_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `required` tinyint(1) NOT NULL DEFAULT '0',
  `browse` tinyint(1) NOT NULL DEFAULT '1',
  `read` tinyint(1) NOT NULL DEFAULT '1',
  `edit` tinyint(1) NOT NULL DEFAULT '1',
  `add` tinyint(1) NOT NULL DEFAULT '1',
  `delete` tinyint(1) NOT NULL DEFAULT '1',
  `details` text COLLATE utf8mb4_unicode_ci,
  `order` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `data_rows_data_type_id_foreign` (`data_type_id`),
  CONSTRAINT `data_rows_data_type_id_foreign` FOREIGN KEY (`data_type_id`) REFERENCES `data_types` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=74 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table nbes_cidb.data_rows: ~72 rows (approximately)
/*!40000 ALTER TABLE `data_rows` DISABLE KEYS */;
INSERT INTO `data_rows` (`id`, `data_type_id`, `field`, `type`, `display_name`, `required`, `browse`, `read`, `edit`, `add`, `delete`, `details`, `order`) VALUES
	(1, 1, 'id', 'number', 'ID', 1, 0, 0, 0, 0, 0, NULL, 1),
	(2, 1, 'name', 'text', 'Name', 1, 1, 1, 1, 1, 1, NULL, 2),
	(3, 1, 'email', 'text', 'Email', 1, 1, 1, 1, 1, 1, NULL, 3),
	(4, 1, 'password', 'password', 'Password', 1, 0, 0, 1, 1, 0, NULL, 4),
	(5, 1, 'remember_token', 'text', 'Remember Token', 0, 0, 0, 0, 0, 0, NULL, 5),
	(6, 1, 'created_at', 'timestamp', 'Created At', 0, 1, 1, 0, 0, 0, NULL, 6),
	(7, 1, 'updated_at', 'timestamp', 'Updated At', 0, 0, 0, 0, 0, 0, NULL, 7),
	(8, 1, 'avatar', 'image', 'Avatar', 0, 1, 1, 1, 1, 1, NULL, 8),
	(9, 1, 'user_belongsto_role_relationship', 'relationship', 'Role', 0, 1, 1, 1, 1, 0, '{"model":"TCG\\\\Voyager\\\\Models\\\\Role","table":"roles","type":"belongsTo","column":"role_id","key":"id","label":"display_name","pivot_table":"roles","pivot":0}', 10),
	(10, 1, 'user_belongstomany_role_relationship', 'relationship', 'voyager::seeders.data_rows.roles', 0, 1, 1, 1, 1, 0, '{"model":"TCG\\\\Voyager\\\\Models\\\\Role","table":"roles","type":"belongsToMany","column":"id","key":"id","label":"display_name","pivot_table":"user_roles","pivot":"1","taggable":"0"}', 11),
	(11, 1, 'settings', 'hidden', 'Settings', 0, 0, 0, 0, 0, 0, NULL, 12),
	(12, 2, 'id', 'number', 'ID', 1, 0, 0, 0, 0, 0, NULL, 1),
	(13, 2, 'name', 'text', 'Name', 1, 1, 1, 1, 1, 1, NULL, 2),
	(14, 2, 'created_at', 'timestamp', 'Created At', 0, 0, 0, 0, 0, 0, NULL, 3),
	(15, 2, 'updated_at', 'timestamp', 'Updated At', 0, 0, 0, 0, 0, 0, NULL, 4),
	(16, 3, 'id', 'number', 'ID', 1, 0, 0, 0, 0, 0, NULL, 1),
	(17, 3, 'name', 'text', 'Name', 1, 1, 1, 1, 1, 1, NULL, 2),
	(18, 3, 'created_at', 'timestamp', 'Created At', 0, 0, 0, 0, 0, 0, NULL, 3),
	(19, 3, 'updated_at', 'timestamp', 'Updated At', 0, 0, 0, 0, 0, 0, NULL, 4),
	(20, 3, 'display_name', 'text', 'Display Name', 1, 1, 1, 1, 1, 1, NULL, 5),
	(21, 1, 'role_id', 'text', 'Role', 1, 1, 1, 1, 1, 1, NULL, 9),
	(22, 4, 'id', 'number', 'ID', 1, 0, 0, 0, 0, 0, NULL, 1),
	(23, 4, 'parent_id', 'select_dropdown', 'Parent', 0, 0, 1, 1, 1, 1, '{"default":"","null":"","options":{"":"-- None --"},"relationship":{"key":"id","label":"name"}}', 2),
	(24, 4, 'order', 'text', 'Order', 1, 1, 1, 1, 1, 1, '{"default":1}', 3),
	(25, 4, 'name', 'text', 'Name', 1, 1, 1, 1, 1, 1, NULL, 4),
	(26, 4, 'slug', 'text', 'Slug', 1, 1, 1, 1, 1, 1, '{"slugify":{"origin":"name"}}', 5),
	(27, 4, 'created_at', 'timestamp', 'Created At', 0, 0, 1, 0, 0, 0, NULL, 6),
	(28, 4, 'updated_at', 'timestamp', 'Updated At', 0, 0, 0, 0, 0, 0, NULL, 7),
	(29, 5, 'id', 'number', 'ID', 1, 0, 0, 0, 0, 0, '{}', 1),
	(30, 5, 'author_id', 'text', 'Author', 1, 0, 1, 1, 0, 1, '{}', 2),
	(31, 5, 'category_id', 'text', 'Category', 0, 0, 1, 1, 1, 0, '{}', 3),
	(32, 5, 'title', 'text', 'Title', 1, 1, 1, 1, 1, 1, '{}', 4),
	(33, 5, 'excerpt', 'text_area', 'Excerpt', 0, 0, 1, 1, 1, 1, '{}', 5),
	(34, 5, 'body', 'rich_text_box', 'Body', 1, 0, 1, 1, 1, 1, '{}', 6),
	(35, 5, 'image', 'image', 'Post Image', 0, 1, 1, 1, 1, 1, '{"resize":{"width":"1000","height":"null"},"quality":"100%","upsize":true,"thumbnails":[{"name":"medium","scale":"50%"},{"name":"small","scale":"25%"},{"name":"cropped","crop":{"width":"300","height":"250"}}]}', 7),
	(36, 5, 'slug', 'text', 'Slug', 1, 0, 1, 1, 1, 1, '{"slugify":{"origin":"title","forceUpdate":true},"validation":{"rule":"unique:posts,slug"}}', 8),
	(37, 5, 'meta_description', 'text_area', 'Meta Description', 0, 0, 1, 1, 1, 1, '{}', 9),
	(38, 5, 'meta_keywords', 'text_area', 'Meta Keywords', 0, 0, 1, 1, 1, 1, '{}', 10),
	(39, 5, 'status', 'select_dropdown', 'Status', 1, 1, 1, 1, 1, 1, '{"default":"DRAFT","options":{"PUBLISHED":"published","DRAFT":"draft","PENDING":"pending"}}', 11),
	(40, 5, 'created_at', 'timestamp', 'Created At', 0, 1, 1, 0, 0, 0, '{}', 12),
	(41, 5, 'updated_at', 'timestamp', 'Updated At', 0, 0, 0, 0, 0, 0, '{}', 13),
	(42, 5, 'seo_title', 'text', 'SEO Title', 0, 1, 1, 1, 1, 1, '{}', 14),
	(43, 5, 'featured', 'checkbox', 'Featured', 1, 1, 1, 1, 1, 1, '{}', 15),
	(44, 6, 'id', 'number', 'ID', 1, 0, 0, 0, 0, 0, NULL, 1),
	(45, 6, 'author_id', 'text', 'Author', 1, 0, 0, 0, 0, 0, NULL, 2),
	(46, 6, 'title', 'text', 'Title', 1, 1, 1, 1, 1, 1, NULL, 3),
	(47, 6, 'excerpt', 'text_area', 'Excerpt', 1, 0, 1, 1, 1, 1, NULL, 4),
	(48, 6, 'body', 'rich_text_box', 'Body', 1, 0, 1, 1, 1, 1, NULL, 5),
	(49, 6, 'slug', 'text', 'Slug', 1, 0, 1, 1, 1, 1, '{"slugify":{"origin":"title"},"validation":{"rule":"unique:pages,slug"}}', 6),
	(50, 6, 'meta_description', 'text', 'Meta Description', 1, 0, 1, 1, 1, 1, NULL, 7),
	(51, 6, 'meta_keywords', 'text', 'Meta Keywords', 1, 0, 1, 1, 1, 1, NULL, 8),
	(52, 6, 'status', 'select_dropdown', 'Status', 1, 1, 1, 1, 1, 1, '{"default":"INACTIVE","options":{"INACTIVE":"INACTIVE","ACTIVE":"ACTIVE"}}', 9),
	(53, 6, 'created_at', 'timestamp', 'Created At', 1, 1, 1, 0, 0, 0, NULL, 10),
	(54, 6, 'updated_at', 'timestamp', 'Updated At', 1, 0, 0, 0, 0, 0, NULL, 11),
	(55, 6, 'image', 'image', 'Page Image', 0, 1, 1, 1, 1, 1, NULL, 12),
	(56, 7, 'id', 'text', 'Id', 1, 0, 0, 0, 0, 0, '{}', 1),
	(57, 7, 'title', 'text', 'Title', 0, 1, 1, 1, 1, 1, '{}', 2),
	(58, 7, 'image', 'multiple_images', 'Image', 0, 1, 1, 1, 1, 1, '{}', 3),
	(59, 7, 'description_1', 'text', 'Description 1', 0, 1, 1, 1, 1, 1, '{}', 4),
	(60, 7, 'description_2', 'text', 'Description 2', 0, 1, 1, 1, 1, 1, '{}', 5),
	(61, 7, 'description_3', 'text', 'Description 3', 0, 1, 1, 1, 1, 1, '{}', 6),
	(62, 7, 'event_start', 'text', 'Event Start', 0, 1, 1, 1, 1, 1, '{}', 7),
	(63, 7, 'event_end', 'text', 'Event End', 0, 1, 1, 1, 1, 1, '{}', 8),
	(64, 7, 'deleted_at', 'timestamp', 'Deleted At', 0, 1, 1, 0, 0, 0, '{}', 9),
	(65, 7, 'created_at', 'timestamp', 'Created At', 0, 1, 1, 0, 0, 0, '{}', 10),
	(66, 7, 'updated_at', 'timestamp', 'Updated At', 0, 0, 0, 0, 0, 0, '{}', 11),
	(67, 7, 'orderId', 'text', 'Order', 0, 1, 1, 1, 1, 1, '{}', 12),
	(69, 7, 'event_belongsto_post_relationship', 'relationship', 'posts', 0, 1, 1, 1, 1, 1, '{"model":"App\\\\Models\\\\Posts","table":"posts","type":"belongsTo","column":"posts_id","key":"id","label":"title","pivot_table":"categories","pivot":"0","taggable":"0"}', 14),
	(70, 5, 'Description_1', 'text', 'Description 1', 0, 1, 1, 1, 1, 1, '{}', 16),
	(71, 5, 'Description_2', 'text', 'Description 2', 0, 1, 1, 1, 1, 1, '{}', 17),
	(72, 5, 'Description_3', 'text', 'Description 3', 0, 1, 1, 1, 1, 1, '{}', 18),
	(73, 7, 'posts_id', 'text', 'Posts Id', 0, 1, 1, 1, 1, 1, '{}', 13);
/*!40000 ALTER TABLE `data_rows` ENABLE KEYS */;

-- Dumping structure for table nbes_cidb.data_types
CREATE TABLE IF NOT EXISTS `data_types` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `display_name_singular` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `display_name_plural` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `model_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `policy_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `controller` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `generate_permissions` tinyint(1) NOT NULL DEFAULT '0',
  `server_side` tinyint NOT NULL DEFAULT '0',
  `details` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `data_types_name_unique` (`name`),
  UNIQUE KEY `data_types_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table nbes_cidb.data_types: ~6 rows (approximately)
/*!40000 ALTER TABLE `data_types` DISABLE KEYS */;
INSERT INTO `data_types` (`id`, `name`, `slug`, `display_name_singular`, `display_name_plural`, `icon`, `model_name`, `policy_name`, `controller`, `description`, `generate_permissions`, `server_side`, `details`, `created_at`, `updated_at`) VALUES
	(1, 'users', 'users', 'User', 'Users', 'voyager-person', 'TCG\\Voyager\\Models\\User', 'TCG\\Voyager\\Policies\\UserPolicy', 'TCG\\Voyager\\Http\\Controllers\\VoyagerUserController', '', 1, 0, NULL, '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(2, 'menus', 'menus', 'Menu', 'Menus', 'voyager-list', 'TCG\\Voyager\\Models\\Menu', NULL, '', '', 1, 0, NULL, '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(3, 'roles', 'roles', 'Role', 'Roles', 'voyager-lock', 'TCG\\Voyager\\Models\\Role', NULL, 'TCG\\Voyager\\Http\\Controllers\\VoyagerRoleController', '', 1, 0, NULL, '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(4, 'categories', 'categories', 'Category', 'Categories', 'voyager-categories', 'TCG\\Voyager\\Models\\Category', NULL, '', '', 1, 0, NULL, '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(5, 'posts', 'posts', 'Post', 'Posts', 'voyager-news', 'TCG\\Voyager\\Models\\Post', 'TCG\\Voyager\\Policies\\PostPolicy', NULL, NULL, 1, 0, '{"order_column":null,"order_display_column":null,"order_direction":"desc","default_search_key":null,"scope":null}', '2021-09-02 03:25:44', '2021-09-08 06:06:29'),
	(6, 'pages', 'pages', 'Page', 'Pages', 'voyager-file-text', 'TCG\\Voyager\\Models\\Page', NULL, '', '', 1, 0, NULL, '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(7, 'event', 'event', 'Event', 'Events', NULL, 'App\\Event', NULL, NULL, NULL, 1, 0, '{"order_column":"id","order_display_column":"id","order_direction":"asc","default_search_key":null,"scope":null}', '2021-09-08 04:32:09', '2021-09-08 06:25:30');
/*!40000 ALTER TABLE `data_types` ENABLE KEYS */;

-- Dumping structure for table nbes_cidb.event
CREATE TABLE IF NOT EXISTS `event` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description_1` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description_2` int DEFAULT NULL,
  `description_3` int DEFAULT NULL,
  `event_start` date DEFAULT NULL,
  `event_end` date DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `orderId` int DEFAULT NULL,
  `posts_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table nbes_cidb.event: ~7 rows (approximately)
/*!40000 ALTER TABLE `event` DISABLE KEYS */;
INSERT INTO `event` (`id`, `title`, `image`, `description_1`, `description_2`, `description_3`, `event_start`, `event_end`, `deleted_at`, `created_at`, `updated_at`, `orderId`, `posts_id`) VALUES
	(1, 'Latihan PBT (1 & 2 Julai 2019)', '["event\\\\September2021\\\\gpuvJzPUowou9Y9rE8aI.jpg","event\\\\September2021\\\\vTqNtHMKeUxUv1vwn0eF.jpg"]', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-08 06:14:05', '2021-09-08 06:27:13', NULL, 1),
	(2, 'Projek Perintis (15 Julai 2019)', '["event\\\\September2021\\\\a2IqPyjTqx6oxiBrFIWr.jpg"]', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-08 07:28:25', '2021-09-08 07:28:25', NULL, 1),
	(3, 'Mesyuarat Post Mortem Projek Perintis (16 Julai 2019)', '["event\\\\September2021\\\\LtptncU8R1rY7749SMdm.jpg"]', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-08 07:41:15', '2021-09-08 07:41:15', NULL, 1),
	(4, 'Latihan PSP (14 Nov. 2019)', '["event\\\\September2021\\\\hjx5xqsTqXLrxMVDaKGZ.jpg"]', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-08 07:47:51', '2021-09-08 07:47:51', NULL, 2),
	(5, 'Latihan PBT (19. Nov. 2019)', '["event\\\\September2021\\\\HrmCDeNYYaY5cX1zPQdN.jpg"]', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-08 07:52:04', '2021-09-08 07:52:04', NULL, 2),
	(6, 'Projek Perintis (20 Nov. 2019)', '["event\\\\September2021\\\\t2XO15HofOq7MPJ6KhEC.jpg"]', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-08 07:52:52', '2021-09-08 07:52:52', NULL, 2),
	(7, 'Mesyuarat Post Mortem (21 Nov. 2019)', '["event\\\\September2021\\\\PwcpJQBqCMmr7SXt1Bb6.jpg"]', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-08 07:53:36', '2021-09-08 07:53:36', NULL, 2);
/*!40000 ALTER TABLE `event` ENABLE KEYS */;

-- Dumping structure for table nbes_cidb.failed_jobs
CREATE TABLE IF NOT EXISTS `failed_jobs` (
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

-- Dumping data for table nbes_cidb.failed_jobs: ~0 rows (approximately)
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;

-- Dumping structure for table nbes_cidb.menus
CREATE TABLE IF NOT EXISTS `menus` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `menus_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table nbes_cidb.menus: ~2 rows (approximately)
/*!40000 ALTER TABLE `menus` DISABLE KEYS */;
INSERT INTO `menus` (`id`, `name`, `created_at`, `updated_at`) VALUES
	(1, 'admin', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(2, 'Portal', '2021-09-02 03:54:53', '2021-09-02 03:54:53');
/*!40000 ALTER TABLE `menus` ENABLE KEYS */;

-- Dumping structure for table nbes_cidb.menu_items
CREATE TABLE IF NOT EXISTS `menu_items` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `menu_id` int unsigned DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `target` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '_self',
  `icon_class` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_id` int DEFAULT NULL,
  `order` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `route` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parameters` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  KEY `menu_items_menu_id_foreign` (`menu_id`),
  CONSTRAINT `menu_items_menu_id_foreign` FOREIGN KEY (`menu_id`) REFERENCES `menus` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table nbes_cidb.menu_items: ~23 rows (approximately)
/*!40000 ALTER TABLE `menu_items` DISABLE KEYS */;
INSERT INTO `menu_items` (`id`, `menu_id`, `title`, `url`, `target`, `icon_class`, `color`, `parent_id`, `order`, `created_at`, `updated_at`, `route`, `parameters`) VALUES
	(1, 1, 'Dashboard', '', '_self', 'voyager-boat', NULL, NULL, 1, '2021-09-02 03:25:44', '2021-09-02 03:25:44', 'voyager.dashboard', NULL),
	(2, 1, 'Media', '', '_self', 'voyager-images', NULL, NULL, 4, '2021-09-02 03:25:44', '2021-09-08 05:57:55', 'voyager.media.index', NULL),
	(3, 1, 'Users', '', '_self', 'voyager-person', NULL, NULL, 3, '2021-09-02 03:25:44', '2021-09-02 03:25:44', 'voyager.users.index', NULL),
	(4, 1, 'Roles', '', '_self', 'voyager-lock', NULL, NULL, 2, '2021-09-02 03:25:44', '2021-09-02 03:25:44', 'voyager.roles.index', NULL),
	(5, 1, 'Tools', '', '_self', 'voyager-tools', NULL, NULL, 9, '2021-09-02 03:25:44', '2021-09-02 03:25:44', NULL, NULL),
	(6, 1, 'Menu Builder', '', '_self', 'voyager-list', NULL, 5, 1, '2021-09-02 03:25:44', '2021-09-08 05:57:55', 'voyager.menus.index', NULL),
	(7, 1, 'Database', '', '_self', 'voyager-data', NULL, 5, 2, '2021-09-02 03:25:44', '2021-09-08 05:57:55', 'voyager.database.index', NULL),
	(8, 1, 'Compass', '', '_self', 'voyager-compass', NULL, 5, 3, '2021-09-02 03:25:44', '2021-09-08 05:57:55', 'voyager.compass.index', NULL),
	(9, 1, 'BREAD', '', '_self', 'voyager-bread', NULL, 5, 4, '2021-09-02 03:25:44', '2021-09-08 05:57:55', 'voyager.bread.index', NULL),
	(10, 1, 'Settings', '', '_self', 'voyager-settings', NULL, NULL, 10, '2021-09-02 03:25:44', '2021-09-08 05:57:55', 'voyager.settings.index', NULL),
	(11, 1, 'Categories', '', '_self', 'voyager-categories', NULL, NULL, 8, '2021-09-02 03:25:44', '2021-09-02 03:25:44', 'voyager.categories.index', NULL),
	(12, 1, 'Posts', '', '_self', 'voyager-news', NULL, NULL, 5, '2021-09-02 03:25:44', '2021-09-08 05:57:55', 'voyager.posts.index', NULL),
	(13, 1, 'Pages', '', '_self', 'voyager-file-text', NULL, NULL, 7, '2021-09-02 03:25:44', '2021-09-02 03:25:44', 'voyager.pages.index', NULL),
	(14, 1, 'Themes', '/admin/themes', '_self', 'voyager-paint-bucket', NULL, NULL, 11, '2021-09-02 03:36:40', '2021-09-08 05:57:55', NULL, NULL),
	(15, 2, 'Home', '', '_self', NULL, '#000000', NULL, 1, '2021-09-02 03:55:41', '2021-09-02 03:57:36', NULL, ''),
	(17, 2, 'Events', 'portal/events', '_self', NULL, '#000000', NULL, 3, '2021-09-02 03:56:34', '2021-09-09 03:30:23', NULL, ''),
	(19, 2, 'FAQ', 'portal/faq', '_self', NULL, '#000000', NULL, 4, '2021-09-02 03:57:05', '2021-09-09 03:30:10', NULL, ''),
	(20, 2, 'Subscribe', '', '_self', NULL, '#000000', NULL, 5, '2021-09-02 03:57:15', '2021-09-06 02:03:28', NULL, ''),
	(21, 2, 'Contact Us', '', '_self', NULL, '#000000', NULL, 6, '2021-09-02 03:57:31', '2021-09-06 02:03:28', NULL, ''),
	(22, 2, 'PJC', '', '_self', NULL, '#000000', 16, 1, '2021-09-02 03:58:04', '2021-09-03 02:05:55', NULL, ''),
	(23, 2, 'MBPJ', '', '_self', NULL, '#000000', 16, 2, '2021-09-02 03:58:29', '2021-09-03 02:06:01', NULL, ''),
	(24, 2, 'MPK', '', '_self', NULL, '#000000', 16, 3, '2021-09-02 03:58:47', '2021-09-03 02:06:03', NULL, ''),
	(25, 2, 'About Us', 'portal/page/about-us', '_self', NULL, '#000000', NULL, 7, '2021-09-03 08:14:10', '2021-09-06 08:43:45', NULL, ''),
	(26, 2, 'Research', 'portal/page/nbes-research', '_self', NULL, '#000000', NULL, 2, '2021-09-06 02:03:22', '2021-09-07 03:47:56', NULL, ''),
	(27, 1, 'Events', '', '_self', 'voyager-megaphone', '#000000', NULL, 6, '2021-09-08 04:32:09', '2021-09-08 05:57:55', 'voyager.event.index', 'null');
/*!40000 ALTER TABLE `menu_items` ENABLE KEYS */;

-- Dumping structure for table nbes_cidb.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table nbes_cidb.migrations: ~28 rows (approximately)
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '2014_10_12_000000_create_users_table', 1),
	(2, '2014_10_12_100000_create_password_resets_table', 1),
	(3, '2019_08_19_000000_create_failed_jobs_table', 1),
	(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
	(5, '2016_01_01_000000_add_voyager_user_fields', 2),
	(6, '2016_01_01_000000_create_data_types_table', 2),
	(7, '2016_05_19_173453_create_menu_table', 2),
	(8, '2016_10_21_190000_create_roles_table', 2),
	(9, '2016_10_21_190000_create_settings_table', 2),
	(10, '2016_11_30_135954_create_permission_table', 2),
	(11, '2016_11_30_141208_create_permission_role_table', 2),
	(12, '2016_12_26_201236_data_types__add__server_side', 2),
	(13, '2017_01_13_000000_add_route_to_menu_items_table', 2),
	(14, '2017_01_14_005015_create_translations_table', 2),
	(15, '2017_01_15_000000_make_table_name_nullable_in_permissions_table', 2),
	(16, '2017_03_06_000000_add_controller_to_data_types_table', 2),
	(17, '2017_04_21_000000_add_order_to_data_rows_table', 2),
	(18, '2017_07_05_210000_add_policyname_to_data_types_table', 2),
	(19, '2017_08_05_000000_add_group_to_settings_table', 2),
	(20, '2017_11_26_013050_add_user_role_relationship', 2),
	(21, '2017_11_26_015000_create_user_roles_table', 2),
	(22, '2018_03_11_000000_add_user_settings', 2),
	(23, '2018_03_14_000000_add_details_to_data_types_table', 2),
	(24, '2018_03_16_000000_make_settings_value_nullable', 2),
	(25, '2016_01_01_000000_create_pages_table', 3),
	(26, '2016_01_01_000000_create_posts_table', 3),
	(27, '2016_02_15_204651_create_categories_table', 3),
	(28, '2017_04_11_000000_alter_post_nullable_fields_table', 3);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;

-- Dumping structure for table nbes_cidb.pages
CREATE TABLE IF NOT EXISTS `pages` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `author_id` int NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `excerpt` text COLLATE utf8mb4_unicode_ci,
  `body` text COLLATE utf8mb4_unicode_ci,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `meta_description` text COLLATE utf8mb4_unicode_ci,
  `meta_keywords` text COLLATE utf8mb4_unicode_ci,
  `status` enum('ACTIVE','INACTIVE') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'INACTIVE',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `pages_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table nbes_cidb.pages: ~1 rows (approximately)
/*!40000 ALTER TABLE `pages` DISABLE KEYS */;
INSERT INTO `pages` (`id`, `author_id`, `title`, `excerpt`, `body`, `image`, `slug`, `meta_description`, `meta_keywords`, `status`, `created_at`, `updated_at`) VALUES
	(2, 2, 'About Us', 'NBeS is a first-in-the-world Auto Checker system for the review and approval of Building Plans at the Local Authority (PBT) approval level which involves the process of submitting and reviewing Building Plans digitally. In contrast to the conventional method that uses 2D drawing plans, 3D BIM models are used for Uniform Building By-Law (UBBL) compliance review and other related regulation', '<p style="text-align: left;">NBeS is a first-in-the-world Auto Checker system for the review and approval of Building Plans at the Local Authority (PBT) approval level which involves the process of submitting and reviewing Building Plans digitally. In contrast to the conventional method that uses 2D drawing plans, 3D BIM models are used for Uniform Building By-Law (UBBL) compliance review and other related regulations.</p>\r\n<p style="text-align: left;">The program which started in 2017 was conducted with 5 local authorities, namely, Putrajaya Corporation (PPj), Petaling Jaya City Council (MBPJ), Kangar Municipal Council (MPK), Historic Melaka City Council (MBMB) and North Kuching City Hall (DBKU). To date, the development of the system has involved 4 Purpose Groups namely Purpose Group I (Small Residential), Purpose Group III (Other Residential), Purpose Group IV (Office) and also Purpose Group V (Shop).</p>\r\n<p style="text-align: left;">In 2018, the NBeS has been expanded to take into account the requirements of UBBL for Safety and Fire Protection adopted by the Fire and Rescue Department of Malaysia (JBPM) for the purpose of automatically reviewing the approval of the Building Plan.</p>\r\n<p style="text-align: left;">This special task has been implemented and ready in December 2018. 4 pilot projects were implemented in 2019, together with PPj, MBPJ, MPK and MBMB. Overall, these four local authorities have provided positive feedback on the development of NBeS through the implementation of the pilot project. CIDB also received feedback on the proposal to add system functions to the implementation of Act 133: Roads, Drains and Buildings Act 1974 from the local authorities involved and its implementation was successfully made in 2020.</p>\r\n<p style="text-align: left;">Three more pilot projects were implemented in 2021 to simulate the usability of this system at the local authority level. The implementation of the apprenticeship project for Purpose Group IV and V (Office Buildings Shops) was implemented with DBKU and 2 local authorities that have been involved in the implementation of this system since 2017, namely PPj and MBPJ to replace 2 more city-level local authorities that could not be implemented during the project this.</p>\r\n<p style="text-align: left;">Improving BIM technology skills is very critical at this time so that the Malaysian government\'s intention to adopt the use of BIM processes in construction projects can be realized to help increase the productivity of the construction industry. Recently, the spread of the Covid-19 epidemic has triggered the practice of new norms, socially and economically. The Construction Industry is the most affected area and needs serious attention to address this critical scenario. In addition, the Malaysian construction industry is often plagued with problems such as low productivity and quality, unsatisfactory compliance with laws and regulations at construction sites, high accident rates at construction sites and also unsatisfactory site management.</p>\r\n<p style="text-align: left;">The use of the latest application systems and technologies can improve construction site management to address related issues.</p>\r\n<p style="text-align: left;">The system uses OpenBIM technology and every process is online. Several types of engines have been developed in this system to produce reports, 3D rendering for 3D display and ruleset management (UBBL, MS, UUK) for local government use. The uploaded 3D model can be displayed directly from the web browser along with the review results on the 3D model.</p>', NULL, 'about-us', 'Auto Checker system for the review and approval of Building Plans', 'NBeS', 'ACTIVE', '2021-09-03 07:24:24', '2021-09-06 02:31:10'),
	(3, 2, 'NBeS Research', 'National BIM e-Submission (NBeS) is an initiative of the Construction Industry Transformation Program (CITP) 2016-2020 in increasing the productivity of the construction industry. Through the implementation of NBeS, the Building Plan submission process can be carried out automated and online.', '<p style="text-align: left;">National BIM e-Submission (NBeS) is an initiative of the Construction Industry Transformation[1] Program (CITP) 2016-2020 in increasing the productivity of the construction industry. Through the implementation of NBeS, the Building Plan submission process can be carried out automated and online.</p>\r\n<p style="text-align: left;">In addition, the development of NBeS also aims to improve and expedite the processes and procedures involved in approving Building Plan submissions and at the same time will increase the country\'s competitiveness to attract foreign investors.</p>\r\n<p style="text-align: left;">If the integration process can be implemented with other e-pemajuan systems such as OSC 3.0 Plus Online system under the Ministry of Housing and Local Government (KPKT) or Sistem Pemantauan OSC 3.0 under Perbadanan Putrajaya (PPj) or any other local authority systems, Malaysia is one of the pioneer countries in implementing the process of digitizing the Uniform Building By Law 1984-UBBL, processing the Building Plan Approval Application and conducting the Building Plan Compliance Review process automatically and online. The NBeS prototype was developed by CIDBEC starting January 2017.</p>\r\n<p style="text-align: left;">In 2019, the usability of the NBeS system was tested through the implementation of pilot projects by four Local Authorities (PBT) namely Putrajaya Corporation (PPj), Petaling Jaya City Council (MBPJ), Kangar Municipal Council (MPK) and the Historic Melaka City Council (MBMB).</p>\r\n<p style="text-align: left;">Apart from the four local authorities involved, the research benchmarking was also carried out with the Ministry of Housing and Local Government (KPKT), Public Works Department (JKR), Malaysian Administrative Modernization and Management Planning Unit (MAMPU) and Malaysia Productivity Corporation (MPC) and Principal Submitting Person (PSP).</p>\r\n<p style="text-align: left;">Overall, all four Local Authorities have been given positive feedback on the development of NBeS through the implementation of pilot projects, with an overall evaluation score of 92 percent which is Highly Achieved.</p>\r\n<p style="text-align: left;">Simulations of the building plan approval process also show that the process of integrating NBeS into OSC 3.0 plus online can optimize 70 percent of the building plan approval period. For the purpose of National implementation and integration of NBeS and OSC 3.0 plus online, several issues and suggestions for improvement related to governance, agency readiness, user readiness, change management, communication plan, allocation and expertise have been identified and proposed.</p>', NULL, 'nbes-research', 'nbes research', 'nbes research', 'ACTIVE', '2021-09-06 02:01:30', '2021-09-06 02:26:05');
/*!40000 ALTER TABLE `pages` ENABLE KEYS */;

-- Dumping structure for table nbes_cidb.password_resets
CREATE TABLE IF NOT EXISTS `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  KEY `password_resets_email_index` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table nbes_cidb.password_resets: ~0 rows (approximately)
/*!40000 ALTER TABLE `password_resets` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_resets` ENABLE KEYS */;

-- Dumping structure for table nbes_cidb.permissions
CREATE TABLE IF NOT EXISTS `permissions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `table_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `permissions_key_index` (`key`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table nbes_cidb.permissions: ~40 rows (approximately)
/*!40000 ALTER TABLE `permissions` DISABLE KEYS */;
INSERT INTO `permissions` (`id`, `key`, `table_name`, `created_at`, `updated_at`) VALUES
	(1, 'browse_admin', NULL, '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(2, 'browse_bread', NULL, '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(3, 'browse_database', NULL, '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(4, 'browse_media', NULL, '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(5, 'browse_compass', NULL, '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(6, 'browse_menus', 'menus', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(7, 'read_menus', 'menus', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(8, 'edit_menus', 'menus', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(9, 'add_menus', 'menus', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(10, 'delete_menus', 'menus', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(11, 'browse_roles', 'roles', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(12, 'read_roles', 'roles', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(13, 'edit_roles', 'roles', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(14, 'add_roles', 'roles', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(15, 'delete_roles', 'roles', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(16, 'browse_users', 'users', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(17, 'read_users', 'users', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(18, 'edit_users', 'users', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(19, 'add_users', 'users', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(20, 'delete_users', 'users', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(21, 'browse_settings', 'settings', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(22, 'read_settings', 'settings', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(23, 'edit_settings', 'settings', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(24, 'add_settings', 'settings', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(25, 'delete_settings', 'settings', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(26, 'browse_categories', 'categories', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(27, 'read_categories', 'categories', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(28, 'edit_categories', 'categories', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(29, 'add_categories', 'categories', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(30, 'delete_categories', 'categories', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(31, 'browse_posts', 'posts', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(32, 'read_posts', 'posts', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(33, 'edit_posts', 'posts', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(34, 'add_posts', 'posts', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(35, 'delete_posts', 'posts', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(36, 'browse_pages', 'pages', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(37, 'read_pages', 'pages', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(38, 'edit_pages', 'pages', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(39, 'add_pages', 'pages', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(40, 'delete_pages', 'pages', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(41, 'browse_themes', 'admin', '2021-09-02 03:36:40', '2021-09-02 03:36:40'),
	(42, 'browse_event', 'event', '2021-09-08 04:32:09', '2021-09-08 04:32:09'),
	(43, 'read_event', 'event', '2021-09-08 04:32:09', '2021-09-08 04:32:09'),
	(44, 'edit_event', 'event', '2021-09-08 04:32:09', '2021-09-08 04:32:09'),
	(45, 'add_event', 'event', '2021-09-08 04:32:09', '2021-09-08 04:32:09'),
	(46, 'delete_event', 'event', '2021-09-08 04:32:09', '2021-09-08 04:32:09');
/*!40000 ALTER TABLE `permissions` ENABLE KEYS */;

-- Dumping structure for table nbes_cidb.permission_role
CREATE TABLE IF NOT EXISTS `permission_role` (
  `permission_id` bigint unsigned NOT NULL,
  `role_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`role_id`),
  KEY `permission_role_permission_id_index` (`permission_id`),
  KEY `permission_role_role_id_index` (`role_id`),
  CONSTRAINT `permission_role_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `permission_role_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table nbes_cidb.permission_role: ~40 rows (approximately)
/*!40000 ALTER TABLE `permission_role` DISABLE KEYS */;
INSERT INTO `permission_role` (`permission_id`, `role_id`) VALUES
	(1, 1),
	(2, 1),
	(3, 1),
	(4, 1),
	(5, 1),
	(6, 1),
	(7, 1),
	(8, 1),
	(9, 1),
	(10, 1),
	(11, 1),
	(12, 1),
	(13, 1),
	(14, 1),
	(15, 1),
	(16, 1),
	(17, 1),
	(18, 1),
	(19, 1),
	(20, 1),
	(21, 1),
	(22, 1),
	(23, 1),
	(24, 1),
	(25, 1),
	(26, 1),
	(27, 1),
	(28, 1),
	(29, 1),
	(30, 1),
	(31, 1),
	(32, 1),
	(33, 1),
	(34, 1),
	(35, 1),
	(36, 1),
	(37, 1),
	(38, 1),
	(39, 1),
	(40, 1),
	(41, 1),
	(42, 1),
	(43, 1),
	(44, 1),
	(45, 1),
	(46, 1);
/*!40000 ALTER TABLE `permission_role` ENABLE KEYS */;

-- Dumping structure for table nbes_cidb.personal_access_tokens
CREATE TABLE IF NOT EXISTS `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table nbes_cidb.personal_access_tokens: ~0 rows (approximately)
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;

-- Dumping structure for table nbes_cidb.posts
CREATE TABLE IF NOT EXISTS `posts` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `author_id` int NOT NULL,
  `category_id` int DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `seo_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `excerpt` text COLLATE utf8mb4_unicode_ci,
  `body` text COLLATE utf8mb4_unicode_ci,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `meta_description` text COLLATE utf8mb4_unicode_ci,
  `meta_keywords` text COLLATE utf8mb4_unicode_ci,
  `status` enum('PUBLISHED','DRAFT','PENDING') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'DRAFT',
  `featured` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `Description_1` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Description_2` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Description_3` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `posts_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table nbes_cidb.posts: ~2 rows (approximately)
/*!40000 ALTER TABLE `posts` DISABLE KEYS */;
INSERT INTO `posts` (`id`, `author_id`, `category_id`, `title`, `seo_title`, `excerpt`, `body`, `image`, `slug`, `meta_description`, `meta_keywords`, `status`, `featured`, `created_at`, `updated_at`, `Description_1`, `Description_2`, `Description_3`) VALUES
	(1, 2, 3, 'PROJEK PERINTIS NATIONAL BIM E-SUBMISSION SYSTEM', NULL, NULL, NULL, 'posts\\September2021\\uUnlOlVnKzZFtmxVlk2P.jpg', 'projek-perintis-national-bim-e-submission-system', NULL, NULL, 'PUBLISHED', 1, '2021-09-08 06:09:27', '2021-09-08 06:09:27', 'PROJEK PERINTIS NATIONAL BIM E-SUBMISSION SYSTEM', 'PERBADANAN PUTRAJAYA', 'IBU PEJABAT PERBADANAN PUTRAJAYA'),
	(2, 2, 3, 'PROJEK PERINTIS NATIONAL BIM E-SUBMISSION SYSTEM', NULL, NULL, NULL, NULL, 'projek-perintis-national-bim-e-submission-system-melaka', NULL, NULL, 'PUBLISHED', 1, '2021-09-08 07:45:30', '2021-09-08 07:45:30', 'PROJEK PERINTIS NATIONAL BIM E-SUBMISSION SYSTEM', 'MAJLIS BANDARAYA MELAKA BERSEJARAH', 'IBU PEJABAT MAJLIS BANDARAYA MELAKA BERSEJARAH'),
	(4, 2, 1, 'dsadas', NULL, NULL, '<p>dsad</p>', 'posts\\September2021\\riHXWHyvtaETPmcwdMrX.jpg', 'dsadas', NULL, NULL, 'PUBLISHED', 0, '2021-09-09 04:32:03', '2021-09-09 04:32:03', NULL, NULL, NULL);
/*!40000 ALTER TABLE `posts` ENABLE KEYS */;

-- Dumping structure for table nbes_cidb.roles
CREATE TABLE IF NOT EXISTS `roles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `display_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table nbes_cidb.roles: ~2 rows (approximately)
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` (`id`, `name`, `display_name`, `created_at`, `updated_at`) VALUES
	(1, 'admin', 'Administrator', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(2, 'user', 'Normal User', '2021-09-02 03:25:44', '2021-09-02 03:25:44');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;

-- Dumping structure for table nbes_cidb.settings
CREATE TABLE IF NOT EXISTS `settings` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `display_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  `details` text COLLATE utf8mb4_unicode_ci,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `order` int NOT NULL DEFAULT '1',
  `group` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `settings_key_unique` (`key`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table nbes_cidb.settings: ~10 rows (approximately)
/*!40000 ALTER TABLE `settings` DISABLE KEYS */;
INSERT INTO `settings` (`id`, `key`, `display_name`, `value`, `details`, `type`, `order`, `group`) VALUES
	(1, 'site.title', 'Site Title', 'NBeS — National BIM eSubmission', '', 'text', 1, 'Site'),
	(2, 'site.description', 'Site Description', 'NBeS is a first-in-the-world Auto Checker system for the review and approval of Building Plans at the Local Authority (PBT) approval level.', '', 'text', 2, 'Site'),
	(3, 'site.logo', 'Site Logo', 'settings\\September2021\\DNbyi8VVxYaHV3CgPKPL.png', '', 'image', 3, 'Site'),
	(4, 'site.google_analytics_tracking_id', 'Google Analytics Tracking ID', 'UA-129692348-3', '', 'text', 4, 'Site'),
	(5, 'admin.bg_image', 'Admin Background Image', '', '', 'image', 5, 'Admin'),
	(6, 'admin.title', 'Admin Title', 'CMS', '', 'text', 1, 'Admin'),
	(7, 'admin.description', 'Admin Description', 'Welcome to Nbes CMS', '', 'text', 2, 'Admin'),
	(8, 'admin.loader', 'Admin Loader', '', '', 'image', 3, 'Admin'),
	(9, 'admin.icon_image', 'Admin Icon Image', 'settings\\September2021\\gbClGWHDiyJChT1sHulS.png', '', 'image', 4, 'Admin'),
	(10, 'admin.google_analytics_client_id', 'Google Analytics Client ID (used for admin dashboard)', NULL, '', 'text', 1, 'Admin'),
	(11, 'site.fav_icon', 'Favicon', 'settings\\September2021\\nnd8aoCQqu0Ue86oOYUD.png', NULL, 'image', 6, 'Site');
/*!40000 ALTER TABLE `settings` ENABLE KEYS */;

-- Dumping structure for table nbes_cidb.translations
CREATE TABLE IF NOT EXISTS `translations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `table_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `column_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `foreign_key` int unsigned NOT NULL,
  `locale` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `translations_table_name_column_name_foreign_key_locale_unique` (`table_name`,`column_name`,`foreign_key`,`locale`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table nbes_cidb.translations: ~30 rows (approximately)
/*!40000 ALTER TABLE `translations` DISABLE KEYS */;
INSERT INTO `translations` (`id`, `table_name`, `column_name`, `foreign_key`, `locale`, `value`, `created_at`, `updated_at`) VALUES
	(1, 'data_types', 'display_name_singular', 5, 'pt', 'Post', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(2, 'data_types', 'display_name_singular', 6, 'pt', 'Página', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(3, 'data_types', 'display_name_singular', 1, 'pt', 'Utilizador', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(4, 'data_types', 'display_name_singular', 4, 'pt', 'Categoria', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(5, 'data_types', 'display_name_singular', 2, 'pt', 'Menu', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(6, 'data_types', 'display_name_singular', 3, 'pt', 'Função', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(7, 'data_types', 'display_name_plural', 5, 'pt', 'Posts', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(8, 'data_types', 'display_name_plural', 6, 'pt', 'Páginas', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(9, 'data_types', 'display_name_plural', 1, 'pt', 'Utilizadores', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(10, 'data_types', 'display_name_plural', 4, 'pt', 'Categorias', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(11, 'data_types', 'display_name_plural', 2, 'pt', 'Menus', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(12, 'data_types', 'display_name_plural', 3, 'pt', 'Funções', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(13, 'categories', 'slug', 1, 'pt', 'categoria-1', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(14, 'categories', 'name', 1, 'pt', 'Categoria 1', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(15, 'categories', 'slug', 2, 'pt', 'categoria-2', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(16, 'categories', 'name', 2, 'pt', 'Categoria 2', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(17, 'pages', 'title', 1, 'pt', 'Olá Mundo', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(18, 'pages', 'slug', 1, 'pt', 'ola-mundo', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(19, 'pages', 'body', 1, 'pt', '<p>Olá Mundo. Scallywag grog swab Cat o\'nine tails scuttle rigging hardtack cable nipper Yellow Jack. Handsomely spirits knave lad killick landlubber or just lubber deadlights chantey pinnace crack Jennys tea cup. Provost long clothes black spot Yellow Jack bilged on her anchor league lateen sail case shot lee tackle.</p>\r\n<p>Ballast spirits fluke topmast me quarterdeck schooner landlubber or just lubber gabion belaying pin. Pinnace stern galleon starboard warp carouser to go on account dance the hempen jig jolly boat measured fer yer chains. Man-of-war fire in the hole nipperkin handsomely doubloon barkadeer Brethren of the Coast gibbet driver squiffy.</p>', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(20, 'menu_items', 'title', 1, 'pt', 'Painel de Controle', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(21, 'menu_items', 'title', 2, 'pt', 'Media', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(22, 'menu_items', 'title', 12, 'pt', 'Publicações', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(23, 'menu_items', 'title', 3, 'pt', 'Utilizadores', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(24, 'menu_items', 'title', 11, 'pt', 'Categorias', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(25, 'menu_items', 'title', 13, 'pt', 'Páginas', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(26, 'menu_items', 'title', 4, 'pt', 'Funções', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(27, 'menu_items', 'title', 5, 'pt', 'Ferramentas', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(28, 'menu_items', 'title', 6, 'pt', 'Menus', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(29, 'menu_items', 'title', 7, 'pt', 'Base de dados', '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(30, 'menu_items', 'title', 10, 'pt', 'Configurações', '2021-09-02 03:25:44', '2021-09-02 03:25:44');
/*!40000 ALTER TABLE `translations` ENABLE KEYS */;

-- Dumping structure for table nbes_cidb.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `role_id` bigint unsigned DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'users/default.png',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `settings` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  KEY `users_role_id_foreign` (`role_id`),
  CONSTRAINT `users_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table nbes_cidb.users: ~2 rows (approximately)
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` (`id`, `role_id`, `name`, `email`, `avatar`, `email_verified_at`, `password`, `remember_token`, `settings`, `created_at`, `updated_at`) VALUES
	(1, 1, 'Admin', 'admin@admin.com', 'users/default.png', NULL, '$2y$10$5G/cxixWz2bpWILp4ogohe1NWV6/3GQJFUM2zdGL1q.NXe9uvBpJe', 'Z4wWlDrxOZRnrqWd6zbiBihnA8kez37peLHsnPVxQ2npsmVlRy2uQR4P963X', NULL, '2021-09-02 03:25:44', '2021-09-02 03:25:44'),
	(2, 1, 'Syafiq', 'syafiq@econstruct.com.my', 'users/default.png', NULL, '$2y$10$vytlEhUYXOnnPrdNzqOfiOk5XtO0uWJYmU/RXNdUa2dXQJUy5YWn6', 'Fu8N1DIWmLg4LuAqhCi6IJKVUBpE7PDuv456IFh6W7lZ3gI1ssYEsST3JwuU', '{"locale":"en"}', '2021-09-02 03:52:16', '2021-09-02 03:52:16');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;

-- Dumping structure for table nbes_cidb.user_roles
CREATE TABLE IF NOT EXISTS `user_roles` (
  `user_id` bigint unsigned NOT NULL,
  `role_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`user_id`,`role_id`),
  KEY `user_roles_user_id_index` (`user_id`),
  KEY `user_roles_role_id_index` (`role_id`),
  CONSTRAINT `user_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `user_roles_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table nbes_cidb.user_roles: ~0 rows (approximately)
/*!40000 ALTER TABLE `user_roles` DISABLE KEYS */;
INSERT INTO `user_roles` (`user_id`, `role_id`) VALUES
	(2, 2);
/*!40000 ALTER TABLE `user_roles` ENABLE KEYS */;

-- Dumping structure for table nbes_cidb.voyager_themes
CREATE TABLE IF NOT EXISTS `voyager_themes` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `folder` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '0',
  `version` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `voyager_themes_folder_unique` (`folder`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table nbes_cidb.voyager_themes: ~2 rows (approximately)
/*!40000 ALTER TABLE `voyager_themes` DISABLE KEYS */;
INSERT INTO `voyager_themes` (`id`, `name`, `folder`, `active`, `version`, `created_at`, `updated_at`) VALUES
	(2, 'nbesv2-theme', 'nbesv2-theme', 1, '1.0', '2021-09-02 03:49:20', '2021-09-02 04:13:01');
/*!40000 ALTER TABLE `voyager_themes` ENABLE KEYS */;

-- Dumping structure for table nbes_cidb.voyager_theme_options
CREATE TABLE IF NOT EXISTS `voyager_theme_options` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `voyager_theme_id` int unsigned NOT NULL,
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `voyager_theme_options_voyager_theme_id_index` (`voyager_theme_id`),
  CONSTRAINT `voyager_theme_options_voyager_theme_id_foreign` FOREIGN KEY (`voyager_theme_id`) REFERENCES `voyager_themes` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table nbes_cidb.voyager_theme_options: ~0 rows (approximately)
/*!40000 ALTER TABLE `voyager_theme_options` DISABLE KEYS */;
/*!40000 ALTER TABLE `voyager_theme_options` ENABLE KEYS */;

/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
