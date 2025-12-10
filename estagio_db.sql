-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLDaluno_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema estagios
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema estagios
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `estagios` DEFAULT CHARACTER SET utf8 ;
USE `estagios` ;

-- -----------------------------------------------------
-- Table `estagios`.`Aluno`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `estagios`.`Aluno` (
  `idAluno` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(45) NULL,
  `matricula` VARCHAR(45) NULL,
  `curso` VARCHAR(45) NULL,
  `email` VARCHAR(45) NULL,
  PRIMARY KEY (`idAluno`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `estagios`.`Estagio`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `estagios`.`Estagio` (
  `idEstagio` INT NOT NULL AUTO_INCREMENT,
  `dataInicio` DATE NULL,
  `dataFim` DATE NULL,
  `supervisor` VARCHAR(45) NOT NULL,
  `idAluno` INT NOT NULL,
  PRIMARY KEY (`idEstagio`),
  INDEX `fk_Estagio_Aluno_idx` (`idAluno` ASC) VISIBLE,
  CONSTRAINT `fk_Estagio_Aluno`
    FOREIGN KEY (`idAluno`)
    REFERENCES `estagios`.`Aluno` (`idAluno`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `estagios`.`Avaliacao`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `estagios`.`Avaliacao` (
  `idAvaliacao` INT NOT NULL AUTO_INCREMENT,
  `notaSupervisor` FLOAT NULL,
  `notaOrientador` FLOAT NULL,
  `comentarios` VARCHAR(45) NULL,
  `data` DATE NULL,
  `idEstagio` INT NOT NULL,
  PRIMARY KEY (`idAvaliacao`),
  INDEX `fk_Avaliacao_Estagio1_idx` (`idEstagio` ASC) VISIBLE,
  CONSTRAINT `fk_Avaliacao_Estagio1`
    FOREIGN KEY (`idEstagio`)
    REFERENCES `estagios`.`Estagio` (`idEstagio`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `estagios`.`Orientador`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `estagios`.`Orientador` (
  `idOrientador` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(45) NULL,
  `siape` VARCHAR(45) NULL,
  `departamento` VARCHAR(45) NULL,
  PRIMARY KEY (`idOrientador`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `estagios`.`Orientador_has_Estagio`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `estagios`.`Orientador_has_Estagio` (
  `idOrientador` INT NOT NULL,
  `idEstagio` INT NOT NULL,
  PRIMARY KEY (`idOrientador`, `idEstagio`),
  INDEX `fk_Orientador_has_Estagio_Estagio1_idx` (`idEstagio` ASC) VISIBLE,
  INDEX `fk_Orientador_has_Estagio_Orientador1_idx` (`idOrientador` ASC) VISIBLE,
  CONSTRAINT `fk_Orientador_has_Estagio_Orientador1`
    FOREIGN KEY (`idOrientador`)
    REFERENCES `estagios`.`Orientador` (`idOrientador`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Orientador_has_Estagio_Estagio1`
    FOREIGN KEY (`idEstagio`)
    REFERENCES `estagios`.`Estagio` (`idEstagio`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
