#!/usr/bin/env node
/**
 * Script pour convertir les fichiers Excel en script SQL d'insertion
 * Base de données TIFOSI
 * 
 * Utilisation :
 *   node convert_excel_to_sql.js
 * 
 * Prérequis :
 *   npm install xlsx
 */

const fs = require('fs');
const path = require('path');
const XLSX = require('xlsx');

// Chemin du dossier du projet
const projectDir = __dirname;

// Fichiers Excel à lire
const excelFiles = {
    'marque': 'marque.xlsx',
    'boisson': 'boisson.xlsx',
    'ingredient': 'ingredient.xlsx',
    'focaccia': 'focaccia.xlsx'
};

function convertExcelToSQL() {
    console.log('🔄 Conversion des fichiers Excel en SQL...\n');
    
    const sqlContent = [];
    sqlContent.push('-- =====================================================');
    sqlContent.push('-- Script d\'insertion des données');
    sqlContent.push('-- Base de données TIFOSI');
    sqlContent.push('-- Généré automatiquement à partir des fichiers Excel');
    sqlContent.push('-- =====================================================\n');
    sqlContent.push('USE tifosi;\n');
    
    // Dictionnaire pour stocker les IDs générés
    const ids = {};
    
    // Traitement de chaque fichier Excel
    for (const [tableName, excelFile] of Object.entries(excelFiles)) {
        const filePath = path.join(projectDir, excelFile);
        
        if (!fs.existsSync(filePath)) {
            console.log(`⚠️  Fichier non trouvé : ${excelFile}`);
            console.log(`   Placez le fichier dans : ${projectDir}\n`);
            continue;
        }
        
        try {
            console.log(`📖 Lecture de ${excelFile}...`);
            const workbook = XLSX.readFile(filePath);
            const sheetName = workbook.SheetNames[0];
            const worksheet = workbook.Sheets[sheetName];
            const data = XLSX.utils.sheet_to_json(worksheet, { header: 1 });
            
            if (data.length === 0) {
                console.log(`   ⚠️  Fichier vide : ${excelFile}\n`);
                continue;
            }
            
            // Afficher les colonnes pour debug
            const headers = data[0] || [];
            console.log(`   Colonnes trouvées : ${headers.join(', ')}`);
            
            sqlContent.push('\n-- =====================================================');
            sqlContent.push(`-- Insertion des ${tableName}s`);
            sqlContent.push('-- =====================================================\n');
            
            // Générer les INSERT selon la table
            if (tableName === 'marque') {
                const inserts = generateMarqueInserts(data);
                sqlContent.push(...inserts);
                // Créer le mapping nom -> id pour les marques
                ids['marque'] = {};
                data.slice(1).forEach((row, idx) => {
                    const nom = row[0] || row[1] || '';
                    if (nom && nom.toString().trim() !== '') {
                        ids['marque'][nom.toString().trim()] = idx + 1;
                    }
                });
            } else if (tableName === 'boisson') {
                const inserts = generateBoissonInserts(data);
                sqlContent.push(...inserts);
                // Créer le mapping nom -> id pour les boissons
                ids['boisson'] = {};
                data.slice(1).forEach((row, idx) => {
                    const nom = row[0] || row[1] || '';
                    if (nom && nom.toString().trim() !== '') {
                        ids['boisson'][nom.toString().trim()] = idx + 1;
                    }
                });
                
                // Générer les relations boisson-marque (appartient)
                sqlContent.push('\n-- =====================================================');
                sqlContent.push('-- Insertion des relations boisson-marque (appartient)');
                sqlContent.push('-- =====================================================\n');
                const appartientInserts = generateAppartientInserts(data, ids['marque'] || {}, ids['boisson'] || {});
                sqlContent.push(...appartientInserts);
            } else if (tableName === 'ingredient') {
                const inserts = generateIngredientInserts(data);
                sqlContent.push(...inserts);
                // Créer le mapping nom -> id pour les ingrédients
                ids['ingredient'] = {};
                data.slice(1).forEach((row, idx) => {
                    const nom = row[0] || row[1] || '';
                    if (nom && nom.toString().trim() !== '') {
                        ids['ingredient'][nom.toString().trim()] = idx + 1;
                    }
                });
            } else if (tableName === 'focaccia') {
                const inserts = generateFocacciaInserts(data);
                sqlContent.push(...inserts);
                // Créer le mapping nom -> id pour les focaccias
                ids['focaccia'] = {};
                data.slice(1).forEach((row, idx) => {
                    const nom = row[0] || row[1] || '';
                    if (nom && nom.toString().trim() !== '') {
                        ids['focaccia'][nom.toString().trim()] = idx + 1;
                    }
                });
                
                // Si le fichier focaccia contient aussi les relations avec les ingrédients
                const headers = data[0] || [];
                const hasIngredients = headers.some(h => 
                    h && (h.toString().toLowerCase().includes('ingrédient') || 
                         h.toString().toLowerCase().includes('ingredient'))
                );
                
                if (hasIngredients) {
                    sqlContent.push('\n-- =====================================================');
                    sqlContent.push('-- Insertion des relations focaccia-ingredient');
                    sqlContent.push('-- =====================================================\n');
                    const relationInserts = generateFocacciaIngredientRelations(data, ids);
                    sqlContent.push(...relationInserts);
                }
            }
            
            console.log(`✅ ${excelFile} traité avec succès\n`);
        } catch (error) {
            console.log(`❌ Erreur lors du traitement de ${excelFile}: ${error.message}\n`);
            continue;
        }
    }
    
    sqlContent.push('\n-- =====================================================');
    sqlContent.push('-- Fin du script d\'insertion');
    sqlContent.push('-- =====================================================\n');
    
    // Écrire le fichier SQL
    const outputFile = path.join(projectDir, '02_insertion_donnees.sql');
    fs.writeFileSync(outputFile, sqlContent.join('\n'), 'utf8');
    
    console.log(`✅ Script SQL généré : ${outputFile}`);
    console.log('\n✅ Conversion terminée !');
}

