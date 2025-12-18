# Base de données TIFOSI

Ce projet consiste à créer une base de données MySQL pour le restaurant de Street-Food italien "Le Tifosi". J'ai développé cette base de données pour gérer toutes les informations sur les focaccias, les ingrédients, les boissons, les marques, les menus et les clients.

##  Description du projet

J'ai créé cette base de données pour permettre au restaurant Le Tifosi de :
- Gérer le catalogue des focaccias et leurs ingrédients
- Suivre les boissons et leurs marques associées
- Créer des menus composés de focaccias et de boissons
- Enregistrer les achats des clients

La base de données est hébergée en local et utilise MySQL avec toutes les contraintes nécessaires pour garantir l'intégrité des données.

##  Fichiers du projet

Voici les fichiers que j'ai créés pour ce projet :

### Scripts SQL

- `00_installation_complete.sql` : Script qui exécute tout d'un coup (pratique pour une installation rapide)
- `01_creation_schema.sql` : Script qui crée la base de données, l'utilisateur et toutes les tables avec leurs contraintes
- `02_insertion_donnees.sql` : **Script principal** - C'est celui qui alimente la base de données avec toutes les données (marques, boissons, ingrédients, focaccias, relations). J'ai créé ce script à partir des fichiers Excel fournis.
- `03_requetes_test.sql` : Les 10 requêtes de test que j'ai écrites pour vérifier que tout fonctionne bien

### Fichiers Excel sources

- `focaccia.xlsx` : Liste des focaccias avec leurs prix
- `ingredient.xlsx` : Liste de tous les ingrédients disponibles
- `boisson.xlsx` : Liste des boissons
- `marque.xlsx` : Liste des marques de boissons

### Script de conversion

