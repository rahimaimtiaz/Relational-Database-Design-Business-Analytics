-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
-- -----------------------------------------------------
-- Schema flowerdb
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema flowerdb
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `flowerdb` DEFAULT CHARACTER SET utf8mb4 ;
USE `flowerdb` ;

-- -----------------------------------------------------
-- Table `flowerdb`.`customers`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `flowerdb`.`customers` (
  `CustomerID` INT NOT NULL AUTO_INCREMENT,
  `CustomerName` VARCHAR(255) NOT NULL,
  `Contact` VARCHAR(100) NULL DEFAULT NULL,
  `Address` TEXT NULL DEFAULT NULL,
  PRIMARY KEY (`CustomerID`))
ENGINE = InnoDB
AUTO_INCREMENT = 47
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `flowerdb`.`families`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `flowerdb`.`families` (
  `FamilyID` INT NOT NULL AUTO_INCREMENT,
  `FamilyName` VARCHAR(255) NULL DEFAULT NULL,
  `Description` TEXT NULL DEFAULT NULL,
  PRIMARY KEY (`FamilyID`))
ENGINE = InnoDB
AUTO_INCREMENT = 51
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `flowerdb`.`flowers`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `flowerdb`.`flowers` (
  `FlowerID` INT NOT NULL,
  `FlowerName` VARCHAR(255) NULL DEFAULT NULL,
  `Color` VARCHAR(50) NULL DEFAULT NULL,
  `Season` VARCHAR(50) NULL DEFAULT NULL,
  `FamilyID` INT NOT NULL,
  PRIMARY KEY (`FlowerID`, `FamilyID`),
  INDEX `fk_flowers_families1` (`FamilyID` ASC) VISIBLE,
  CONSTRAINT `fk_flower_families`
    FOREIGN KEY (`FamilyID`)
    REFERENCES `flowerdb`.`families` (`FamilyID`)
    ON DELETE RESTRICT
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `flowerdb`.`shops`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `flowerdb`.`shops` (
  `ShopID` INT NOT NULL AUTO_INCREMENT,
  `ShopName` VARCHAR(255) NULL DEFAULT NULL,
  `Location` VARCHAR(255) NULL DEFAULT NULL,
  PRIMARY KEY (`ShopID`))
ENGINE = InnoDB
AUTO_INCREMENT = 51
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `flowerdb`.`flowershopinventory`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `flowerdb`.`flowershopinventory` (
  `InventoryID` INT NOT NULL AUTO_INCREMENT,
  `ShopID` INT NULL DEFAULT NULL,
  `FlowerID` INT NOT NULL,
  `FamilyID` INT NOT NULL,
  `QuantityInStock` INT NULL DEFAULT NULL,
  PRIMARY KEY (`InventoryID`),
  INDEX `fk_flowershopinventory_shops` (`ShopID` ASC) VISIBLE,
  INDEX `fk_flowershopinventory_flowers1` (`FlowerID` ASC, `FamilyID` ASC) VISIBLE,
  CONSTRAINT `fk_inventory_shops`
    FOREIGN KEY (`ShopID`)
    REFERENCES `flowerdb`.`shops` (`ShopID`)
    ON DELETE RESTRICT
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_inventory_flowers`
    FOREIGN KEY (`FlowerID` , `FamilyID`)
    REFERENCES `flowerdb`.`flowers` (`FlowerID` , `FamilyID`)
    ON DELETE RESTRICT
    ON UPDATE NO ACTION)
ENGINE = InnoDB
AUTO_INCREMENT = 101
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `flowerdb`.`orders`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `flowerdb`.`orders` (
  `OrderID` INT NOT NULL AUTO_INCREMENT,
  `CustomerID` INT NOT NULL,
  `ShopID` INT NOT NULL,
  `OrderDate` DATE NOT NULL,
  PRIMARY KEY (`OrderID`),
  INDEX `ShopID` (`ShopID` ASC) VISIBLE,
  INDEX `CustomerID` (`CustomerID` ASC) VISIBLE,
  CONSTRAINT `fk_orders_shops`
    FOREIGN KEY (`ShopID`)
    REFERENCES `flowerdb`.`shops` (`ShopID`)
    ON DELETE RESTRICT
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_orders_customers`
    FOREIGN KEY (`CustomerID`)
    REFERENCES `flowerdb`.`customers` (`CustomerID`)
    ON DELETE RESTRICT
    ON UPDATE NO ACTION)
ENGINE = InnoDB
AUTO_INCREMENT = 41
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
