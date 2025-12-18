# Résultats des requêtes de test - Base de données TIFOSI


## REQUÊTE 1

**But :** Afficher la liste des noms des focaccias par ordre alphabétique croissant

**Code SQL :**
```sql
SELECT nom
FROM focaccia
ORDER BY nom ASC;
```

**Résultat attendu :** Liste de toutes les focaccias triées alphabétiquement

**Résultat obtenu :**
```
Résultat obtenue : 
1 : Américaine
2 : Emmentalaccia
3 : Gorgonzollaccia 
4 : Hawaienne
5 : Mozaccia
6 : Paysanne
7 : Raclaccia
8 : Tradizione 
```

**Commentaires :**
```
il sont bien triées alphabétiquement

```

---

## REQUÊTE 2

**But :** Afficher le nombre total d'ingrédients

**Code SQL :**
```sql
SELECT COUNT(*) AS nombre_total_ingredients
FROM ingredient;
```

**Résultat attendu :** Le nombre total d'ingrédients dans la base

**Résultat obtenu :**
```
J'ai obtenue le nombre total d'ingrédients qui est 25.
```

**Commentaires :**
```
J'en est bien 25 au total dans ma BDD .
```

---

## REQUÊTE 3

**But :** Afficher le prix moyen des focaccias

**Code SQL :**
```sql
SELECT ROUND(AVG(prix), 2) AS prix_moyen_focaccias
FROM focaccia;
```

**Résultat attendu :** Le prix moyen des focaccias arrondi à 2 décimales

**Résultat obtenu :**
```
J'ai obtenue le résultat qui est 10.38 .
```

**Commentaires :**
```
Il est bien arrondie à 2 décimales car il a 2 chiffres apres la virgule. 
```

---

## REQUÊTE 4

**But :** Afficher la liste des boissons avec leur marque, triée par nom de boisson

**Code SQL :**
```sql
SELECT b.nom AS nom_boisson, m.nom AS nom_marque
FROM boisson b
INNER JOIN appartient a ON b.id_boisson = a.id_boisson
INNER JOIN marque m ON a.id_marque = m.id_marque
ORDER BY b.nom ASC;
```

**Résultat attendu :** Liste de toutes les boissons avec leur marque associée, triée par nom de boisson

**Résultat obtenu :**
```
Coca-cola zéro | Coca-cola
Coca-cola original | Coca-cola
Fanta citron | Coca-cola
Fanta orange | Coca-cola
Capri-sun | Coca-cola
Eau de source | Cristalline
Lipton Peach | Pepsico
Lipton zéro citron | Pepsico
Monster energy ultra blue | Monster
Monster energy ultra gold | Monster
Pepsi | Pepsico
Pepsi Max Zéro | Pepsico
```

**Commentaires :**
```
Le résultat est correct. Toutes les 12 boissons sont bien listées avec leur marque associée et la liste est triée par ordre alphabétique du nom de boisson comme demandé. Les relations entre boissons et marques sont correctes.
```

---

## REQUÊTE 5

**But :** Afficher la liste des ingrédients pour une Raclaccia

**Code SQL :**
```sql
SELECT i.nom AS ingredient
FROM ingredient i
INNER JOIN comprend c ON i.id_ingredient = c.id_ingredient
INNER JOIN focaccia f ON c.id_focaccia = f.id_focaccia
WHERE f.nom = 'Raclaccia'
ORDER BY i.nom ASC;
```

**Résultat attendu :** Liste des ingrédients de la Raclaccia

**Résultat obtenu :**
```
Ail
Base Tomate
Champignon
Cresson
Parmesan
Poivre
Raclette
```

**Commentaires :**
```
Le résultat est correct. La requête retourne bien tous les ingrédients associés à la Raclaccia dans la base de données, triés par ordre alphabétique. La Raclaccia contient 7 ingrédients dans cette BDD.
```

---

## REQUÊTE 6

**But :** Afficher le nom et le nombre d'ingrédients pour chaque focaccia

**Code SQL :**
```sql
SELECT f.nom AS nom_focaccia, COUNT(c.id_ingredient) AS nombre_ingredients
FROM focaccia f
LEFT JOIN comprend c ON f.id_focaccia = c.id_focaccia
GROUP BY f.id_focaccia, f.nom
ORDER BY f.nom ASC;
```

**Résultat attendu :** Pour chaque focaccia, son nom et le nombre d'ingrédients

