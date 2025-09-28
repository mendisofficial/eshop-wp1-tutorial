-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema eshop
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema eshop
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `eshop` DEFAULT CHARACTER SET utf8mb3 ;
USE `eshop` ;

-- -----------------------------------------------------
-- Table `eshop`.`brand`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `eshop`.`brand` (
  `brand_id` INT NOT NULL AUTO_INCREMENT,
  `brand_name` VARCHAR(50) NULL DEFAULT NULL,
  PRIMARY KEY (`brand_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 6
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `eshop`.`category`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `eshop`.`category` (
  `cat_id` INT NOT NULL AUTO_INCREMENT,
  `cat_name` VARCHAR(50) NULL DEFAULT NULL,
  PRIMARY KEY (`cat_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 6
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `eshop`.`category_has_brand`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `eshop`.`category_has_brand` (
  `category_cat_id` INT NOT NULL,
  `brand_brand_id` INT NOT NULL,
  INDEX `fk_category_has_brand_brand1_idx` (`brand_brand_id` ASC) VISIBLE,
  INDEX `fk_category_has_brand_category1_idx` (`category_cat_id` ASC) VISIBLE,
  CONSTRAINT `fk_category_has_brand_brand1`
    FOREIGN KEY (`brand_brand_id`)
    REFERENCES `eshop`.`brand` (`brand_id`),
  CONSTRAINT `fk_category_has_brand_category1`
    FOREIGN KEY (`category_cat_id`)
    REFERENCES `eshop`.`category` (`cat_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `eshop`.`province`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `eshop`.`province` (
  `province_id` INT NOT NULL AUTO_INCREMENT,
  `province_name` VARCHAR(45) NULL DEFAULT NULL,
  PRIMARY KEY (`province_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 2
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `eshop`.`district`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `eshop`.`district` (
  `district_id` INT NOT NULL AUTO_INCREMENT,
  `district_name` VARCHAR(45) NULL DEFAULT NULL,
  `province_province_id` INT NOT NULL,
  PRIMARY KEY (`district_id`),
  INDEX `fk_district_province1_idx` (`province_province_id` ASC) VISIBLE,
  CONSTRAINT `fk_district_province1`
    FOREIGN KEY (`province_province_id`)
    REFERENCES `eshop`.`province` (`province_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 8
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `eshop`.`city`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `eshop`.`city` (
  `city_id` INT NOT NULL AUTO_INCREMENT,
  `city_name` VARCHAR(45) NULL DEFAULT NULL,
  `district_district_id` INT NOT NULL,
  PRIMARY KEY (`city_id`),
  INDEX `fk_city_district1_idx` (`district_district_id` ASC) VISIBLE,
  CONSTRAINT `fk_city_district1`
    FOREIGN KEY (`district_district_id`)
    REFERENCES `eshop`.`district` (`district_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 5
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `eshop`.`color`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `eshop`.`color` (
  `clr_id` INT NOT NULL AUTO_INCREMENT,
  `clr_name` VARCHAR(20) NULL DEFAULT NULL,
  PRIMARY KEY (`clr_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 6
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `eshop`.`condition`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `eshop`.`condition` (
  `condition_id` INT NOT NULL AUTO_INCREMENT,
  `condition_name` VARCHAR(20) NULL DEFAULT NULL,
  PRIMARY KEY (`condition_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 3
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `eshop`.`gender`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `eshop`.`gender` (
  `gender_id` INT NOT NULL AUTO_INCREMENT,
  `gender_name` VARCHAR(10) NULL DEFAULT NULL,
  PRIMARY KEY (`gender_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 3
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `eshop`.`model`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `eshop`.`model` (
  `model_id` INT NOT NULL AUTO_INCREMENT,
  `model_name` VARCHAR(50) NULL DEFAULT NULL,
  PRIMARY KEY (`model_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 6
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `eshop`.`model_has_brand`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `eshop`.`model_has_brand` (
  `model_model_id` INT NOT NULL,
  `brand_brand_id` INT NOT NULL,
  `id` INT NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`),
  INDEX `fk_model_has_brand_brand1_idx` (`brand_brand_id` ASC) VISIBLE,
  INDEX `fk_model_has_brand_model1_idx` (`model_model_id` ASC) VISIBLE,
  CONSTRAINT `fk_model_has_brand_brand1`
    FOREIGN KEY (`brand_brand_id`)
    REFERENCES `eshop`.`brand` (`brand_id`),
  CONSTRAINT `fk_model_has_brand_model1`
    FOREIGN KEY (`model_model_id`)
    REFERENCES `eshop`.`model` (`model_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 7
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `eshop`.`status`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `eshop`.`status` (
  `status_id` INT NOT NULL AUTO_INCREMENT,
  `status` VARCHAR(45) NULL DEFAULT NULL,
  PRIMARY KEY (`status_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 3
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `eshop`.`user`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `eshop`.`user` (
  `fname` VARCHAR(50) NOT NULL,
  `lname` VARCHAR(45) NOT NULL,
  `email` VARCHAR(100) NOT NULL,
  `password` VARCHAR(20) NOT NULL,
  `mobile` VARCHAR(10) NOT NULL,
  `joined_date` DATETIME NOT NULL,
  `verification_code` VARCHAR(20) NULL DEFAULT NULL,
  `gender_gender_id` INT NOT NULL,
  `status_status_id` INT NOT NULL,
  PRIMARY KEY (`email`),
  INDEX `fk_user_gender_idx` (`gender_gender_id` ASC) VISIBLE,
  INDEX `fk_user_status1_idx` (`status_status_id` ASC) VISIBLE,
  CONSTRAINT `fk_user_gender`
    FOREIGN KEY (`gender_gender_id`)
    REFERENCES `eshop`.`gender` (`gender_id`),
  CONSTRAINT `fk_user_status1`
    FOREIGN KEY (`status_status_id`)
    REFERENCES `eshop`.`status` (`status_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `eshop`.`product`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `eshop`.`product` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `price` DOUBLE NULL DEFAULT NULL,
  `qty` INT NULL DEFAULT NULL,
  `description` TEXT NULL DEFAULT NULL,
  `title` VARCHAR(100) NULL DEFAULT NULL,
  `datetime_added` DATETIME NULL DEFAULT NULL,
  `delivery_fee_colombo` DOUBLE NULL DEFAULT NULL,
  `delivery_fee_other` DOUBLE NULL DEFAULT NULL,
  `category_cat_id` INT NOT NULL,
  `model_has_brand_id` INT NOT NULL,
  `condition_condition_id` INT NOT NULL,
  `status_status_id` INT NOT NULL,
  `user_email` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `fk_product_category1_idx` (`category_cat_id` ASC) VISIBLE,
  INDEX `fk_product_model_has_brand1_idx` (`model_has_brand_id` ASC) VISIBLE,
  INDEX `fk_product_condition1_idx` (`condition_condition_id` ASC) VISIBLE,
  INDEX `fk_product_status1_idx` (`status_status_id` ASC) VISIBLE,
  INDEX `fk_product_user1_idx` (`user_email` ASC) VISIBLE,
  CONSTRAINT `fk_product_category1`
    FOREIGN KEY (`category_cat_id`)
    REFERENCES `eshop`.`category` (`cat_id`),
  CONSTRAINT `fk_product_condition1`
    FOREIGN KEY (`condition_condition_id`)
    REFERENCES `eshop`.`condition` (`condition_id`),
  CONSTRAINT `fk_product_model_has_brand1`
    FOREIGN KEY (`model_has_brand_id`)
    REFERENCES `eshop`.`model_has_brand` (`id`),
  CONSTRAINT `fk_product_status1`
    FOREIGN KEY (`status_status_id`)
    REFERENCES `eshop`.`status` (`status_id`),
  CONSTRAINT `fk_product_user1`
    FOREIGN KEY (`user_email`)
    REFERENCES `eshop`.`user` (`email`))
ENGINE = InnoDB
AUTO_INCREMENT = 8
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `eshop`.`product_has_color`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `eshop`.`product_has_color` (
  `product_id` INT NOT NULL,
  `color_clr_id` INT NOT NULL,
  INDEX `fk_product_has_color_color1_idx` (`color_clr_id` ASC) VISIBLE,
  INDEX `fk_product_has_color_product1_idx` (`product_id` ASC) VISIBLE,
  CONSTRAINT `fk_product_has_color_color1`
    FOREIGN KEY (`color_clr_id`)
    REFERENCES `eshop`.`color` (`clr_id`),
  CONSTRAINT `fk_product_has_color_product1`
    FOREIGN KEY (`product_id`)
    REFERENCES `eshop`.`product` (`id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `eshop`.`product_img`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `eshop`.`product_img` (
  `img_path` VARCHAR(100) NOT NULL,
  `product_id` INT NOT NULL,
  PRIMARY KEY (`img_path`),
  INDEX `fk_product_img_product1_idx` (`product_id` ASC) VISIBLE,
  CONSTRAINT `fk_product_img_product1`
    FOREIGN KEY (`product_id`)
    REFERENCES `eshop`.`product` (`id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `eshop`.`profile_img`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `eshop`.`profile_img` (
  `path` VARCHAR(100) NOT NULL,
  `user_email` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`path`),
  INDEX `fk_profile_img_user1_idx` (`user_email` ASC) VISIBLE,
  CONSTRAINT `fk_profile_img_user1`
    FOREIGN KEY (`user_email`)
    REFERENCES `eshop`.`user` (`email`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `eshop`.`recent`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `eshop`.`recent` (
  `r_id` INT NOT NULL AUTO_INCREMENT,
  `product_id` INT NOT NULL,
  `user_email` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`r_id`),
  INDEX `fk_recent_product1_idx` (`product_id` ASC) VISIBLE,
  INDEX `fk_recent_user1_idx` (`user_email` ASC) VISIBLE,
  CONSTRAINT `fk_recent_product1`
    FOREIGN KEY (`product_id`)
    REFERENCES `eshop`.`product` (`id`),
  CONSTRAINT `fk_recent_user1`
    FOREIGN KEY (`user_email`)
    REFERENCES `eshop`.`user` (`email`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `eshop`.`user_has_address`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `eshop`.`user_has_address` (
  `user_email` VARCHAR(100) NOT NULL,
  `city_city_id` INT NOT NULL,
  `address_id` INT NOT NULL AUTO_INCREMENT,
  `line1` TEXT NULL DEFAULT NULL,
  `line2` TEXT NULL DEFAULT NULL,
  `postal_code` VARCHAR(10) NULL DEFAULT NULL,
  PRIMARY KEY (`address_id`),
  INDEX `fk_user_has_city_city1_idx` (`city_city_id` ASC) VISIBLE,
  INDEX `fk_user_has_city_user1_idx` (`user_email` ASC) VISIBLE,
  CONSTRAINT `fk_user_has_city_city1`
    FOREIGN KEY (`city_city_id`)
    REFERENCES `eshop`.`city` (`city_id`),
  CONSTRAINT `fk_user_has_city_user1`
    FOREIGN KEY (`user_email`)
    REFERENCES `eshop`.`user` (`email`))
ENGINE = InnoDB
AUTO_INCREMENT = 3
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `eshop`.`watchlist`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `eshop`.`watchlist` (
  `w_id` INT NOT NULL AUTO_INCREMENT,
  `user_email` VARCHAR(100) NOT NULL,
  `product_id` INT NOT NULL,
  PRIMARY KEY USING BTREE (`w_id`),
  INDEX `fk_watchlist_user1_idx` (`user_email` ASC) VISIBLE,
  INDEX `fk_watchlist_product1_idx` (`product_id` ASC) VISIBLE,
  CONSTRAINT `fk_watchlist_product1`
    FOREIGN KEY (`product_id`)
    REFERENCES `eshop`.`product` (`id`),
  CONSTRAINT `fk_watchlist_user1`
    FOREIGN KEY (`user_email`)
    REFERENCES `eshop`.`user` (`email`))
ENGINE = InnoDB
AUTO_INCREMENT = 3
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `eshop`.`cart`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `eshop`.`cart` (
  `cart_id` INT NOT NULL AUTO_INCREMENT,
  `qty` INT NULL,
  `user_email` VARCHAR(100) NOT NULL,
  `product_id` INT NOT NULL,
  PRIMARY KEY (`cart_id`),
  INDEX `fk_cart_user1_idx` (`user_email` ASC) VISIBLE,
  INDEX `fk_cart_product1_idx` (`product_id` ASC) VISIBLE,
  CONSTRAINT `fk_cart_user1`
    FOREIGN KEY (`user_email`)
    REFERENCES `eshop`.`user` (`email`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_cart_product1`
    FOREIGN KEY (`product_id`)
    REFERENCES `eshop`.`product` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `eshop`.`invoice`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `eshop`.`invoice` (
  `invoice_id` INT NOT NULL AUTO_INCREMENT,
  `order_id` VARCHAR(20) NULL,
  `date` DATETIME NULL,
  `total` DOUBLE NULL,
  `qty` INT NULL,
  `status` INT NULL,
  `product_id` INT NOT NULL,
  `user_email` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`invoice_id`),
  INDEX `fk_invoice_product1_idx` (`product_id` ASC) VISIBLE,
  INDEX `fk_invoice_user1_idx` (`user_email` ASC) VISIBLE,
  CONSTRAINT `fk_invoice_product1`
    FOREIGN KEY (`product_id`)
    REFERENCES `eshop`.`product` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_invoice_user1`
    FOREIGN KEY (`user_email`)
    REFERENCES `eshop`.`user` (`email`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `eshop`.`feedback`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `eshop`.`feedback` (
  `feed_id` INT NOT NULL AUTO_INCREMENT,
  `type` INT NULL,
  `date` DATETIME NULL,
  `feed` VARCHAR(250) NULL,
  `product_id` INT NOT NULL,
  `user_email` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`feed_id`),
  INDEX `fk_feedback_product1_idx` (`product_id` ASC) VISIBLE,
  INDEX `fk_feedback_user1_idx` (`user_email` ASC) VISIBLE,
  CONSTRAINT `fk_feedback_product1`
    FOREIGN KEY (`product_id`)
    REFERENCES `eshop`.`product` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_feedback_user1`
    FOREIGN KEY (`user_email`)
    REFERENCES `eshop`.`user` (`email`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `eshop`.`chat`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `eshop`.`chat` (
  `chat_id` INT NOT NULL AUTO_INCREMENT,
  `content` TEXT NULL,
  `date_time` DATETIME NULL,
  `status` INT NULL,
  `from` VARCHAR(100) NOT NULL,
  `to` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`chat_id`),
  INDEX `fk_chat_user1_idx` (`from` ASC) VISIBLE,
  INDEX `fk_chat_user2_idx` (`to` ASC) VISIBLE,
  CONSTRAINT `fk_chat_user1`
    FOREIGN KEY (`from`)
    REFERENCES `eshop`.`user` (`email`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_chat_user2`
    FOREIGN KEY (`to`)
    REFERENCES `eshop`.`user` (`email`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `eshop`.`admin`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `eshop`.`admin` (
  `fname` VARCHAR(45) NULL,
  `lname` VARCHAR(45) NULL,
  `email` VARCHAR(100) NOT NULL,
  `vcode` VARCHAR(20) NULL,
  PRIMARY KEY (`email`))
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
