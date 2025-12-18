-- =====================================================
-- Script de requêtes de test
-- Base de données TIFOSI
-- =====================================================

USE tifosi;

-- =====================================================
-- REQUÊTE 1
-- But : Afficher la liste des noms des focaccias par ordre alphabétique croissant
-- =====================================================

SELECT nom
FROM focaccia
ORDER BY nom ASC;

-- Résultat attendu : Liste de toutes les focaccias triées alphabétiquement

-- =====================================================
-- REQUÊTE 2
-- But : Afficher le nombre total d'ingrédients
-- =====================================================

SELECT COUNT(*) AS nombre_total_ingredients
FROM ingredient;

-- Résultat attendu : Le nombre total d'ingrédients dans la base
-- Exemple : 21

-- =====================================================
-- REQUÊTE 3
-- But : Afficher le prix moyen des focaccias
-- =====================================================

SELECT ROUND(AVG(prix), 2) AS prix_moyen_focaccias
FROM focaccia;

-- Résultat attendu : Le prix moyen des focaccias arrondi à 2 décimales
-- Exemple : 9.19

-- =====================================================
-- REQUÊTE 4
-- But : Afficher la liste des boissons avec leur marque, triée par nom de boisson
-- =====================================================

SELECT b.nom AS nom_boisson, m.nom AS nom_marque
FROM boisson b
INNER JOIN appartient a ON b.id_boisson = a.id_boisson
INNER JOIN marque m ON a.id_marque = m.id_marque
ORDER BY b.nom ASC;

-- Résultat attendu : Liste de toutes les boissons avec leur marque associée, triée par nom de boisson
-- Exemple : 
-- Coca-Cola 33cl | Coca-Cola
-- Coca-Cola 50cl | Coca-Cola
-- Evian 50cl | Evian
-- etc.

-- =====================================================
-- REQUÊTE 5
-- But : Afficher la liste des ingrédients pour une Raclaccia
-- =====================================================

SELECT i.nom AS ingredient
FROM ingredient i
INNER JOIN comprend c ON i.id_ingredient = c.id_ingredient
INNER JOIN focaccia f ON c.id_focaccia = f.id_focaccia
WHERE f.nom = 'Raclaccia'
ORDER BY i.nom ASC;

-- Résultat attendu : Liste des ingrédients de la Raclaccia
-- Exemple : Champignon, Jambon, Mozzarella, Tomate

-- =====================================================
-- REQUÊTE 6
-- But : Afficher le nom et le nombre d'ingrédients pour chaque focaccia
-- =====================================================

SELECT f.nom AS nom_focaccia, COUNT(c.id_ingredient) AS nombre_ingredients
FROM focaccia f
LEFT JOIN comprend c ON f.id_focaccia = c.id_focaccia
GROUP BY f.id_focaccia, f.nom
ORDER BY f.nom ASC;

-- Résultat attendu : Pour chaque focaccia, son nom et le nombre d'ingrédients
-- Exemple :
-- Margherita | 3
-- Napolitaine | 5
-- Pesto | 4
-- etc.

-- =====================================================
-- REQUÊTE 7
-- But : Afficher le nom de la focaccia qui a le plus d'ingrédients
-- =====================================================

SELECT f.nom AS nom_focaccia, COUNT(c.id_ingredient) AS nombre_ingredients
FROM focaccia f
INNER JOIN comprend c ON f.id_focaccia = c.id_focaccia
GROUP BY f.id_focaccia, f.nom
ORDER BY nombre_ingredients DESC
LIMIT 1;

-- Résultat attendu : La focaccia avec le plus d'ingrédients
-- Exemple : Napolitaine | 5

-- =====================================================
-- REQUÊTE 8
-- But : Afficher la liste des focaccia qui contiennent de l'ail
-- =====================================================

SELECT DISTINCT f.nom AS nom_focaccia
FROM focaccia f
INNER JOIN comprend c ON f.id_focaccia = c.id_focaccia
INNER JOIN ingredient i ON c.id_ingredient = i.id_ingredient
WHERE i.nom = 'Ail'
ORDER BY f.nom ASC;

-- Résultat attendu : Liste des focaccias contenant de l'ail
-- Exemple : Napolitaine, Provençale

-- =====================================================
-- REQUÊTE 9
-- But : Afficher la liste des ingrédients inutilisés
-- =====================================================

SELECT i.id_ingredient, i.nom AS ingredient_inutilise
FROM ingredient i
LEFT JOIN comprend c ON i.id_ingredient = c.id_ingredient
WHERE c.id_ingredient IS NULL
ORDER BY i.nom ASC;

-- Résultat attendu : Liste des ingrédients qui ne sont utilisés dans aucune focaccia
-- Exemple : Huile d'olive, Poivre, Sel (si non utilisés)

-- =====================================================
-- REQUÊTE 10
-- But : Afficher la liste des focaccia qui n'ont pas de champignons
-- =====================================================

SELECT f.nom AS nom_focaccia
FROM focaccia f
WHERE f.id_focaccia NOT IN (
    SELECT DISTINCT c.id_focaccia
    FROM comprend c
    INNER JOIN ingredient i ON c.id_ingredient = i.id_ingredient
    WHERE i.nom = 'Champignon'
)
ORDER BY f.nom ASC;

-- Résultat attendu : Liste des focaccias qui ne contiennent pas de champignons
-- Exemple : Margherita, Napolitaine, Pesto, Provençale, Quatre Fromages, Végétarienne
