CREATE DATABASE IF NOT EXISTS little_lemon CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;

USE little_lemon;

CREATE TABLE IF NOT EXISTS `customer` (
  `customer_id` VARCHAR(40) NOT NULL PRIMARY KEY,
  `customer_name` VARCHAR(150) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `location` (
  `location_id` INT NOT NULL PRIMARY KEY,
  `city` VARCHAR(120) NOT NULL,
  `country` VARCHAR(100) NOT NULL,
  `postal_code` VARCHAR(32) NOT NULL,
  `country_code` VARCHAR(8) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `menu_selection` (
  `selection_id` INT NOT NULL PRIMARY KEY,
  `course` VARCHAR(120) NOT NULL,
  `cuisine` VARCHAR(120) NOT NULL,
  `starter` VARCHAR(120) NOT NULL,
  `dessert` VARCHAR(120) NOT NULL,
  `drink` VARCHAR(120) NOT NULL,
  `side` VARCHAR(120) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `sales_order` (
  `order_id` VARCHAR(40) NOT NULL PRIMARY KEY,
  `customer_id` VARCHAR(40) NOT NULL,
  `order_date` DATE NOT NULL,
  `delivery_date` DATE NOT NULL,
  CONSTRAINT fk_sales_order_customer_id FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `order_line` (
  `row_number` INT NOT NULL PRIMARY KEY,
  `order_id` VARCHAR(40) NOT NULL,
  `selection_id` INT NOT NULL,
  `location_id` INT NOT NULL,
  `cost` DECIMAL(12,2) NOT NULL,
  `sales` DECIMAL(12,2) NOT NULL,
  `quantity` INT NOT NULL,
  `discount` DECIMAL(8,2) NOT NULL,
  `delivery_cost` DECIMAL(12,2) NOT NULL,
  CONSTRAINT fk_order_line_order_id FOREIGN KEY (`order_id`) REFERENCES `sales_order` (`order_id`),
  CONSTRAINT fk_order_line_selection_id FOREIGN KEY (`selection_id`) REFERENCES `menu_selection` (`selection_id`),
  CONSTRAINT fk_order_line_location_id FOREIGN KEY (`location_id`) REFERENCES `location` (`location_id`)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `dining_table` (
  `table_id` INT NOT NULL PRIMARY KEY,
  `capacity` INT NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `booking` (
  `booking_id` INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
  `table_id` INT NOT NULL,
  `guest_name` VARCHAR(150) NOT NULL,
  `start_at` DATETIME NOT NULL,
  `end_at` DATETIME NOT NULL,
  `party_size` INT NOT NULL,
  `status` VARCHAR(20) NOT NULL,
  CONSTRAINT fk_booking_table_id FOREIGN KEY (`table_id`) REFERENCES `dining_table` (`table_id`)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `booking_mutex` (
  `mutex_id` INT NOT NULL PRIMARY KEY
) ENGINE=InnoDB;

INSERT IGNORE INTO booking_mutex VALUES (1);
