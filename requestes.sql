-- Q1: Vue generale des donnees
SELECT COUNT(*) AS total_lignes,
       COUNT(DISTINCT "Order ID") AS total_commandes,
       ROUND(SUM(Sales), 2) AS total_ventes,
       ROUND(SUM(Profit), 2) AS total_profit
FROM superstore;

-- Q2: Valeurs vides
SELECT COUNT(*) AS valeurs_vides
FROM superstore
WHERE "Order ID" IS NULL OR "Order ID" = ''
   OR Sales IS NULL OR Sales = ''
   OR Profit IS NULL OR Profit = '';

-- Q3: Recherche de doublons
SELECT "Order ID", "Product ID", Sales, Quantity,
       COUNT(*) AS repetitions
FROM superstore
GROUP BY "Order ID", "Product ID", Sales, Quantity
HAVING COUNT(*) > 1;

-- Q4: Suppression du doublon
DELETE FROM superstore
WHERE "Row ID" = (
    SELECT MAX(CAST("Row ID" AS INTEGER))
    FROM superstore
    WHERE "Order ID" = 'US-2014-150119'
      AND "Product ID" = 'FUR-CH-10002965'
);

-- Q5: Sous-categories qui perdent de l'argent
SELECT Category, "Sub-Category",
       ROUND(SUM(Sales), 2) AS ventes,
       ROUND(SUM(Profit), 2) AS profit
FROM superstore
GROUP BY Category, "Sub-Category"
ORDER BY profit ASC;

-- Q6: Effet de la remise sur le profit
SELECT Discount,
       COUNT(*) AS nb_lignes,
       ROUND(SUM(Profit), 2) AS profit
FROM superstore
GROUP BY Discount
ORDER BY Discount;

-- Q7: Remise moyenne par sous-categorie
SELECT "Sub-Category",
       ROUND(AVG(Discount), 2) AS discount_moyen,
       ROUND(SUM(Profit), 2) AS profit
FROM superstore
GROUP BY "Sub-Category"
ORDER BY profit ASC;

-- Q8: Tables, profit par niveau de remise
SELECT Discount,
       COUNT(*) AS nb_lignes,
       ROUND(SUM(Profit), 2) AS profit
FROM superstore
WHERE "Sub-Category" = 'Tables'
GROUP BY Discount
ORDER BY Discount;