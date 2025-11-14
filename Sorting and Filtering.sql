SELECT * 
FROM samplesuperstore; 

-- FILTERING IN USING WHERE STATEMEMT--- 

-- select all the oreders from the EAST region
SELECT *
FROM samplesuperstore
WHERE Region ="East";

-- all orders for furniuture category
SELECT * 
FROM samplesuperstore
WHERE Category = "furniture";

-- high value sales(sales above 500)
SELECT *
FROM samplesuperstore
WHERE sales >500;

-- SORTING DATA USING ORDER BY.

-- Highest sales first
SELECT *
FROM samplesuperstore
ORDER BY sales DESC;

-- Most profitable Orders
SELECT *
FROM samplesuperstore
ORDER BY profit DESC;

-- Highest sales from texas.

SELECT *
FROM samplesuperstore
WHERE state = "taxes"
ORDER BY sales DESC;

-- Most profitable cities(5 rowa)
SELECT City, profit
FROM samplesuperstore
ORDER BY Profit DESC
LIMIT 5;
