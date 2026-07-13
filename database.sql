
-- Database schema for UTS_KULINER_FINAL

CREATE TABLE IF NOT EXISTS `users` (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `username` varchar(30) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('user','admin') NOT NULL DEFAULT 'user',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `categories` (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `tags` (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `culinary_locations` (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `category_id` int(11) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `address` text NOT NULL,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `maps_url` varchar(255) DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `rating_avg` decimal(3,2) DEFAULT 0.00,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `closure_requested` tinyint(1) NOT NULL DEFAULT 0,
  `is_closed` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `culinary_locations_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `culinary_photos` (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `location_id` int(11) UNSIGNED NOT NULL,
  `photo_path` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `location_id` (`location_id`),
  CONSTRAINT `culinary_photos_ibfk_1` FOREIGN KEY (`location_id`) REFERENCES `culinary_locations` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `location_tags` (
  `location_id` int(11) UNSIGNED NOT NULL,
  `tag_id` int(11) UNSIGNED NOT NULL,
  PRIMARY KEY (`location_id`,`tag_id`),
  KEY `tag_id` (`tag_id`),
  CONSTRAINT `location_tags_ibfk_1` FOREIGN KEY (`location_id`) REFERENCES `culinary_locations` (`id`) ON DELETE CASCADE,
  CONSTRAINT `location_tags_ibfk_2` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `favorites` (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(11) UNSIGNED NOT NULL,
  `location_id` int(11) UNSIGNED NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `location_id` (`location_id`),
  CONSTRAINT `favorites_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `favorites_ibfk_2` FOREIGN KEY (`location_id`) REFERENCES `culinary_locations` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `reviews` (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(11) UNSIGNED NOT NULL,
  `location_id` int(11) UNSIGNED NOT NULL,
  `rating` int(1) NOT NULL,
  `comment` text NOT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `location_id` (`location_id`),
  CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`location_id`) REFERENCES `culinary_locations` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Seed Data
INSERT INTO `users` (`id`, `username`, `password`, `role`, `created_at`, `updated_at`) VALUES
(1, 'admin', '$2y$10$Dlk5.oxOzIk/XnWG//ZlHe7eB6vr4T/p2iE0Rgd5gwC/ig/PGF7SG', 'admin', NOW(), NOW()),
(2, 'user', '$2y$10$Dlk5.oxOzIk/XnWG//ZlHe7eB6vr4T/p2iE0Rgd5gwC/ig/PGF7SG', 'user', NOW(), NOW());

INSERT INTO `categories` (`id`, `name`, `description`, `icon`, `created_at`, `updated_at`) VALUES
(1, 'Makanan Berat', 'Berbagai macam nasi, mie, dan lauk pauk yang mengenyangkan.', 'fa-utensils', NOW(), NOW()),
(2, 'Cemilan & Snack', 'Makanan ringan untuk menemani waktu santai.', 'fa-cookie', NOW(), NOW()),
(3, 'Minuman Segar', 'Berbagai jenis minuman dingin dan panas.', 'fa-glass-martini-alt', NOW(), NOW()),
(4, 'Kafe & Dessert', 'Tempat nongkrong asik dengan menu manis.', 'fa-ice-cream', NOW(), NOW());

INSERT INTO `tags` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Murah', NOW(), NOW()),
(2, 'Halal', NOW(), NOW()),
(3, 'Pedas', NOW(), NOW()),
(4, 'Legendaris', NOW(), NOW()),
(5, 'Instagrammable', NOW(), NOW()),
(6, '24 Jam', NOW(), NOW()),
(7, 'Porsi Besar', NOW(), NOW());

-- Locations (Makanan Berat)
INSERT INTO `culinary_locations` (`id`, `category_id`, `name`, `description`, `address`, `latitude`, `longitude`, `maps_url`, `photo`, `rating_avg`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 'Nasi Goreng Babat Pak Karmin Mberok', 'Nasi goreng babat paling legendaris di Semarang sejak 1971. Bumbunya meresap dan babatnya empuk.', 'Jl. Pemuda No.2, Dadapsari, Semarang Utara', -6.9712, 110.4231, 'https://maps.app.goo.gl/xxx', 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?auto=format&fit=crop&w=800&q=80', 4.8, 'approved', NOW(), NOW()),
(2, 1, 'Sate Kambing Pak Untung', 'Sate kambing muda dengan bumbu kecap pedas mantap. Tidak bau prengus.', 'Jl. MT. Haryono No.273, Semarang', -6.9854, 110.4312, 'https://maps.app.goo.gl/xxx', 'https://images.unsplash.com/photo-1529692236671-f1f6cf9683ba?auto=format&fit=crop&w=800&q=80', 4.7, 'approved', NOW(), NOW()),
(3, 1, 'Ayam Penyet Surabaya', 'Ayam goreng penyet dengan sambal korek yang super pedas.', 'Jl. Simpang Lima, Semarang', -6.9897, 110.4229, 'https://maps.app.goo.gl/xxx', 'https://images.unsplash.com/photo-1626074353765-517a681e40be?auto=format&fit=crop&w=800&q=80', 4.5, 'approved', NOW(), NOW()),
(4, 1, 'Bakmi Jawa Pak Gareng', 'Bakmi jawa masak anglo dengan kuah kental gurih.', 'Jl. Weleri No.5, Semarang', -6.9812, 110.4156, 'https://maps.app.goo.gl/xxx', 'https://images.unsplash.com/photo-1585032295897-9692026b9653?auto=format&fit=crop&w=800&q=80', 4.6, 'approved', NOW(), NOW());

-- Locations (Cemilan)
INSERT INTO `culinary_locations` (`id`, `category_id`, `name`, `description`, `address`, `latitude`, `longitude`, `maps_url`, `photo`, `rating_avg`, `status`, `created_at`, `updated_at`) VALUES
(5, 2, 'Lumpia Semarang Gang Lombok', 'Lumpia asli tertua di Semarang. Isian rebung manis gurih.', 'Jl. Gang Lombok No.11, Semarang', -6.9734, 110.4267, 'https://maps.app.goo.gl/xxx', 'https://images.unsplash.com/photo-1542691395-97860223e74c?auto=format&fit=crop&w=800&q=80', 4.9, 'approved', NOW(), NOW()),
(6, 2, 'Tahu Baxo Ibu Pudji', 'Tahu bakso khas Ungaran yang sangat populer sebagai oleh-oleh.', 'Jl. Pamularsih Raya No.15, Semarang', -6.9923, 110.3987, 'https://maps.app.goo.gl/xxx', 'https://images.unsplash.com/photo-1610192244261-3f33de3f55e4?auto=format&fit=crop&w=800&q=80', 4.7, 'approved', NOW(), NOW()),
(7, 2, 'Seblak Preanger Pedas', 'Seblak bandung dengan berbagai pilihan topping melimpah.', 'Jl. Tembalang Raya, Semarang', -7.0512, 110.4356, 'https://maps.app.goo.gl/xxx', 'https://images.unsplash.com/photo-1541529086526-db283c563270?auto=format&fit=crop&w=800&q=80', 4.4, 'approved', NOW(), NOW());

-- Locations (Minuman Segar)
INSERT INTO `culinary_locations` (`id`, `category_id`, `name`, `description`, `address`, `latitude`, `longitude`, `maps_url`, `photo`, `rating_avg`, `status`, `created_at`, `updated_at`) VALUES
(8, 3, 'Es Puter Cong Lik', 'Es puter tradisional dengan varian rasa buah asli.', 'Jl. KH Ahmad Dahlan, Semarang', -6.9888, 110.4255, 'https://maps.app.goo.gl/xxx', 'https://images.unsplash.com/photo-1563805042-7684c019e1cb?auto=format&fit=crop&w=800&q=80', 4.8, 'approved', NOW(), NOW()),
(9, 3, 'Dawet Beras Asli Solo', 'Dawet ayu dengan gula jawa asli dan santan kental.', 'Pasar Johar, Semarang', -6.9701, 110.4212, 'https://maps.app.goo.gl/xxx', 'https://images.unsplash.com/photo-1553909489-cd47e0907980?auto=format&fit=crop&w=800&q=80', 4.6, 'approved', NOW(), NOW()),
(10, 3, 'Kopi Joss Pak No', 'Kopi arang unik yang memberikan aroma smoky.', 'Jl. Gajah Mada, Semarang', -6.9844, 110.4201, 'https://maps.app.goo.gl/xxx', 'https://images.unsplash.com/photo-1541167760496-162955ed8a9f?auto=format&fit=crop&w=800&q=80', 4.5, 'approved', NOW(), NOW());

-- Locations (Kafe & Dessert)
INSERT INTO `culinary_locations` (`id`, `category_id`, `name`, `description`, `address`, `latitude`, `longitude`, `maps_url`, `photo`, `rating_avg`, `status`, `created_at`, `updated_at`) VALUES
(11, 4, 'Spiegel Bar & Bistro', 'Gedung tua estetik dengan menu Western modern.', 'Kota Lama Semarang', -6.9688, 110.4277, 'https://maps.app.goo.gl/xxx', 'https://images.unsplash.com/photo-1554118811-1e0d58224f24?auto=format&fit=crop&w=800&q=80', 4.7, 'approved', NOW(), NOW()),
(12, 4, 'KoenoKoeni Cafe Gallery', 'Restoran dengan koleksi barang antik dan pemandangan kota.', 'Jl. Tabanan No.4, Semarang', -7.0123, 110.4234, 'https://maps.app.goo.gl/xxx', 'https://images.unsplash.com/photo-1559339352-11d035aa65de?auto=format&fit=crop&w=800&q=80', 4.8, 'approved', NOW(), NOW());

-- Location Tags Mapping
INSERT INTO `location_tags` (`location_id`, `tag_id`) VALUES
(1, 4), (1, 2), (1, 7),
(2, 2), (2, 7),
(3, 1), (3, 3), (3, 2),
(5, 4), (5, 2),
(7, 3), (7, 1),
(8, 4), (8, 1),
(11, 5), (12, 5);
