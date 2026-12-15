-- Active: 1797292613751@@127.0.0.1@3306@parkolo_kezelo
CREATE DATABASE `parkolo_kezelo`
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

CREATE TABLE `SZERVEZET` (
    `Szervezet_ID` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    `Nev` VARCHAR(150) NOT NULL
);

CREATE TABLE `PARKOLO` (
    `Parkolo_ID` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `Szervezet_ID` INT UNSIGNED NOT NULL,
    `Cim` VARCHAR(255) NOT NULL,
    `Osszes_hely` INT UNSIGNED NOT NULL,
    `Perc_dij` INT UNSIGNED NOT NULL,
    `Kihajtasi_turelem` INT UNSIGNED NOT NULL,
    `Kijarat_szint` INT NOT NULL,
    CONSTRAINT `fk_parkolo_szervezet`
        FOREIGN KEY (`Szervezet_ID`)
        REFERENCES `SZERVEZET` (`Szervezet_ID`)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE `ELLENORZOPONT` (
    `Ellenorzopont_ID` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    `Parkolo_ID` INT UNSIGNED NOT NULL,
    `Honnan_szint` INT NULL DEFAULT NULL,
    `Hova_szint` INT NULL DEFAULT NULL,
    `Sorompo_mod` ENUM('AUTO', 'NYITVA', 'ZARVA') NULL DEFAULT NULL,
    CONSTRAINT `fk_ellenorzopont_parkolo`
        FOREIGN KEY (`Parkolo_ID`)
        REFERENCES `PARKOLO` (`Parkolo_ID`)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE `KIOSZK` (
    `Kioszk_ID` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    `Parkolo_ID` INT UNSIGNED NOT NULL,
    `Token` VARCHAR(255) NOT NULL,
    CONSTRAINT `uq_kioszk_token` UNIQUE (`Token`),
    CONSTRAINT `fk_kioszk_parkolo`
        FOREIGN KEY (`Parkolo_ID`)
        REFERENCES `PARKOLO` (`Parkolo_ID`)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE `AUTO` (
    `Auto_ID` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    `Rendszam` VARCHAR(20) NOT NULL,
    `Orszag` VARCHAR(100) NOT NULL,
    `Marka` VARCHAR(100) NULL DEFAULT NULL,
    `Tipus` VARCHAR(100) NULL DEFAULT NULL,
    CONSTRAINT `uq_auto_rendszam_orszag` UNIQUE (`Rendszam`, `Orszag`)
);

CREATE TABLE `FELHASZNALO` (
    `Felhasznalo_ID` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    `Email` VARCHAR(254) NOT NULL,
    `Teljes_nev` VARCHAR(150) NOT NULL,
    `Jelszo_hash` VARCHAR(255) NOT NULL,
    `Letrehozva` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `Utolso_bejelentkezes` DATETIME NULL DEFAULT NULL,
    CONSTRAINT `uq_felhasznalo_email` UNIQUE (`Email`)
);

CREATE TABLE `BERLET_TIPUS` (
    `Tipus_ID` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    `Parkolo_ID` INT UNSIGNED NOT NULL,
    `Nev` VARCHAR(150) NOT NULL,
    `Napok` INT UNSIGNED NOT NULL,
    `Ar` INT UNSIGNED NOT NULL,
    CONSTRAINT `fk_berlet_tipus_parkolo`
        FOREIGN KEY (`Parkolo_ID`)
        REFERENCES `PARKOLO` (`Parkolo_ID`)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE `ADMIN` (
    `Admin_ID` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    `Szervezet_ID` INT UNSIGNED NULL DEFAULT NULL,
    `Email` VARCHAR(254) NOT NULL,
    `Nev` VARCHAR(150) NULL DEFAULT NULL,
    `Jelszo_hash` VARCHAR(255) NULL DEFAULT NULL,
    `Fo_admin` BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT `uq_admin_email` UNIQUE (`Email`),
    CONSTRAINT `fk_admin_szervezet`
        FOREIGN KEY (`Szervezet_ID`)
        REFERENCES `SZERVEZET` (`Szervezet_ID`)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

CREATE TABLE `ADMIN_PARKOLO` (
    `Admin_ID` INT UNSIGNED NOT NULL,
    `Parkolo_ID` INT UNSIGNED NOT NULL,
    PRIMARY KEY (`Admin_ID`, `Parkolo_ID`),
    CONSTRAINT `fk_admin_parkolo_admin`
        FOREIGN KEY (`Admin_ID`)
        REFERENCES `ADMIN` (`Admin_ID`)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT `fk_admin_parkolo_parkolo`
        FOREIGN KEY (`Parkolo_ID`)
        REFERENCES `PARKOLO` (`Parkolo_ID`)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE `PARKOLAS` (
    `Parkolas_ID` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    `Auto_ID` INT UNSIGNED NOT NULL,
    `Parkolo_ID` INT UNSIGNED NOT NULL,
    `Behajtas` DATETIME NOT NULL,
    `Kihajtas` DATETIME NULL DEFAULT NULL,
    `Max_tavolsag` INT UNSIGNED NOT NULL DEFAULT 0,
    `Dij` INT UNSIGNED NULL DEFAULT NULL,
    `Fizetve` BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT `fk_parkolas_auto`
        FOREIGN KEY (`Auto_ID`)
        REFERENCES `AUTO` (`Auto_ID`)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT `fk_parkolas_parkolo`
        FOREIGN KEY (`Parkolo_ID`)
        REFERENCES `PARKOLO` (`Parkolo_ID`)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE `BERLET` (
    `Berlet_ID` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    `Felhasznalo_ID` INT UNSIGNED NOT NULL,
    `Auto_ID` INT UNSIGNED NOT NULL,
    `Tipus_ID` INT UNSIGNED NOT NULL,
    `Kezdet` DATETIME NOT NULL,
    `Lejarat` DATETIME NOT NULL,
    `Ar` INT UNSIGNED NOT NULL,
    `Statusz` ENUM('FUGGOBEN', 'AKTIV') NOT NULL,
    `Stripe_ID` VARCHAR(255) NULL DEFAULT NULL,
    CONSTRAINT `fk_berlet_felhasznalo`
        FOREIGN KEY (`Felhasznalo_ID`)
        REFERENCES `FELHASZNALO` (`Felhasznalo_ID`)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT `fk_berlet_auto`
        FOREIGN KEY (`Auto_ID`)
        REFERENCES `AUTO` (`Auto_ID`)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT `fk_berlet_tipus`
        FOREIGN KEY (`Tipus_ID`)
        REFERENCES `BERLET_TIPUS` (`Tipus_ID`)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE `ADMIN_NAPLOZAS` (
    `Naplozas_ID` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    `Admin_ID` INT UNSIGNED NOT NULL,
    `Idopont` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `Reszletek` TEXT NOT NULL,
    CONSTRAINT `fk_admin_naplozas_admin`
        FOREIGN KEY (`Admin_ID`)
        REFERENCES `ADMIN` (`Admin_ID`)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);
