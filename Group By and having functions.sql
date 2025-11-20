-- GROUP BY

-- 1.Which region generates the most revenue?

SELECT
region,
SUM(sales) AS total_sales
FROM orders
GROUP BY region
ORDER BY total_sales DESC;

-- 2.Which product categories are most profitable?

SELECT
category,
SUM(profit) AS total_profit
FROM orders
GROUP BY category
ORDER BY total_profit DESC;

-- 3.How many orders come from each customer type?

SELECT
segment,
COUNT(*) AS order_count
FROM orders
GROUP BY segment
ORDER BY order_count DESC;

-- 3.What's the sales performance by region AND category?

SELECT
region,
category,
SUM(sales) AS total_sales
FROM orders
GROUP BY region, category
ORDER BY region, total_sales DESC;

-- GROUP BY FUNCTION

-- 1.Which region generates the most revenue?

SELECT
region,
SUM(sales) AS total_sales
FROM orders
GROUP BY region
ORDER BY total_sales DESC;

-- 2.Which product categories are most profitable?

SELECT
category,
SUM(profit) AS total_profit
FROM orders
GROUP BY category
ORDER BY total_profit DESC;

-- 3.How many orders come from each customer type?

SELECT
segment,
COUNT(*) AS order_count
FROM orders
GROUP BY segment
ORDER BY order_count DESC;

-- 4.What's the sales performance by region AND category?

SELECT
region,
category,
SUM(sales) AS total_sales
FROM orders
GROUP BY region, category
ORDER BY region, total_sales DESC; 

-- HAVING FUNCTION

-- 1.Which categories have total profit above $50,000?

SELECT
category,
SUM(profit) AS total_profit
FROM orders
GROUP BY category
HAVING total_profit > 50000
ORDER BY total_profit DESC;

-- 2.Which regions have fewer than 500 orders?

SELECT
region,
COUNT(*) AS order_count
FROM orders
GROUP BY region
HAVING order_count < 500
ORDER BY order_count;

-- 3.Are any categories losing money overall?

SELECT
category,
SUM(profit) AS total_profit
FROM orders
GROUP BY category
HAVING total_profit < 0
ORDER BY total_profit;

-- 4.Which customer segments have an average order value above $200?

SELECT
segment,
AVG(sales) AS avg_order_value
FROM orders
GROUP BY segment
HAVING avg_order_value > 200
ORDER BY avg_order_value DESC;





