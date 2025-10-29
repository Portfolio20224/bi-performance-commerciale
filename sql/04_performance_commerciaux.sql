/*
Objectif : Mesurer la performance de chaque commercial par chiffre d’affaires généré.
*/

SELECT 
    cm.nom_vendeur,
    cm.region,
    ROUND(SUM(v.quantite * p.prix_unitaire * (1 - v.remise)), 2) AS chiffre_affaires
FROM ventes v
JOIN produits p ON v.produit_id = p.product_id
JOIN commerciaux cm ON v.vendeur_id = cm.vendeur_id
GROUP BY cm.nom_vendeur, cm.region
ORDER BY chiffre_affaires DESC;