- `convert_excel_to_sql.js` : Script JavaScript que j'ai créé pour convertir automatiquement les fichiers Excel en SQL. C'est très pratique car ça évite de tout taper manuellement (et parce que il faut abonnement pour pouvoir modifier et enregistrer avec exel ce que je n'est pas !)
- `package.json` : Fichier de configuration pour Node.js (pour installer les dépendances)

### Documentation

- `README.md` : Ce fichier, pour expliquer le projet
- `RESULTATS_REQUETES.md` : J'ai documenté tous les résultats des requêtes de test avec mes commentaires

##  Installation

### Ce qu'il faut avoir

- MySQL ou MariaDB installé sur votre machine
- phpMyAdmin
- Accès administrateur à MySQL (pour créer la base et l'utilisateur)
- Node.js (uniquement si vous voulez utiliser le script de conversion Excel)

### Comment installer

#### Étape 1 : Créer la base de données

Exécutez le script `01_creation_schema.sql`. Vous pouvez le faire de deux façons :

**Via la ligne de commande :**
```bash
mysql -u root -p < 01_creation_schema.sql
```

**Via phpMyAdmin :**
- Ouvrez phpMyAdmin
- Allez dans l'onglet "Importer"
- Sélectionnez le fichier `01_creation_schema.sql`
- Cliquez sur "Exécuter"

Ce script va créer :
- La base de données `tifosi`
- L'utilisateur `tifosi` avec le mot de passe `test123`
- Toutes les tables nécessaires avec leurs contraintes (clés étrangères, UNIQUE, CHECK, etc.)

#### Étape 2 : Insérer les données

Exécutez le script `02_insertion_donnees.sql` de la même manière que l'étape 1.

Ce script insère toutes les données :
- 8 marques de boissons
- 12 boissons avec leurs relations aux marques
- 25 ingrédients
- 8 focaccias avec leurs prix
- Toutes les relations focaccia-ingrédient avec les quantités

#### Étape 3 : Tester avec les requêtes

Exécutez le script `03_requetes_test.sql` pour vérifier que tout fonctionne.

Les résultats que j'ai obtenus sont documentés dans `RESULTATS_REQUETES.md` si vous voulez comparer.

##  Connexion à la base de données

Une fois installée, voici les informations pour vous connecter :

- **Base de données** : `tifosi`
- **Utilisateur** : `tifosi`
- **Mot de passe** : `test123`
- **Hôte** : `localhost`

##  Structure de la base de données

### Les tables que j'ai créées

J'ai organisé la base de données avec les tables suivantes :

**Tables principales :**
- `marque` : Les marques de boissons (Coca-Cola, Pepsi, etc.)
- `boisson` : Les boissons disponibles
- `ingredient` : Tous les ingrédients utilisés dans les focaccias
- `focaccia` : Les différentes focaccias proposées avec leurs prix
- `menu` : Les menus proposés
- `client` : Les informations des clients

**Tables de liaison (pour les relations) :**
- `appartient` : Lie les boissons aux marques (une boisson peut avoir plusieurs marques)
- `comprend` : Lie les focaccias aux ingrédients avec les quantités
- `est_constitué` : Lie les menus aux focaccias
- `contient` : Lie les menus aux boissons
- `achete` : Enregistre les achats des clients avec la date

### Comment ça fonctionne

- Une focaccia peut contenir plusieurs ingrédients (relation N-N via la table `comprend`)
- Un ingrédient peut être utilisé dans plusieurs focaccias
- Une boisson peut appartenir à une ou plusieurs marques
- Un menu peut contenir plusieurs focaccias et plusieurs boissons
- Un client peut acheter plusieurs menus

### Sécurité et contraintes

J'ai ajouté plusieurs contraintes pour garantir la qualité des données :
- **Clés étrangères** : Pour s'assurer que les relations sont valides (avec CASCADE pour la suppression)
- **UNIQUE** : Pour éviter les doublons (par exemple, deux focaccias ne peuvent pas avoir le même nom)
- **CHECK** : Pour vérifier que les prix sont >= 0 et les quantités > 0
- **NOT NULL** : Pour les champs obligatoires
- **Charset UTF8MB4** : Pour gérer correctement les caractères spéciaux et les accents

##  Les requêtes de test

J'ai créé 10 requêtes pour tester la base de données :

1. Liste des focaccias par ordre alphabétique
2. Nombre total d'ingrédients
3. Prix moyen des focaccias
4. Liste des boissons avec leur marque
5. Liste des ingrédients d'une Raclaccia
6. Nombre d'ingrédients pour chaque focaccia
7. La focaccia qui a le plus d'ingrédients
8. Les focaccias qui contiennent de l'ail
9. Les ingrédients qui ne sont utilisés nulle part
10. Les focaccias sans champignons

Tous les résultats sont dans `RESULTATS_REQUETES.md` avec mes commentaires.

### Quelques résultats intéressants

- Il y a **25 ingrédients** au total dans la base
- Le prix moyen d'une focaccia est de **10.38 €**
- La focaccia avec le plus d'ingrédients est la **Paysanne** avec 12 ingrédients
- Il y a **2 ingrédients inutilisés** : Salami et Tomate cerise

##  Convertir les fichiers Excel en SQL

J'ai reçu les données au format Excel et j'ai dû les convertir en SQL pour les insérer dans la base de données. J'ai créé un script JavaScript pour automatiser ça, c'est beaucoup plus pratique !

### Le script de conversion

Le script `convert_excel_to_sql.js` lit les fichiers Excel et génère automatiquement le fichier `02_insertion_donnees.sql` avec toutes les commandes INSERT.

### Comment l'utiliser

**1. Installer Node.js** (si ce n'est pas déjà fait)
- Téléchargez depuis https://nodejs.org/
- Installez la version LTS (c'est la version stable recommandée)

**2. Installer les dépendances**
```bash
npm install
```
Ça installe la bibliothèque `xlsx` qui permet de lire les fichiers Excel.

**3. Mettre les fichiers Excel dans le dossier**
Assurez-vous d'avoir les 4 fichiers :
- `focaccia.xlsx`
- `ingredient.xlsx`
- `boisson.xlsx`
- `marque.xlsx`

**4. Lancer le script**
```bash
node convert_excel_to_sql.js
```
Ou avec npm :
```bash
npm run convert
```

Le script va générer le fichier `02_insertion_donnees.sql` automatiquement !


##  Notes importantes

- Le fichier `02_insertion_donnees.sql` contient déjà toutes les données, donc vous n'avez pas besoin de relancer le script de conversion si vous voulez juste installer la base
- Si vous relancez le script de conversion, il va écraser le fichier `02_insertion_donnees.sql` existant
- J'ai utilisé le charset `utf8mb4` pour gérer correctement les accents et caractères spéciaux
- Toutes les requêtes ont été testées et fonctionnent correctement
- La base contient actuellement : 8 focaccias, 25 ingrédients, 12 boissons et 8 marques

##  Vérifier que tout fonctionne

Pour vérifier que votre installation est correcte :

1. Exécutez toutes les requêtes du fichier `03_requetes_test.sql`
2. Comparez vos résultats avec ceux dans `RESULTATS_REQUETES.md`
3. Testez quelques requêtes vous-même pour voir si les relations fonctionnent bien
4. Vérifiez que les contraintes empêchent bien les erreurs (essayez d'insérer un doublon par exemple)


Beaugendre Jérémy
