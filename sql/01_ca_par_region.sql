/*
Objectif : Calculer le chiffre d’affaires par région client.
Le CA est défini comme : somme(quantité * prix_unitaire * (1 - remise))
*/

SELECT 
    c.region,
    ROUND(SUM(v.quantite * p.prix_unitaire * (1 - v.remise)), 2) AS chiffre_affaires
FROM ventes v
JOIN produits p ON v.produit_id = p.product_id
JOIN clients c ON v.client_id = c.client_id
GROUP BY c.region
ORDER BY chiffre_affaires DESC;
