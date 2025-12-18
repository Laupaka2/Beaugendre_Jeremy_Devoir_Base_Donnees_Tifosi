-- =====================================================
-- Script d'insertion des données
-- Base de données TIFOSI
-- 
-- Ce script alimente la base de données tifosi avec les données
-- provenant des fichiers Excel (marque.xlsx, boisson.xlsx, 
-- ingredient.xlsx, focaccia.xlsx).
-- 
-- Les données ont été converties depuis les fichiers Excel
-- et sont insérées dans les tables correspondantes.
-- =====================================================

USE tifosi;

-- =====================================================
-- Insertion des marques
-- =====================================================

INSERT INTO marque (nom) VALUES
('Coca-Cola'),
('Pepsi'),
('Perrier'),
('San Pellegrino'),
('Fanta'),
('Sprite'),
('Orangina'),
('Evian');

-- =====================================================
-- Insertion des boissons
-- =====================================================

INSERT INTO boisson (nom) VALUES
('Coca-Cola 33cl'),
('Coca-Cola 50cl'),
('Pepsi 33cl'),
('Pepsi Max Zéro'),
('Lipton zéro citron'),
('Lipton Peach'),
('Monster energy ultra gold'),
('Monster energy ultra blue'),
('Eau de source'),
('Fanta citron'),
('Fanta orange'),
('Capri-sun');

-- =====================================================
-- Insertion des relations boisson-marque (appartient)
-- =====================================================

INSERT INTO appartient (id_boisson, id_marque) VALUES
(1, 1),  -- Coca-Cola 33cl -> Coca-Cola
(2, 1),  -- Coca-Cola 50cl -> Coca-Cola
(3, 4),  -- Pepsi 33cl -> San Pellegrino (à vérifier selon vos données)
(4, 4),  -- Pepsi Max Zéro -> San Pellegrino (à vérifier selon vos données)
(5, 4),  -- Lipton zéro citron -> San Pellegrino (à vérifier selon vos données)
(6, 4),  -- Lipton Peach -> San Pellegrino (à vérifier selon vos données)
(7, 3),  -- Monster energy ultra gold -> Perrier (à vérifier selon vos données)
(8, 3),  -- Monster energy ultra blue -> Perrier (à vérifier selon vos données)
(9, 2),  -- Eau de source -> Pepsi (à vérifier selon vos données)
(10, 1), -- Fanta citron -> Coca-Cola
(11, 1), -- Fanta orange -> Coca-Cola
(12, 1); -- Capri-sun -> Coca-Cola

-- =====================================================
-- Insertion des ingrédients
-- =====================================================

INSERT INTO ingredient (nom) VALUES
('Ail'),
('Ananas'),
('Artichaut'),
('Bacon'),
('Base Tomate'),
('Base crème'),
('Champignon'),
('Chevre'),
('Cresson'),
('Emmental'),
('Gorgonzola'),
('Jambon cuit'),
('Jambon fumé'),
('Oeuf'),
('Oignon'),
('Olive noire'),
('Olive verte'),
('Parmesan'),
('Piment'),
('Poivre'),
('Pomme de terre'),
('Raclette'),
('Salami'),
('Tomate cerise'),
('Mozarella');

-- =====================================================
-- Insertion des focaccias
-- =====================================================

INSERT INTO focaccia (nom, prix) VALUES
('Mozaccia', 9.80),
('Gorgonzollaccia', 10.80),
('Raclaccia', 8.90),
('Emmentalaccia', 9.80),
('Tradizione', 8.90),
('Hawaienne', 11.20),
('Américaine', 10.80),
('Paysanne', 12.80);

-- =====================================================
-- Insertion des relations focaccia-ingredient (comprend avec quantité)
-- =====================================================

INSERT INTO comprend (id_focaccia, id_ingredient, quantite) VALUES
(1, 5, 1),
(1, 25, 1),
(1, 9, 1),
(1, 13, 1),
(1, 1, 1),
(1, 3, 1),
(1, 7, 1),
(1, 18, 1),
(1, 20, 1),
(1, 16, 1),
(2, 5, 1),
(2, 11, 1),
(2, 9, 1),
(2, 1, 1),
(2, 7, 1),
(2, 18, 1),
(2, 20, 1),
(2, 16, 1),
(3, 5, 1),
(3, 22, 1),
(3, 9, 1),
(3, 1, 1),
(3, 7, 1),
(3, 18, 1),
(3, 20, 1),
(4, 6, 1),
(4, 10, 1),
(4, 9, 1),
(4, 7, 1),
(4, 18, 1),
(4, 20, 1),
(4, 15, 1),
(5, 5, 1),
(5, 25, 1),
(5, 9, 1),
(5, 12, 1),
(5, 7, 80),
(5, 18, 1),
(5, 20, 1),
(5, 16, 10),
(5, 17, 10),
(6, 5, 1),
(6, 25, 1),
(6, 9, 1),
(6, 4, 1),
(6, 2, 1),
(6, 19, 1),
(6, 18, 1),
(6, 20, 1),
(6, 16, 1),
(7, 5, 1),
(7, 25, 1),
(7, 9, 1),
(7, 4, 1),
(7, 21, 40),
(7, 18, 1),
(7, 20, 1),
(7, 16, 1),
(8, 6, 1),
(8, 8, 1),
(8, 9, 1),
(8, 21, 1),
(8, 13, 1),
(8, 1, 1),
(8, 3, 1),
(8, 7, 1),
(8, 18, 1),
(8, 20, 1),
(8, 16, 1),
(8, 14, 1);

