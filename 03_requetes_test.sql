use tifosi;

-- =========================================================
-- Requête 1 : Liste des focaccias par ordre alphabétique
-- SQL :
select nom
from focaccia
order by nom asc;
-- Résultat attendu :
-- Résultat obtenu :
-- Commentaire :
-- =========================================================

-- =========================================================
-- Requête 2 : Nombre total d'ingrédients
-- SQL :
select count(*) as total_ingredients
from ingredient;
-- Résultat attendu :
-- Résultat obtenu :25
-- Commentaire :
-- =========================================================

-- =========================================================
-- Requête 3 : Prix moyen des focaccias
-- SQL :
select avg(prix) as prix_moyen
from focaccia;
-- Résultat attendu :
-- Résultat obtenu :10.375
-- Commentaire :
-- =========================================================

-- =========================================================
-- Requête 4 : Boissons + marque triées par nom boisson
-- SQL :
SELECT b.nom AS boisson, m.nom AS marque
FROM boisson b
JOIN marque m ON b.id_marque = m.id_marque
ORDER BY b.nom ASC;
-- Résultat attendu :
-- Résultat obtenu :
-- Commentaire :
-- =========================================================

-- =========================================================
-- Requête 5 : Ingrédients pour une Raclaccia
-- SQL 
SELECT i.nom
FROM focaccia f
JOIN comprend c ON c.id_focaccia = f.id_focaccia
JOIN ingredient i ON i.id_ingredient = c.id_ingredient
WHERE f.nom = 'Raclaccia'
ORDER BY i.nom ASC;
-- Résultat attendu :
-- Résultat obtenu :
-- Commentaire :
-- =========================================================

-- =========================================================
-- Requête 6 : Nom + nb d’ingrédients pour chaque focaccia
-- SQL :
SELECT f.nom, COUNT(c.id_ingredient) AS nb_ingredients
FROM focaccia f
LEFT JOIN comprend c ON c.id_focaccia = f.id_focaccia
GROUP BY f.id_focaccia, f.nom
ORDER BY f.nom ASC;
-- Résultat attendu :
-- Résultat obtenu :
-- Commentaire :
-- =========================================================

-- =========================================================
-- Requête 7 : Focaccia avec le plus d’ingrédients
-- SQL :
SELECT f.nom, COUNT(c.id_ingredient) AS nb_ingredients
FROM focaccia f
JOIN comprend c ON c.id_focaccia = f.id_focaccia
GROUP BY f.id_focaccia, f.nom
ORDER BY nb_ingredients DESC
LIMIT 1;
-- Résultat attendu :
-- Résultat obtenu :
-- Commentaire :
-- =========================================================

-- =========================================================
-- Requête 8 : Focaccias qui contiennent de l’ail
-- SQL :
SELECT DISTINCT f.nom
FROM focaccia f
JOIN comprend c ON c.id_focaccia = f.id_focaccia
JOIN ingredient i ON i.id_ingredient = c.id_ingredient
WHERE i.nom = 'Ail'
ORDER BY f.nom ASC;
-- Résultat attendu :
-- Résultat obtenu :
-- Commentaire :
-- =========================================================

-- =========================================================
-- Requête 9 : Ingrédients inutilisés
-- SQL :
SELECT i.nom
FROM ingredient i
LEFT JOIN comprend c ON c.id_ingredient = i.id_ingredient
WHERE c.id_ingredient IS NULL
ORDER BY i.nom ASC;
-- Résultat attendu :
-- Résultat obtenu :
-- Commentaire :
-- =========================================================

-- =========================================================
-- Requête 10 : Focaccias qui n'ont pas de champignons
-- SQL :
SELECT f.nom
FROM focaccia f
WHERE f.id_focaccia NOT IN (
  SELECT c.id_focaccia
  FROM comprend c
  JOIN ingredient i ON i.id_ingredient = c.id_ingredient
  WHERE i.nom = 'Champignon'
)
ORDER BY f.nom ASC;
-- Résultat attendu :
-- Résultat obtenu :
-- Commentaire :
-- =========================================================
