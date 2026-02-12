#  Tifosi - Base de données MySQL

##  Description

Ce projet contient la conception et l’implémentation de la base de données relationnelle du site **Tifosi**, réalisée dans le cadre du titre professionnel Développeur Web.

L’objectif était de concevoir un schéma relationnel respectant les bonnes pratiques (normalisation, intégrité référentielle, contraintes SQL) et d’implémenter des requêtes d’analyse métier.

---

##  Modélisation

La base repose sur les entités principales suivantes :

- ingredient
- focaccia
- marque
- boisson
- menu
- client

Les relations N-N sont gérées par des tables d’association :

- comprend (focaccia ↔ ingredient)
- contient (menu ↔ boisson)
- achete (client ↔ menu)

Le modèle respecte :

- Clés primaires et étrangères
- Contraintes CHECK
- Intégrité référentielle
- Utilisation de InnoDB
- Encodage UTF8MB4

---

##  Structure du projet

tifosi-database/
├─ sql/
│ ├─ 01_create_schema.sql
│ ├─ 02_insert_data.sql
│ └─ 03_test_queries.sql
├─ data/
│ ├─ ingredient.xlsx
│ ├─ focaccia.xlsx
│ ├─ boisson.xlsx
│ └─ marque.xlsx
└─ README.md


---

## Technologies utilisées

- MySQL 8+
- MAMP / MySQL Workbench
- Moteur InnoDB
- UTF8MB4

---

## Instructions d'exécution

1. Exécuter `01_create_schema.sql`
2. Exécuter `02_insert_data.sql`
3. Exécuter `03_test_queries.sql`

Les requêtes de test incluent :
- Jointures
- Agrégations (COUNT, AVG)
- GROUP BY / HAVING
- LEFT JOIN
- Sous-requêtes

---

## Sécurité

Un utilisateur dédié à la base a été créé afin de respecter le principe du moindre privilège.

---

##  Auteur

Ceppoh Djimmi Alain Job  
Titre Professionnel Développeur Web  
2026