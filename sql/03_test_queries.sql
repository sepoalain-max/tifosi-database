-- ============================================
-- 03_test_queries.sql
-- Projet : Tifosi (MySQL)
-- Objectif : Requêtes SQL de test (complexité variable)
-- ============================================

USE tifosi;

-- ============================================================
-- 1) Afficher la liste des noms des focaccias par ordre alphabétique croissant
-- ============================================================
SELECT nom
FROM focaccia
ORDER BY nom ASC;


-- ============================================================
-- 2) Afficher le nombre total d'ingrédients
-- ============================================================
SELECT COUNT(*) AS nb_ingredients
FROM ingredient;


-- ============================================================
-- 3) Afficher le prix moyen des focaccias
-- ============================================================
SELECT ROUND(AVG(prix), 2) AS prix_moyen_focaccia
FROM focaccia;


-- ============================================================
-- 4) Afficher la liste des boissons avec leur marque
--    triée par nom de boisson
-- ============================================================
SELECT b.nom AS boisson,
       m.nom AS marque
FROM boisson b
JOIN marque m ON m.id_marque = b.id_marque
ORDER BY b.nom ASC;


-- ============================================================
-- 5) Afficher la liste des ingrédients pour une Raclaccia
-- ============================================================
SELECT i.nom AS ingredient,
       c.quantite
FROM focaccia f
JOIN comprend c ON c.id_focaccia = f.id_focaccia
JOIN ingredient i ON i.id_ingredient = c.id_ingredient
WHERE f.nom = 'Raclaccia'
ORDER BY i.nom ASC;


-- ============================================================
-- 6) Afficher le nom et le nombre d'ingrédients pour chaque focaccia
-- ============================================================
SELECT f.nom AS focaccia,
       COUNT(c.id_ingredient) AS nb_ingredients
FROM focaccia f
JOIN comprend c ON c.id_focaccia = f.id_focaccia
GROUP BY f.id_focaccia, f.nom
ORDER BY nb_ingredients DESC, f.nom ASC;


-- ============================================================
-- 7) Afficher la focaccia qui a le plus d'ingrédients
-- ============================================================
SELECT f.nom AS focaccia,
       COUNT(c.id_ingredient) AS nb_ingredients
FROM focaccia f
JOIN comprend c ON c.id_focaccia = f.id_focaccia
GROUP BY f.id_focaccia, f.nom
ORDER BY nb_ingredients DESC
LIMIT 1;


-- ============================================================
-- 8) Afficher la liste des focaccias qui contiennent de l'ail
-- ============================================================
SELECT DISTINCT f.nom AS focaccia
FROM focaccia f
JOIN comprend c ON c.id_focaccia = f.id_focaccia
JOIN ingredient i ON i.id_ingredient = c.id_ingredient
WHERE i.nom = 'Ail'
ORDER BY f.nom ASC;


-- ============================================================
-- 9) Afficher la liste des ingrédients inutilisés
-- ============================================================
SELECT i.nom AS ingredient_inutilise
FROM ingredient i
LEFT JOIN comprend c ON c.id_ingredient = i.id_ingredient
WHERE c.id_ingredient IS NULL
ORDER BY i.nom ASC;


-- ============================================================
-- 10) Afficher la liste des focaccias qui ne contiennent pas de champignon
-- ============================================================
SELECT f.nom AS focaccia
FROM focaccia f
LEFT JOIN comprend c
  ON c.id_focaccia = f.id_focaccia
LEFT JOIN ingredient i
  ON i.id_ingredient = c.id_ingredient
  AND i.nom = 'Champignon'
GROUP BY f.id_focaccia, f.nom
HAVING SUM(CASE WHEN i.id_ingredient IS NOT NULL THEN 1 ELSE 0 END) = 0
ORDER BY f.nom ASC;


-- ============================================================
-- 11) Afficher le chiffre d'affaires total
-- ============================================================
SELECT SUM(m.prix) AS chiffre_affaires_total
FROM achete a
JOIN menu m ON m.id_menu = a.id_menu;


-- ============================================================
-- 12) Afficher le nombre de menus achetés par client
-- ============================================================
SELECT c.nom,
       COUNT(a.id_menu) AS nb_menus_achetes
FROM client c
JOIN achete a ON a.id_client = c.id_client
GROUP BY c.id_client, c.nom
ORDER BY nb_menus_achetes DESC;


-- ============================================================
-- 13) Afficher le client ayant dépensé le plus
-- ============================================================
SELECT c.nom,
       SUM(m.prix) AS total_depense
FROM client c
JOIN achete a ON a.id_client = c.id_client
JOIN menu m ON m.id_menu = a.id_menu
GROUP BY c.id_client, c.nom
ORDER BY total_depense DESC
LIMIT 1;