**Résultat obtenu :**
```
Américaine | 8
Emmentalaccia | 7
Gorgonzollaccia | 8
Hawaienne | 9
Mozaccia | 10
Paysanne | 12
Raclaccia | 7
Tradizione | 9
```

**Commentaires :**
```
Le résultat est correct. La requête retourne bien pour chaque focaccia son nom et le nombre d'ingrédients associés, triés par ordre alphabétique. La requête utilise un LEFT JOIN pour s'assurer que toutes les focaccias sont affichées, même si elles n'ont pas d'ingrédients.
```

---

## REQUÊTE 7

**But :** Afficher le nom de la focaccia qui a le plus d'ingrédients

**Code SQL :**
```sql
SELECT f.nom AS nom_focaccia, COUNT(c.id_ingredient) AS nombre_ingredients
FROM focaccia f
INNER JOIN comprend c ON f.id_focaccia = c.id_focaccia
GROUP BY f.id_focaccia, f.nom
ORDER BY nombre_ingredients DESC
LIMIT 1;
```

**Résultat attendu :** La focaccia avec le plus d'ingrédients

**Résultat obtenu :**
```
Paysanne | 12
```

**Commentaires :**
```
Le résultat est correct. La requête retourne bien la focaccia avec le plus d'ingrédients, qui est la Paysanne avec 12 ingrédients. La requête utilise ORDER BY nombre_ingredients DESC pour trier par nombre décroissant et LIMIT 1 pour ne retourner que la première ligne.
```

---

## REQUÊTE 8

**But :** Afficher la liste des focaccia qui contiennent de l'ail

**Code SQL :**
```sql
SELECT DISTINCT f.nom AS nom_focaccia
FROM focaccia f
INNER JOIN comprend c ON f.id_focaccia = c.id_focaccia
INNER JOIN ingredient i ON c.id_ingredient = i.id_ingredient
WHERE i.nom = 'Ail'
ORDER BY f.nom ASC;
```

**Résultat attendu :** Liste des focaccias contenant de l'ail

**Résultat obtenu :**
```
Gorgonzollaccia
Mozaccia
Paysanne
Raclaccia
```

**Commentaires :**
```
Le résultat est correct. La requête retourne bien toutes les focaccias qui contiennent de l'ail, triées par ordre alphabétique. On trouve 4 focaccias contenant cet ingrédient : Gorgonzollaccia, Mozaccia, Paysanne et Raclaccia. La requête utilise DISTINCT pour éviter les doublons et fait une jointure entre les tables focaccia, comprend et ingredient pour filtrer sur l'ingrédient "Ail".
```

---

## REQUÊTE 9

**But :** Afficher la liste des ingrédients inutilisés

**Code SQL :**
```sql
SELECT i.id_ingredient, i.nom AS ingredient_inutilise
FROM ingredient i
LEFT JOIN comprend c ON i.id_ingredient = c.id_ingredient
WHERE c.id_ingredient IS NULL
ORDER BY i.nom ASC;
```

**Résultat attendu :** Liste des ingrédients qui ne sont utilisés dans aucune focaccia

**Résultat obtenu :**
```
23 | Salami
24 | Tomate cerise
```

**Commentaires :**
```
Le résultat est correct. La requête retourne bien les ingrédients qui ne sont utilisés dans aucune focaccia. Sur les 25 ingrédients disponibles, 2 ne sont pas utilisés : Salami et Tomate cerise. La requête utilise un LEFT JOIN pour trouver les ingrédients qui n'ont pas de correspondance dans la table comprend.
```

---

## REQUÊTE 10

**But :** Afficher la liste des focaccia qui n'ont pas de champignons

**Code SQL :**
```sql
SELECT f.nom AS nom_focaccia
FROM focaccia f
WHERE f.id_focaccia NOT IN (
    SELECT DISTINCT c.id_focaccia
    FROM comprend c
    INNER JOIN ingredient i ON c.id_ingredient = i.id_ingredient
    WHERE i.nom = 'Champignon'
)
ORDER BY f.nom ASC;
```

**Résultat attendu :** Liste des focaccias qui ne contiennent pas de champignons

**Résultat obtenu :**
```
Américaine
Hawaienne
```

**Commentaires :**
```
Le résultat est correct. La requête retourne bien les focaccias qui ne contiennent pas de champignons. Sur les 8 focaccias disponibles, 2 ne contiennent pas de champignons : Américaine et Hawaienne. La requête utilise une sous-requête avec NOT IN pour exclure les focaccias qui ont une relation avec l'ingrédient "Champignon".
```
