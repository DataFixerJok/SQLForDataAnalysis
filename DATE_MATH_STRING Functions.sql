USE ecommerce;

SELECT *
FROM orders

-- UPPER CASE

SELECT
 State,
 UPPER(state) AS State_Lowercase
FROM orders
LIMIT 5;

-- LOWER CASE 

SELECT
 State,
 LOWER(State) AS State_Lowercase
FROM orders
LIMIT 5;

-- TRIMS

SELECT
 State,
 TRIM(State) AS State_Clean,
 LENGTH(State) AS Original_Length,
 LENGTH(TRIM(State)) AS Clean_Length
FROM orders
LIMIT 5;

-- CONCATENATE

SELECT
 Catrgory,
 City,
 State,
CONCAT(Category, ', ', State) AS Full_Location
FROM orders
LIMIT 5;

-- LIFT

SELECT
 Product_Names,
 LEFT(Product_Name, 15) AS Short_Product_Name
FROM orders
LIMIT 5;

-- RIGHT

SELECT
 Postal_Code,
 RIGHT(Postal_Code, 2) AS Last_Two_Digits
FROM orders
LIMIT 2;

-- LIKE 

SELECT
 Product_Name,
 Category,
 Sales
FROM orders
WHERE Product_Name LIKE '%Chair%';

-- Find states starting with 'C'
SELECT DISTINCT State
FROM orders
WHERE State LIKE 'C%';


-- Find products ending with 'Table'
SELECT Product_Name
FROM orders
WHERE Product_Name LIKE '%Table';


-- Find exactly 5-letter states
SELECT DISTINCT State
FROM orders
WHERE State LIKE '_____';

--  MONTH()
-- Find which months have the highest or lowest sales.

SELECT
 Order_Date,
 MONTH(Order_Date) AS Month_Number
FROM orders
LIMIT 5;

-- Which months generate the most revenue?

SELECT
 MONTH(Order_Date) AS Month,
 ROUND(SUM(Sales), 2) AS Monthly_Sales
FROM orders
GROUP BY MONTH(Order_Date)
ORDER BY Month;

-- MONTHNAME()

-- 

SELECT
 Order_Date,
 MONTHNAME(Order_Date) AS Month_Name
FROM orders
LIMIT 5;

-- Show sales by month with readable names.

SELECT
 MONTHNAME(Order_Date) AS Month,
 ROUND(SUM(Sales), 2) AS Total_Sales
FROM orders
GROUP BY MONTHNAME(Order_Date), MONTH(Order_Date)
ORDER BY MONTH(Order_Date);

-- WEEK()

-- Track weekly performance

SELECT
 Order_Date,
 WEEK(Order_Date) AS Week_Number
FROM orders
LIMIT 5;

-- Which weeks have the highest sales?

SELECT
 YEAR(Order_Date) AS Year,
 WEEK(Order_Date) AS Week,
 ROUND(SUM(Sales), 2) AS Weekly_Sales
FROM orders
GROUP BY YEAR(Order_Date), WEEK(Order_Date)
ORDER BY Year, Week;


-- DATEDIFF()

SELECT
 Order_ID,
 Order_Date,
 Ship_Date,
DATEDIFF(Ship_Date, Order_Date) AS Days_To_Ship
FROM orders
LIMIT 10;

-- Which orders took longer than 5 days to ship?

SELECT
 Order_ID,
 Customer_Name,
 Order_Date,
 Ship_Date,
 DATEDIFF(Ship_Date, Order_Date) AS Days_To_Ship
FROM orders
WHERE DATEDIFF(Ship_Date, Order_Date) > 5
ORDER BY Days_To_Ship DESC;

-- What's the average shipping time by ship mode?

SELECT
 Ship_Mode,
 ROUND(AVG(DATEDIFF(Ship_Date, Order_Date)), 1) AS Avg_Days_To_Ship,
 COUNT(Order_ID) AS Order_Count
FROM orders
GROUP BY Ship_Mode
ORDER BY Avg_Days_To_Ship;