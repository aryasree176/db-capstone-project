CREATE DATABASE IF NOT EXISTS little_lemon_capstone CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;

USE little_lemon_capstone;

CREATE TABLE IF NOT EXISTS `Customers` (
  `CustomerID` VARCHAR(40) NOT NULL PRIMARY KEY,
  `FullName` VARCHAR(150) NOT NULL,
  `ContactNumber` VARCHAR(40) NOT NULL,
  `Email` VARCHAR(150) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `MenuItems` (
  `MenuItemsID` INT NOT NULL PRIMARY KEY,
  `CourseName` VARCHAR(120) NOT NULL,
  `StarterName` VARCHAR(120) NOT NULL,
  `DesertName` VARCHAR(120) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `Menus` (
  `MenuID` INT NOT NULL PRIMARY KEY,
  `MenuItemsID` INT NOT NULL,
  `MenuName` VARCHAR(120) NOT NULL,
  `Cuisine` VARCHAR(120) NOT NULL,
  CONSTRAINT `fk_Menus_MenuItemsID` FOREIGN KEY (`MenuItemsID`) REFERENCES `MenuItems` (`MenuItemsID`)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `Orders` (
  `OrderID` VARCHAR(40) NOT NULL PRIMARY KEY,
  `MenuID` INT NOT NULL,
  `CustomerID` VARCHAR(40) NOT NULL,
  `TotalCost` DECIMAL(14,2) NOT NULL,
  `OrderDate` DATE NOT NULL,
  CONSTRAINT `fk_Orders_MenuID` FOREIGN KEY (`MenuID`) REFERENCES `Menus` (`MenuID`),
  CONSTRAINT `fk_Orders_CustomerID` FOREIGN KEY (`CustomerID`) REFERENCES `Customers` (`CustomerID`)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `OrderLines` (
  `RowNumber` INT NOT NULL PRIMARY KEY,
  `OrderID` VARCHAR(40) NOT NULL,
  `Quantity` INT NOT NULL,
  `Cost` DECIMAL(12,2) NOT NULL,
  `Sales` DECIMAL(12,2) NOT NULL,
  `Discount` DECIMAL(8,2) NOT NULL,
  `DeliveryCost` DECIMAL(12,2) NOT NULL,
  CONSTRAINT `fk_OrderLines_OrderID` FOREIGN KEY (`OrderID`) REFERENCES `Orders` (`OrderID`)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `RestaurantTables` (
  `TableNumber` INT NOT NULL PRIMARY KEY,
  `Capacity` INT NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `Bookings` (
  `BookingID` INT NOT NULL PRIMARY KEY,
  `CustomerID` VARCHAR(40) NOT NULL,
  `TableNumber` INT NOT NULL,
  `BookingDate` DATE NOT NULL,
  `Status` VARCHAR(20) NOT NULL,
  CONSTRAINT `fk_Bookings_CustomerID` FOREIGN KEY (`CustomerID`) REFERENCES `Customers` (`CustomerID`),
  CONSTRAINT `fk_Bookings_TableNumber` FOREIGN KEY (`TableNumber`) REFERENCES `RestaurantTables` (`TableNumber`)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `BookingMutex` (
  `MutexID` INT NOT NULL PRIMARY KEY
) ENGINE=InnoDB;

INSERT IGNORE INTO BookingMutex VALUES (1);