function generateMarqueInserts(data) {
    const sql = [];
    sql.push('INSERT INTO marque (nom) VALUES');
    
    const values = [];
    // Utiliser la première colonne de données (après l'en-tête)
    data.slice(1).forEach(row => {
        const nom = row[0] || row[1] || '';
        if (nom && nom.toString().trim() !== '') {
            const nomEscaped = nom.toString().trim().replace(/'/g, "\\'");
            values.push(`('${nomEscaped}')`);
        }
    });
    
    if (values.length > 0) {
        sql.push(values.join(',\n') + ';');
    } else {
        sql.push('-- Aucune donnée trouvée');
    }
    
    return sql;
}

function generateBoissonInserts(data) {
    const sql = [];
    sql.push('INSERT INTO boisson (nom) VALUES');
    
    const values = [];
    // Utiliser la première colonne de données
    data.slice(1).forEach(row => {
        const nom = row[0] || row[1] || '';
        if (nom && nom.toString().trim() !== '') {
            const nomEscaped = nom.toString().trim().replace(/'/g, "\\'");
            values.push(`('${nomEscaped}')`);
        }
    });
    
    if (values.length > 0) {
        sql.push(values.join(',\n') + ';');
    } else {
        sql.push('-- Aucune donnée trouvée');
    }
    
    return sql;
}

function generateAppartientInserts(data, marqueIds, boissonIds) {
    const sql = [];
    sql.push('INSERT INTO appartient (id_boisson, id_marque) VALUES');
    
    const values = [];
    const headers = data[0] || [];
    
    // Trouver l'index de la colonne marque
    let marqueColIndex = -1;
    headers.forEach((h, idx) => {
        if (h && h.toString().toLowerCase().includes('marque')) {
            marqueColIndex = idx;
        }
    });
    
    data.slice(1).forEach((row, idx) => {
        const nomBoisson = row[0] || row[1] || '';
        if (!nomBoisson || nomBoisson.toString().trim() === '') {
            return;
        }
        
        const idBoisson = boissonIds[nomBoisson.toString().trim()];
        if (!idBoisson) {
            return;
        }
        
        // Chercher la marque
        let marqueNom = null;
        if (marqueColIndex >= 0 && row[marqueColIndex]) {
            marqueNom = row[marqueColIndex].toString().trim();
        } else if (row[2]) {
            marqueNom = row[2].toString().trim();
        }
        
        const idMarque = marqueIds[marqueNom] || 1;
        values.push(`(${idBoisson}, ${idMarque})`);
    });
    
    if (values.length > 0) {
        sql.push(values.join(',\n') + ';');
    } else {
        sql.push('-- Aucune relation trouvée dans les données');
    }
    
    return sql;
}

function generateIngredientInserts(data) {
    const sql = [];
    sql.push('INSERT INTO ingredient (nom) VALUES');
    
    const values = [];
    // Utiliser la première colonne de données
    data.slice(1).forEach(row => {
        const nom = row[0] || row[1] || '';
        if (nom && nom.toString().trim() !== '') {
            const nomEscaped = nom.toString().trim().replace(/'/g, "\\'");
            values.push(`('${nomEscaped}')`);
        }
    });
    
    if (values.length > 0) {
        sql.push(values.join(',\n') + ';');
    } else {
        sql.push('-- Aucune donnée trouvée');
    }
    
    return sql;
}

function generateFocacciaInserts(data) {
    const sql = [];
    sql.push('INSERT INTO focaccia (nom, prix) VALUES');
    
    const values = [];
    const headers = data[0] || [];
    
    // Trouver l'index de la colonne prix
    let prixColIndex = -1;
    headers.forEach((h, idx) => {
        if (h && h.toString().toLowerCase().includes('prix')) {
            prixColIndex = idx;
        }
    });
    
    data.slice(1).forEach(row => {
        const nom = row[0] || row[1] || '';
        if (!nom || nom.toString().trim() === '') {
            return;
        }
        
        // Chercher le prix
        let prix = 0.0;
        if (prixColIndex >= 0 && row[prixColIndex]) {
            const prixVal = parseFloat(row[prixColIndex]);
            if (!isNaN(prixVal)) {
                prix = prixVal;
            }
        } else if (row[2]) {
            const prixVal = parseFloat(row[2]);
            if (!isNaN(prixVal)) {
                prix = prixVal;
            }
        }
        
        const nomEscaped = nom.toString().trim().replace(/'/g, "\\'");
        values.push(`('${nomEscaped}', ${prix.toFixed(2)})`);
    });
    
    if (values.length > 0) {
        sql.push(values.join(',\n') + ';');
    } else {
        sql.push('-- Aucune donnée trouvée');
    }
    
    return sql;
}

function generateFocacciaIngredientRelations(data, ids) {
    const sql = [];
    
    const headers = data[0] || [];
    const ingredientsColIndex = headers.findIndex(h => 
        h && (h.toString().toLowerCase().includes('ingrédient') || 
             h.toString().toLowerCase().includes('ingredient'))
    );
    
    if (ingredientsColIndex < 0) {
        sql.push('-- Aucune colonne d\'ingrédients trouvée');
        return sql;
    }
    
    sql.push('INSERT INTO comprend (id_focaccia, id_ingredient, quantite) VALUES');
    
    const values = [];
    const ingredientIds = ids['ingredient'] || {};
    const focacciaIds = ids['focaccia'] || {};
    
    // Trouver l'index de la colonne nom
    const nomColIndex = headers.findIndex(h => 
        h && (h.toString().toLowerCase().includes('nom') || 
             h.toString().toLowerCase().includes('focaccia'))
    ) || 0;
    
    data.slice(1).forEach(row => {
        const focacciaNom = row[nomColIndex] || row[0] || row[1] || '';
        if (!focacciaNom || focacciaNom.toString().trim() === '') {
            return;
        }
        
        const idFocaccia = focacciaIds[focacciaNom.toString().trim()];
        if (!idFocaccia) {
            return;
        }
        
        // Lire les ingrédients
        const ingredientsStr = row[ingredientsColIndex] || '';
        if (!ingredientsStr || ingredientsStr.toString().trim() === '') {
            return;
        }
        
        const ingredientsList = ingredientsStr.toString().split(/[,;|/\n]/).map(i => i.trim()).filter(i => i);
        
        // Créer les relations
        ingredientsList.forEach(ingredientNom => {
            if (!ingredientNom || ingredientNom === '') {
                return;
            }
            
            // Nettoyer le nom (enlever les quantités entre parenthèses)
            const ingredientClean = ingredientNom.replace(/\s*\([^)]*\)\s*/, '').trim();
            
            // Chercher l'ID de l'ingrédient
            let idIngredient = ingredientIds[ingredientClean];
            
            // Si pas trouvé, chercher avec correspondance partielle
            if (!idIngredient) {
                for (const [nom, id] of Object.entries(ingredientIds)) {
                    if (nom.toLowerCase() === ingredientClean.toLowerCase() ||
                        nom.toLowerCase().includes(ingredientClean.toLowerCase()) ||
                        ingredientClean.toLowerCase().includes(nom.toLowerCase())) {
                        idIngredient = id;
                        break;
                    }
                }
            }
            
            if (idIngredient) {
                // Quantité par défaut à 1
                let quantite = 1;
                // Si la quantité est dans le nom (ex: "champignon(80)")
                const qtyMatch = ingredientNom.match(/\((\d+)\)/);
                if (qtyMatch) {
                    quantite = parseInt(qtyMatch[1]);
                }
                values.push(`(${idFocaccia}, ${idIngredient}, ${quantite})`);
            } else {
                console.log(`   ⚠️  Ingrédient non trouvé: '${ingredientNom}' pour focaccia '${focacciaNom}'`);
            }
        });
    });
    
    if (values.length > 0) {
        sql.push(values.join(',\n') + ';');
    } else {
        sql.push('-- Aucune relation trouvée dans les données');
    }
    
    return sql;
}

// Exécuter la conversion
if (require.main === module) {
    try {
        convertExcelToSQL();
    } catch (error) {
        console.error('❌ Erreur lors de la conversion :', error.message);
        process.exit(1);
    }
}

module.exports = { convertExcelToSQL };

