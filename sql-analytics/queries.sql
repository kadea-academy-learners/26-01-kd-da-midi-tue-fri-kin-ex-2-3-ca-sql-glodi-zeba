-- Exercice 2.3 : chiffre d'affaires et agrégations, Run & Win RDC
-- Base : db-magasin-sport-run-and-win-v2.sql (exécuté avec SQLite)

-- 1. Chiffre d'affaires "Tennis Premium"
SELECT ROUND(SUM(quantite * prix_unitaire), 2) AS ca_tennis
FROM ventes
WHERE categorie_produit = 'Tennis';

-- 2. Stock total des articles dont le nom contient "Rando"
SELECT SUM(stock) AS stock_total_rando
FROM produits
WHERE nom_produit LIKE '%Rando%';

-- 3. Nombre de clients à Bukavu et Matadi
SELECT ville, COUNT(id_client) AS nb_clients
FROM clients
WHERE ville IN ('Bukavu', 'Matadi')
GROUP BY ville
ORDER BY ville;

-- 4. Prix moyen des articles de combat entre 20 $ et 50 $
SELECT ROUND(AVG(prix), 2) AS prix_moyen_combat
FROM produits
WHERE categorie = 'Combat'
  AND prix BETWEEN 20 AND 50;

-- 5. Transactions des clients de Lubumbashi inscrits avant 2025
-- La table ventes n'a pas de colonne id_client. Le couple (ville, date d'inscription)
-- est unique pour chaque client : il sert donc de clé de jointure.
SELECT COUNT(v.id_vente) AS nb_transactions
FROM ventes AS v
INNER JOIN clients AS c
        ON c.ville = v.ville_client
       AND c.date_inscription = v.date_inscription_client
WHERE c.ville = 'Lubumbashi'
  AND c.date_inscription < '2025-01-01';

-- 6. Chiffre d'affaires total par catégorie de produits
SELECT categorie_produit AS categorie,
       COUNT(id_vente) AS nb_ventes,
       SUM(quantite) AS articles_vendus,
       ROUND(SUM(quantite * prix_unitaire), 2) AS chiffre_affaires
FROM ventes
GROUP BY categorie_produit
ORDER BY chiffre_affaires DESC;
