-- ========================================
-- 01_create_schema.sql
-- Projet : Tifosi (MySQL)
-- Objectif : créer la base + utilisateur + schéma (tables/contraintes)
-- Source : MCD fourni dans l'énoncé
-- ========================================

DROP DATABASE IF EXISTS tifosi;

-- Créer la base
CREATE DATABASE tifosi
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_general_ci;

USE tifosi;


CREATE USER IF NOT EXISTS 'tifosi'@'localhost'
  IDENTIFIED BY 'ChangeMe_2026!';

GRANT ALL PRIVILEGES ON tifosi.* TO 'tifosi'@'localhost';
FLUSH PRIVILEGES;

-- ========================================
-- TABLES
-- ========================================

-- Table INGREDIENT
CREATE TABLE ingredient (
  id_ingredient INT PRIMARY KEY,
  nom VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- Table FOCACCIA
CREATE TABLE focaccia (
  id_focaccia INT PRIMARY KEY,
  nom VARCHAR(50) NOT NULL,
  prix DECIMAL(5,2) NOT NULL CHECK (prix >= 0)
) ENGINE=InnoDB;

-- Relation "comprend" : focaccia <-> ingredient (N-N) + quantité
CREATE TABLE comprend (
  id_focaccia INT NOT NULL,
  id_ingredient INT NOT NULL,
  quantite INT NOT NULL CHECK (quantite > 0),
  PRIMARY KEY (id_focaccia, id_ingredient),
  CONSTRAINT fk_comprend_focaccia
    FOREIGN KEY (id_focaccia) REFERENCES focaccia(id_focaccia)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_comprend_ingredient
    FOREIGN KEY (id_ingredient) REFERENCES ingredient(id_ingredient)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Table MARQUE
CREATE TABLE marque (
  id_marque INT PRIMARY KEY,
  nom VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- Table BOISSON (appartient à 1 marque)
CREATE TABLE boisson (
  id_boisson INT PRIMARY KEY,
  nom VARCHAR(50) NOT NULL,
  id_marque INT NOT NULL,
  CONSTRAINT fk_boisson_marque
    FOREIGN KEY (id_marque) REFERENCES marque(id_marque)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Table MENU (est constitué de 1 focaccia)
CREATE TABLE menu (
  id_menu INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(50) NOT NULL,
  prix DECIMAL(5,2) NOT NULL CHECK (prix >= 0),
  id_focaccia INT NOT NULL,
  CONSTRAINT fk_menu_focaccia
    FOREIGN KEY (id_focaccia) REFERENCES focaccia(id_focaccia)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Relation "contient" : menu <-> boisson (N-N)
CREATE TABLE contient (
  id_menu INT NOT NULL,
  id_boisson INT NOT NULL,
  PRIMARY KEY (id_menu, id_boisson),
  CONSTRAINT fk_contient_menu
    FOREIGN KEY (id_menu) REFERENCES menu(id_menu)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_contient_boisson
    FOREIGN KEY (id_boisson) REFERENCES boisson(id_boisson)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Table CLIENT
CREATE TABLE client (
  id_client INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(50) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  code_postal INT NOT NULL CHECK (code_postal BETWEEN 0 AND 99999)
) ENGINE=InnoDB;

-- Relation "achète" : client <-> menu (N-N) + date_achat
CREATE TABLE achete (
  id_client INT NOT NULL,
  id_menu INT NOT NULL,
  date_achat DATE NOT NULL,
  PRIMARY KEY (id_client, id_menu, date_achat),
  CONSTRAINT fk_achete_client
    FOREIGN KEY (id_client) REFERENCES client(id_client)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_achete_menu
    FOREIGN KEY (id_menu) REFERENCES menu(id_menu)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;
