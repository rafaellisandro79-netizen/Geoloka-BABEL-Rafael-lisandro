-- ============================================================================
-- BASIS DATA GEOSPASIAL KECELAKAAN LALU LINTAS PROVINSI KEPULAUAN BANGKA BELITUNG
-- Penyusun : Rafael Lisandro (rafaellisandro79@gmail.com)
-- Lingkungan: Laragon v8.5.0 | MySQL 8.4.3 | phpMyAdmin | DrawSQL
-- ============================================================================

CREATE DATABASE IF NOT EXISTS `geolaka_babel`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `geolaka_babel`;

-- 1. Tabel severity_levels
CREATE TABLE IF NOT EXISTS `severity_levels` (
  `severity_id` INT NOT NULL AUTO_INCREMENT,
  `severity_name` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`severity_id`),
  UNIQUE KEY `uq_severity_name` (`severity_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 2. Tabel locations (dengan kolom spasial POINT SRID 4326: POINT(latitude longitude))
CREATE TABLE IF NOT EXISTS `locations` (
  `location_id` INT NOT NULL AUTO_INCREMENT,
  `location_name` VARCHAR(150) NOT NULL,
  `road_name` VARCHAR(150) NOT NULL,
  `district` VARCHAR(100) NOT NULL,
  `city_regency` VARCHAR(100) NOT NULL,
  `latitude` DECIMAL(10, 7) NOT NULL,
  `longitude` DECIMAL(10, 7) NOT NULL,
  `geom` POINT NOT NULL SRID 4326,
  PRIMARY KEY (`location_id`),
  SPATIAL INDEX `idx_locations_geom` (`geom`),
  INDEX `idx_locations_regency` (`city_regency`, `district`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 3. Tabel accidents
CREATE TABLE IF NOT EXISTS `accidents` (
  `accident_id` INT NOT NULL AUTO_INCREMENT,
  `location_id` INT NOT NULL,
  `accident_date` DATE NOT NULL,
  `accident_time` TIME NOT NULL,
  `accident_type` VARCHAR(100) NOT NULL,
  `severity_id` INT NOT NULL,
  `description` TEXT NOT NULL,
  `source` VARCHAR(150) NOT NULL,
  PRIMARY KEY (`accident_id`),
  INDEX `idx_accidents_location` (`location_id`),
  INDEX `idx_accidents_severity` (`severity_id`),
  INDEX `idx_accidents_date` (`accident_date`),
  CONSTRAINT `fk_accidents_location`
    FOREIGN KEY (`location_id`) REFERENCES `locations` (`location_id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_accidents_severity`
    FOREIGN KEY (`severity_id`) REFERENCES `severity_levels` (`severity_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 4. Tabel road_conditions
CREATE TABLE IF NOT EXISTS `road_conditions` (
  `condition_id` INT NOT NULL AUTO_INCREMENT,
  `location_id` INT NOT NULL,
  `road_condition` VARCHAR(100) NOT NULL,
  `lighting` VARCHAR(100) NOT NULL,
  `road_surface` VARCHAR(100) NOT NULL,
  `notes` TEXT NULL,
  PRIMARY KEY (`condition_id`),
  INDEX `idx_road_conditions_location` (`location_id`),
  CONSTRAINT `fk_road_conditions_location`
    FOREIGN KEY (`location_id`) REFERENCES `locations` (`location_id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 5. Tabel users
CREATE TABLE IF NOT EXISTS `users` (
  `user_id` INT NOT NULL AUTO_INCREMENT,
  `full_name` VARCHAR(120) NOT NULL,
  `email` VARCHAR(150) NOT NULL,
  `password_hash` VARCHAR(255) NOT NULL,
  `role` ENUM('ADMIN', 'OPERATOR', 'VIEWER') NOT NULL DEFAULT 'OPERATOR',
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `uq_users_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- DATA AWAL (SEED DATA) BANGKA BELITUNG
-- ============================================================================

INSERT INTO `severity_levels` (`severity_id`, `severity_name`) VALUES
  (1, 'Ringan'),
  (2, 'Sedang'),
  (3, 'Berat'),
  (4, 'Meninggal Dunia')
ON DUPLICATE KEY UPDATE `severity_name` = VALUES(`severity_name`);

INSERT INTO `locations`
  (`location_id`, `location_name`, `road_name`, `district`, `city_regency`, `latitude`, `longitude`, `geom`)
VALUES
  (1, 'Simpang Empat Selindung Baru', 'Jl. Mentok Km 4', 'Gabek', 'Kota Pangkalpinang', -2.0954000, 106.1028000, ST_GeomFromText('POINT(-2.0954000 106.1028000)', 4326)),
  (2, 'Tikungan Jl. Soekarno Hatta (Depan RSUD)', 'Jl. Soekarno Hatta', 'Bukit Intan', 'Kota Pangkalpinang', -2.1385000, 106.1215000, ST_GeomFromText('POINT(-2.1385000 106.1215000)', 4326)),
  (3, 'Simpang Lampu Merah Semabung', 'Jl. Jenderal Sudirman', 'Bukit Intan', 'Kota Pangkalpinang', -2.1342000, 106.1156000, ST_GeomFromText('POINT(-2.1342000 106.1156000)', 4326)),
  (4, 'Ruas Air Duren (Jl. Raya Pangkalpinang–Sungailiat)', 'Jl. Raya Pangkalpinang - Sungailiat', 'Mendo Barat', 'Kabupaten Bangka', -2.0124000, 106.1112000, ST_GeomFromText('POINT(-2.0124000 106.1112000)', 4326)),
  (5, 'Bundaran Tugu Adipura Sungailiat', 'Jl. Jenderal Sudirman Sungailiat', 'Sungailiat', 'Kabupaten Bangka', -1.8562000, 106.1184000, ST_GeomFromText('POINT(-1.8562000 106.1184000)', 4326)),
  (6, 'Simpang Namang (Ruas Pangkalpinang–Koba)', 'Jl. Raya Pangkalpinang - Koba Km 22', 'Namang', 'Kabupaten Bangka Tengah', -2.2815000, 106.2124000, ST_GeomFromText('POINT(-2.2815000 106.2124000)', 4326)),
  (7, 'Tikungan Terak–Simpang Katis', 'Jl. Raya Simpang Katis', 'Simpang Katis', 'Kabupaten Bangka Tengah', -2.2480000, 106.0385000, ST_GeomFromText('POINT(-2.2480000 106.0385000)', 4326)),
  (8, 'Ruas Desa Kacung (Lintas Barat Mentok)', 'Jl. Raya Pangkalpinang - Mentok', 'Kelapa', 'Kabupaten Bangka Barat', -1.9125000, 105.6412000, ST_GeomFromText('POINT(-1.9125000 105.6412000)', 4326)),
  (9, 'Simpang Toboali–Air Bara', 'Jl. Jenderal Sudirman Toboali', 'Toboali', 'Kabupaten Bangka Selatan', -3.0052000, 106.4534000, ST_GeomFromText('POINT(-3.0052000 106.4534000)', 4326)),
  (10, 'Bundaran Satam Tanjung Pandan', 'Jl. Jenderal Sudirman Tanjung Pandan', 'Tanjung Pandan', 'Kabupaten Belitung', -2.7418000, 107.6382000, ST_GeomFromText('POINT(-2.7418000 107.6382000)', 4326)),
  (11, 'Ruas Jl. Raya Manggar–Gantung', 'Jl. Raya Gantung', 'Manggar', 'Kabupaten Belitung Timur', -2.8854000, 108.2481000, ST_GeomFromText('POINT(-2.8854000 108.2481000)', 4326)),
  (12, 'Akses Jembatan Batu Rusa II (Lintas Timur)', 'Jl. Lintas Timur Bangka', 'Merawang', 'Kabupaten Bangka', -2.0578000, 106.1425000, ST_GeomFromText('POINT(-2.0578000 106.1425000)', 4326));

INSERT INTO `road_conditions` (`condition_id`, `location_id`, `road_condition`, `lighting`, `road_surface`, `notes`) VALUES
  (1, 1, 'Berlubang & Bergelombang di Jalur Lambat', 'Penerangan Cukup (Lampu Jalan Aktif)', 'Aspal Hotmix (Basah saat Hujan)', 'Volume truk angkutan barang tinggi di simpang empat.'),
  (2, 2, 'Tikungan Tajam Dua Arah Tanpa Pembatas Tengah', 'Penerangan Kurang di Sisi Timur', 'Aspal Halus & Licin saat Hujan', 'Sering terjadi kendaraan memotong jalur dekat RSUD.'),
  (3, 3, 'Persimpangan Padat dengan Marka Mulai Memudar', 'Penerangan Baik (Lampu Kota)', 'Aspal Baik', 'Kepadatan tinggi pada jam berangkat kerja.'),
  (4, 4, 'Jalan Lurus Panjang Berkecepatan Tinggi', 'Minim Penerangan Jalan Umum', 'Aspal Kering / Genangan di Bahu Jalan', 'Banyak titik U-turn tidak berambu.'),
  (5, 6, 'Bahu Jalan Sempit & Menurun Landai', 'Gelap (Tidak Ada PJU di Segmen Hutan)', 'Aspal Mengelupas di Tepi Jalan', 'Rawan tabrakan depan-depan pada malam hari.');

INSERT INTO `accidents` (`accident_id`, `location_id`, `accident_date`, `accident_time`, `accident_type`, `severity_id`, `description`, `source`) VALUES
  (1, 1, '2026-01-14', '07:45:00', 'Tabrakan Samping (Sepeda Motor vs Truk)', 4, 'Pengendara sepeda motor terpeleset di bahu jalan berlubang saat mendahului truk material.', 'Satlantas Polresta Pangkalpinang'),
  (2, 1, '2026-02-09', '17:20:00', 'Tabrakan Belakang Beruntun', 2, 'Tiga roda dua dan satu minibus terlibat tabrakan beruntun saat antrean lampu merah hujan deras.', 'Satlantas Polresta Pangkalpinang'),
  (3, 1, '2026-03-18', '20:10:00', 'Tabrakan Depan-Samping', 3, 'Mobil berbelok tanpa sein memotong jalur sepeda motor dari arah berlawanan.', 'Dishub Kota Pangkalpinang'),
  (4, 2, '2026-01-27', '22:15:00', 'Kecelakaan Tunggal (Out of Control)', 3, 'Minibus kehilangan kendali di tikungan Jl. Soekarno Hatta saat jalan basah.', 'Satlantas Polresta Pangkalpinang'),
  (5, 2, '2026-03-04', '06:35:00', 'Tabrakan Depan-Depan', 4, 'Kendaraan menyalip di tikungan bertabrakan dengan sepeda motor dari arah berlawanan.', 'RSUD Depati Hamzah & Kepolisian'),
  (6, 4, '2026-01-19', '21:40:00', 'Tabrakan Depan-Belakang', 4, 'Sepeda motor menabrak bagian belakang truk berhenti darurat di segmen gelap Air Duren.', 'Satlantas Polres Bangka'),
  (7, 6, '2026-01-30', '23:05:00', 'Tabrakan Depan-Depan', 4, 'Tabrakan pikap angkutan dan sepeda motor di ruas gelap Simpang Namang.', 'Satlantas Polres Bangka Tengah');

-- ============================================================================
-- QUERY ANALISIS GEOSPASIAL & PENGELOMPOKAN (MYSQL 8.4.3)
-- ============================================================================

-- Q1: Pengelompokan lokasi berdasarkan jumlah kejadian & tingkat keparahan
SELECT
  l.location_id,
  l.location_name,
  l.road_name,
  l.city_regency,
  l.latitude,
  l.longitude,
  ST_AsText(l.geom) AS geom_point,
  COUNT(a.accident_id) AS total_kejadian,
  MAX(a.severity_id) AS max_severity_id,
  SUM(CASE WHEN a.severity_id = 4 THEN 1 ELSE 0 END) AS total_meninggal_dunia,
  SUM(CASE WHEN a.severity_id = 3 THEN 1 ELSE 0 END) AS total_luka_berat
FROM locations l
LEFT JOIN accidents a ON l.location_id = a.location_id
GROUP BY l.location_id
ORDER BY total_kejadian DESC, max_severity_id DESC;

-- Q2: Pencarian radius 15 km dari pusat Kota Pangkalpinang (-2.1290, 106.1130)
SELECT
  location_id,
  location_name,
  road_name,
  ROUND(ST_Distance_Sphere(geom, ST_GeomFromText('POINT(-2.1290 106.1130)', 4326)) / 1000, 2) AS jarak_km
FROM locations
HAVING jarak_km <= 15
ORDER BY jarak_km ASC;
