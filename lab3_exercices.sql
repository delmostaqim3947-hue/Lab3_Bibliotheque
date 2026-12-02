-- ==========================================
-- LAB 3 : Requetes SELECT
-- Base de donnees : bibliotheque
-- ==========================================

USE bibliotheque;

-- 1. Afficher tous les auteurs
SELECT * FROM auteur;

-- 2. Afficher tous les ouvrages
SELECT * FROM ouvrage;

-- 3. Afficher tous les abonnes
SELECT * FROM abonne;

-- 4. Afficher tous les emprunts
SELECT * FROM emprunt;

-- 5. Selection de colonnes specifiques

SELECT nom, email FROM abonne;

SELECT nom AS NomAbonne, email AS Courriel
FROM abonne;


-- 6. Conditions simples avec WHERE

SELECT titre, disponible
FROM ouvrage
WHERE disponible = TRUE;

SELECT *
FROM emprunt
WHERE date_debut > '2025-06-01';

SELECT titre
FROM ouvrage
WHERE disponible = TRUE
ORDER BY titre ASC;

-- 7. Operateurs logiques : AND, OR, NOT

-- AND
SELECT titre
FROM ouvrage
WHERE disponible = FALSE AND auteur_id = 3;

-- OR
SELECT nom
FROM abonne
WHERE email LIKE '%@gmail.com'
OR email LIKE '%@yahoo.fr';

-- NOT
SELECT nom
FROM auteur
WHERE NOT (nom LIKE 'A%');

-- 8. Recherche avec LIKE

SELECT nom
FROM auteur
WHERE nom LIKE 'M%';

SELECT email
FROM abonne
WHERE email LIKE '%@example.com';

SELECT titre
FROM ouvrage
WHERE titre LIKE '%Science%';

SELECT nom
FROM auteur
WHERE BINARY nom LIKE 'Dup%';

-- 9. Operateurs IN, NOT IN, BETWEEN et NOT BETWEEN

-- IN
SELECT nom
FROM abonne
WHERE id IN (1, 3, 5, 7);

-- NOT IN
SELECT nom
FROM abonne
WHERE id NOT IN (2, 4, 6);

-- BETWEEN
SELECT *
FROM emprunt
WHERE date_debut BETWEEN '2025-05-01' AND '2025-05-31';

-- NOT BETWEEN
SELECT *
FROM emprunt
WHERE date_debut NOT BETWEEN '2025-01-01' AND '2025-12-31';

-- 10. Gestion des valeurs NULL

-- IS NULL
SELECT *
FROM emprunt
WHERE date_fin IS NULL;

-- IS NOT NULL
SELECT *
FROM emprunt
WHERE date_fin IS NOT NULL;

-- 11. Tri des resultats

SELECT nom, prenom
FROM auteur
ORDER BY nom ASC, prenom ASC;


-- 12. Pagination avec LIMIT et OFFSET

SELECT *
FROM abonne
ORDER BY id ASC
LIMIT 10 OFFSET 20;


-- 13. Fonctions d'agregation

SELECT COUNT(*) AS nb_disponibles
FROM ouvrage
WHERE disponible = TRUE;


-- 14. GROUP BY et HAVING

SELECT auteur_id, COUNT(*) AS nb_ouvrages
FROM ouvrage
GROUP BY auteur_id
HAVING nb_ouvrages > 5;

-- 15. Exercices pratiques

-- Exercice 1 : Les 3 derniers ouvrages
SELECT *
FROM ouvrage
ORDER BY id DESC
LIMIT 3;


-- Exercice 2 : Auteurs dont le nom contient au moins 5 caracteres
SELECT *
FROM auteur
WHERE CHAR_LENGTH(nom) >= 5;


-- Exercice 3 : Abonnes avec des emails differents de example.com et test.org
SELECT nom, email
FROM abonne
WHERE email NOT LIKE '%@example.com'
AND email NOT LIKE '%@test.org';


-- Exercice 4 : Emprunts en retard
SELECT *
FROM emprunt
WHERE date_fin_prevue < CURDATE()
AND date_retour_effective IS NULL;


-- Exercice 5 : Statistiques par auteur
SELECT a.id, a.nom, COUNT(o.id) AS total_ouvrages,
SUM(CASE WHEN o.disponible = TRUE THEN 1 ELSE 0 END) AS disponibles
FROM auteur a
JOIN ouvrage o ON a.id = o.auteur_id
GROUP BY a.id, a.nom;
