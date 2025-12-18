-- =====================================================
-- Script d'installation complète
-- Base de données TIFOSI
-- 
-- Ce script exécute tous les scripts nécessaires
-- dans le bon ordre pour une installation complète
-- =====================================================

-- Source des scripts individuels
-- Note : Cette approche fonctionne en ligne de commande MySQL
-- Pour phpMyAdmin, exécutez les fichiers séparément dans l'ordre

-- Étape 1 : Création du schéma
SOURCE 01_creation_schema.sql;

-- Étape 2 : Insertion des données
SOURCE 02_insertion_donnees.sql;

-- Étape 3 : Requêtes de test (optionnel)
SOURCE 03_requetes_test.sql;

-- =====================================================
-- Fin de l'installation
-- =====================================================
