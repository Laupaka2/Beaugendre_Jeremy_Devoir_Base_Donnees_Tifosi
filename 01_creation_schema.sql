-- =====================================================
-- Script de création de la base de données TIFOSI
-- =====================================================

-- Création de la base de données
CREATE DATABASE tifosi
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

-- Utilisation de la base de données
USE tifosi;

-- =====================================================
-- Création de l'utilisateur et attribution des droits
-- =====================================================

-- Création de l'utilisateur avec mot de passe
CREATE USER 'tifosi'@'localhost' IDENTIFIED BY 'test123';

-- Attribution de tous les droits sur la base de données tifosi
GRANT ALL PRIVILEGES ON tifosi.* TO 'tifosi'@'localhost';

-- Application des privilèges
FLUSH PRIVILEGES;

-- =====================================================
-- Création des tables
-- =====================================================

-- Table : marque
-- Stocke les marques des boissons
CREATE TABLE marque (
    id_marque INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table : boisson
-- Stocke les boissons
CREATE TABLE boisson (
    id_boisson INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table : appartient (relation boisson-marque)
-- Table de liaison entre boisson et marque
CREATE TABLE appartient (
    id_boisson INT NOT NULL,
    id_marque INT NOT NULL,
    PRIMARY KEY (id_boisson, id_marque),
    FOREIGN KEY (id_boisson) REFERENCES boisson(id_boisson) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (id_marque) REFERENCES marque(id_marque) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table : menu
-- Stocke les menus
CREATE TABLE menu (
    id_menu INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prix DECIMAL(5,2) NOT NULL CHECK (prix >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table : focaccia
-- Stocke les différentes focaccias proposées
CREATE TABLE focaccia (
    id_focaccia INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL UNIQUE,
    prix DECIMAL(5,2) NOT NULL CHECK (prix >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table : ingredient
-- Stocke les ingrédients disponibles
CREATE TABLE ingredient (
    id_ingredient INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table : contient (relation menu-boisson)
-- Table de liaison entre menu et boisson
CREATE TABLE contient (
    id_menu INT NOT NULL,
    id_boisson INT NOT NULL,
    PRIMARY KEY (id_menu, id_boisson),
    FOREIGN KEY (id_menu) REFERENCES menu(id_menu) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (id_boisson) REFERENCES boisson(id_boisson) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table : est_constitué (relation menu-focaccia)
-- Table de liaison entre menu et focaccia
CREATE TABLE est_constitué (
    id_menu INT NOT NULL,
    id_focaccia INT NOT NULL,
    PRIMARY KEY (id_menu, id_focaccia),
    FOREIGN KEY (id_menu) REFERENCES menu(id_menu) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (id_focaccia) REFERENCES focaccia(id_focaccia) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table : comprend (relation focaccia-ingredient avec quantité)
-- Table de liaison entre focaccia et ingredient avec la quantité
CREATE TABLE comprend (
    id_focaccia INT NOT NULL,
    id_ingredient INT NOT NULL,
    quantite INT NOT NULL CHECK (quantite > 0),
    PRIMARY KEY (id_focaccia, id_ingredient),
    FOREIGN KEY (id_focaccia) REFERENCES focaccia(id_focaccia) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (id_ingredient) REFERENCES ingredient(id_ingredient) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table : client
-- Stocke les informations des clients
CREATE TABLE client (
    id_client INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL,
    code_postal INT NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table : achete (relation menu-client)
-- Table de liaison entre menu et client avec la date d'achat
CREATE TABLE achete (
    id_menu INT NOT NULL,
    id_client INT NOT NULL,
    date_achat DATE NOT NULL,
    PRIMARY KEY (id_menu, id_client, date_achat),
    FOREIGN KEY (id_menu) REFERENCES menu(id_menu) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (id_client) REFERENCES client(id_client) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;