-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema Libreria
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema Libreria
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `Libreria` DEFAULT CHARACTER SET utf8 ;
USE `Libreria` ;

-- -----------------------------------------------------
-- Table `Libreria`.`empleado`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `Libreria`.`empleado` (
  `idempleado` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(45) NULL,
  `apellido` VARCHAR(45) NULL,
  `carnetidentidad` INT NULL,
  `contrasenia` VARCHAR(45) NULL,
  PRIMARY KEY (`idempleado`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `Libreria`.`estudiante`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `Libreria`.`estudiante` (
  `idestudiante` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(45) NULL,
  `apellido` VARCHAR(45) NULL,
  `curso` VARCHAR(45) NULL,
  `numtelefono` INT NULL,
  `contrasenia` VARCHAR(45) NULL,
  PRIMARY KEY (`idestudiante`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `Libreria`.`productos`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `Libreria`.`productos` (
  `idproductos` INT NOT NULL,
  `nombre` VARCHAR(45) NULL,
  `stock` VARCHAR(45) NULL,
  `precio` INT NULL,
  PRIMARY KEY (`idproductos`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `Libreria`.`registrocompras`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `Libreria`.`registrocompras` (
  `idregistrocompras` INT NOT NULL,
  `productocomprado` VARCHAR(45) NULL,
  `estudiante` VARCHAR(45) NULL,
  `precio` INT NULL,
  `fecha` DATE NULL,
  `productos_idproductos` INT NOT NULL,
  PRIMARY KEY (`idregistrocompras`, `productos_idproductos`),
  INDEX `fk_registrocompras_productos1_idx` (`productos_idproductos` ASC) VISIBLE,
  CONSTRAINT `fk_registrocompras_productos1`
    FOREIGN KEY (`productos_idproductos`)
    REFERENCES `Libreria`.`productos` (`idproductos`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `Libreria`.`estudiante_has_estudiante`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `Libreria`.`estudiante_has_estudiante` (
  `estudiante_idestudiante` INT NOT NULL,
  `estudiante_idestudiante1` INT NOT NULL,
  PRIMARY KEY (`estudiante_idestudiante`, `estudiante_idestudiante1`),
  INDEX `fk_estudiante_has_estudiante_estudiante1_idx` (`estudiante_idestudiante1` ASC) VISIBLE,
  INDEX `fk_estudiante_has_estudiante_estudiante_idx` (`estudiante_idestudiante` ASC) VISIBLE,
  CONSTRAINT `fk_estudiante_has_estudiante_estudiante`
    FOREIGN KEY (`estudiante_idestudiante`)
    REFERENCES `Libreria`.`estudiante` (`idestudiante`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_estudiante_has_estudiante_estudiante1`
    FOREIGN KEY (`estudiante_idestudiante1`)
    REFERENCES `Libreria`.`estudiante` (`idestudiante`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `Libreria`.`estudiante_has_productos`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `Libreria`.`estudiante_has_productos` (
  `estudiante_idestudiante` INT NOT NULL,
  `productos_idproductos` INT NOT NULL,
  PRIMARY KEY (`estudiante_idestudiante`, `productos_idproductos`),
  INDEX `fk_estudiante_has_productos_productos1_idx` (`productos_idproductos` ASC) VISIBLE,
  INDEX `fk_estudiante_has_productos_estudiante1_idx` (`estudiante_idestudiante` ASC) VISIBLE,
  CONSTRAINT `fk_estudiante_has_productos_estudiante1`
    FOREIGN KEY (`estudiante_idestudiante`)
    REFERENCES `Libreria`.`estudiante` (`idestudiante`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_estudiante_has_productos_productos1`
    FOREIGN KEY (`productos_idproductos`)
    REFERENCES `Libreria`.`productos` (`idproductos`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `Libreria`.``
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `Libreria`.`` (
  `` INT NULL,
  `` INT NULL,
  INDEX `fk_estudiante_has_deudaspendientes_deudaspendientes1_idx` (`` ASC) VISIBLE,
  INDEX `fk_estudiante_has_deudaspendientes_estudiante1_idx` (`` ASC) VISIBLE,
  CONSTRAINT `fk_estudiante_has_deudaspendientes_estudiante1`
    FOREIGN KEY (``)
    REFERENCES `Libreria`.`estudiante` (`idestudiante`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_estudiante_has_deudaspendientes_deudaspendientes1`
    FOREIGN KEY (``)
    REFERENCES `Libreria`.`` (``)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;