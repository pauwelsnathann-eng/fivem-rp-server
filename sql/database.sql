-- ============================================
-- FIVEM RP SERVER - BASE DE DONNÉES COMPLÈTE
-- ============================================

-- Table: Utilisateurs (Authentification)
CREATE TABLE IF NOT EXISTS `users` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `username` VARCHAR(50) UNIQUE NOT NULL,
  `password` VARCHAR(255) NOT NULL,
  `email` VARCHAR(100) UNIQUE,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `last_login` TIMESTAMP NULL,
  `banned` TINYINT(1) DEFAULT 0,
  INDEX `idx_username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table: Personnages
CREATE TABLE IF NOT EXISTS `characters` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `user_id` INT NOT NULL,
  `firstname` VARCHAR(50) NOT NULL,
  `lastname` VARCHAR(50) NOT NULL,
  `age` INT DEFAULT 25,
  `gender` ENUM('M', 'F') DEFAULT 'M',
  `cash` INT DEFAULT 500,
  `bank` INT DEFAULT 5000,
  `job` VARCHAR(50) DEFAULT 'unemployed',
  `job_grade` INT DEFAULT 0,
  `x` FLOAT DEFAULT 425.4,
  `y` FLOAT DEFAULT -979.5,
  `z` FLOAT DEFAULT 29.4,
  `heading` FLOAT DEFAULT 0.0,
  `health` INT DEFAULT 200,
  `armor` INT DEFAULT 0,
  `last_logout` TIMESTAMP NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE,
  INDEX `idx_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table: Emplois
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `name` VARCHAR(50) UNIQUE NOT NULL,
  `label` VARCHAR(100) NOT NULL,
  `description` TEXT,
  `salary` INT DEFAULT 0,
  `color` VARCHAR(7) DEFAULT '#0087FF',
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table: Grades d'emploi
CREATE TABLE IF NOT EXISTS `job_grades` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `job_name` VARCHAR(50) NOT NULL,
  `grade` INT NOT NULL,
  `label` VARCHAR(100) NOT NULL,
  `salary` INT DEFAULT 0,
  UNIQUE KEY `unique_job_grade` (`job_name`, `grade`),
  FOREIGN KEY (`job_name`) REFERENCES `jobs`(`name`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table: Véhicules personnels
CREATE TABLE IF NOT EXISTS `vehicles` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `character_id` INT NOT NULL,
  `model` VARCHAR(50) NOT NULL,
  `plate` VARCHAR(10) UNIQUE NOT NULL,
  `x` FLOAT DEFAULT 0,
  `y` FLOAT DEFAULT 0,
  `z` FLOAT DEFAULT 0,
  `heading` FLOAT DEFAULT 0,
  `mileage` INT DEFAULT 0,
  `fuel` INT DEFAULT 100,
  `color1` INT DEFAULT 0,
  `color2` INT DEFAULT 0,
  `customization` LONGTEXT,
  `parked` TINYINT(1) DEFAULT 1,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`character_id`) REFERENCES `characters`(`id`) ON DELETE CASCADE,
  INDEX `idx_character_id` (`character_id`),
  UNIQUE KEY `idx_plate` (`plate`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table: Maisons/Propriétés
CREATE TABLE IF NOT EXISTS `properties` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `character_id` INT,
  `address` VARCHAR(100) NOT NULL,
  `x` FLOAT NOT NULL,
  `y` FLOAT NOT NULL,
  `z` FLOAT NOT NULL,
  `price` INT DEFAULT 50000,
  `rent_price` INT DEFAULT 0,
  `is_for_sale` TINYINT(1) DEFAULT 1,
  `is_for_rent` TINYINT(1) DEFAULT 0,
  `inventory_limit` INT DEFAULT 50,
  `garage` TINYINT(1) DEFAULT 0,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`character_id`) REFERENCES `characters`(`id`) ON DELETE SET NULL,
  INDEX `idx_character_id` (`character_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table: Inventaire (Maison, Personnage)
CREATE TABLE IF NOT EXISTS `inventory` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `character_id` INT,
  `property_id` INT,
  `item` VARCHAR(50) NOT NULL,
  `quantity` INT DEFAULT 1,
  `metadata` LONGTEXT,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`character_id`) REFERENCES `characters`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`property_id`) REFERENCES `properties`(`id`) ON DELETE CASCADE,
  INDEX `idx_character_id` (`character_id`),
  INDEX `idx_property_id` (`property_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table: Logs/Actions
CREATE TABLE IF NOT EXISTS `logs` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `character_id` INT,
  `action` VARCHAR(100) NOT NULL,
  `details` TEXT,
  `timestamp` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  INDEX `idx_character_id` (`character_id`),
  INDEX `idx_timestamp` (`timestamp`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- DONNÉES D'EXEMPLE
-- ============================================

-- Jobs de base
INSERT INTO `jobs` (`name`, `label`, `description`, `salary`, `color`) VALUES
('unemployed', 'Sans Emploi', 'Vous êtes au chômage', 0, '#808080'),
('police', 'Police', 'Officier de police', 800, '#0087FF'),
('ambulance', 'Ambulancier', 'Travailleur de santé', 700, '#FF6B00'),
('mechanic', 'Mécanicien', 'Réparation de véhicules', 600, '#FFFF00'),
('taxi', 'Taxi', 'Chauffeur de taxi', 500, '#FFFF00'),
('banker', 'Banquier', 'Employé de banque', 900, '#228B22');

-- Grades de police
INSERT INTO `job_grades` (`job_name`, `grade`, `label`, `salary`) VALUES
('police', 0, 'Recrue', 800),
('police', 1, 'Officier', 1000),
('police', 2, 'Sergent', 1200),
('police', 3, 'Capitaine', 1400),
('police', 4, 'Commandant', 1600);

-- Grades d'ambulance
INSERT INTO `job_grades` (`job_name`, `grade`, `label`, `salary`) VALUES
('ambulance', 0, 'Stagiaire', 700),
('ambulance', 1, 'Ambulancier', 850),
('ambulance', 2, 'Infirmier', 1000),
('ambulance', 3, 'Chef d\'équipe', 1200);

-- Grades de mécanicien
INSERT INTO `job_grades` (`job_name`, `grade`, `label`, `salary`) VALUES
('mechanic', 0, 'Apprenti', 600),
('mechanic', 1, 'Mécanicien', 800),
('mechanic', 2, 'Expert', 1000),
('mechanic', 3, 'Patron', 1200);