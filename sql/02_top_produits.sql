/*
Objectif : Identifier les 5 produits les plus vendus en valeur.
*/

SELECT 
    p.nom AS produit,
    p.categorie,
    ROUND(SUM(v.quantite * p.prix_unitaire * (1 - v.remise)), 2) AS ca_total
FROM ventes v
JOIN produits p ON v.produit_id = p.product_id
GROUP BY p.nom, p.categorie
ORDER BY ca_total DESC
LIMIT 5;
