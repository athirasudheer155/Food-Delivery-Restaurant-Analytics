
CREATE DATABASE food_delivery_db;

USE food_delivery_db1;
SELECT *
FROM food_delivery
LIMIT 10;
SHOW TABLES;

SELECT COUNT(*) AS total_records
FROM food_delivery;
DESCRIBE food_delivery;
-- 4 – Query 7: Total unique restaurants
SELECT COUNT(DISTINCT Restaurant_Name) AS Total_Restaurants
FROM food_delivery;
-- 5 – Query 8: Total unique cities
SELECT COUNT(DISTINCT City) AS Total_Cities
FROM food_delivery;
-- 6 – Find all available cuisines
SELECT DISTINCT Cuisine
FROM food_delivery
ORDER BY Cuisine;
-- 7 – Top 10 highest-rated restaurants
SELECT
    Restaurant_Name,
    City,
    Avg_Rating_Restaurant
FROM food_delivery
GROUP BY
    Restaurant_Name,
    City,
    Avg_Rating_Restaurant
ORDER BY Avg_Rating_Restaurant DESC
LIMIT 10;
-- 8 – Top 10 most popular restaurants
SELECT
    Restaurant_Name,
    Restaurant_Popularity
FROM food_delivery
GROUP BY
    Restaurant_Name,
    Restaurant_Popularity
ORDER BY Restaurant_Popularity DESC
LIMIT 10;
-- 9 – Most popular cuisines
SELECT
    Cuisine,
    COUNT(*) AS Total_Food_Items
FROM food_delivery
GROUP BY Cuisine
ORDER BY Total_Food_Items DESC
LIMIT 10;
DESCRIBE food_delivery;
-- 10: Average Food Price by Cuisine
SELECT
    Cuisine,
    ROUND(AVG(Prices), 2) AS Average_Price
FROM food_delivery
GROUP BY Cuisine
ORDER BY Average_Price DESC;
-- 11: City-wise Average Food Price.
SELECT
    City,
    ROUND(AVG(Prices), 2) AS Average_Price
FROM food_delivery
GROUP BY City
ORDER BY Average_Price DESC;
-- 12: Top 10 Bestselling Food Items.


SELECT
    Item_Name,
    Cuisine,
    COUNT(*) AS Total_Records,
    SUM(Votes) AS Total_Votes
FROM food_delivery
WHERE UPPER(TRIM(Best_Seller)) = 'BESTSELLER'
GROUP BY Item_Name, Cuisine
ORDER BY Total_Votes DESC
LIMIT 10;
-- 13: Food Item Rating Distribution.
SELECT
    CASE
        WHEN Average_Rating >= 4.5 THEN '4.5 - 5.0'
        WHEN Average_Rating >= 4.0 THEN '4.0 - 4.49'
        WHEN Average_Rating >= 3.0 THEN '3.0 - 3.99'
        WHEN Average_Rating >= 2.0 THEN '2.0 - 2.99'
        ELSE 'Below 2.0'
    END AS Rating_Range,
    COUNT(*) AS Total_Records
FROM food_delivery
WHERE Average_Rating IS NOT NULL
GROUP BY Rating_Range
ORDER BY MIN(Average_Rating) DESC;
-- 14: Top 10 Most Expensive Food Items.
SELECT
    Restaurant_Name,
    Item_Name,
    Cuisine,
    Prices
FROM food_delivery
WHERE Prices IS NOT NULL
ORDER BY Prices DESC
LIMIT 10;
-- 15: Food Item Rating Distribution.
SELECT
    CASE
        WHEN Average_Rating >= 4.5 THEN '4.5 - 5.0'
        WHEN Average_Rating >= 4.0 THEN '4.0 - 4.49'
        WHEN Average_Rating >= 3.0 THEN '3.0 - 3.99'
        WHEN Average_Rating >= 2.0 THEN '2.0 - 2.99'
        ELSE 'Below 2.0'
    END AS Rating_Range,
    COUNT(*) AS Total_Records
FROM food_delivery
WHERE Average_Rating IS NOT NULL
GROUP BY Rating_Range
ORDER BY MIN(Average_Rating) DESC;
-- 16: Top 10 Restaurants with the Highest Customer Votes.


SELECT
    Restaurant_Name,
    City,
    SUM(Votes) AS Total_Votes
FROM food_delivery
GROUP BY Restaurant_Name, City
ORDER BY Total_Votes DESC
LIMIT 10;
-- 17 – Average Rating by City
SELECT
    City,
    ROUND(AVG(Average_Rating), 2) AS Avg_Rating,
    COUNT(DISTINCT Restaurant_Name) AS Total_Restaurants
FROM food_delivery
WHERE Average_Rating IS NOT NULL
GROUP BY City
ORDER BY Avg_Rating DESC;
-- 18: Food Price Range Analysis.
SELECT
    CASE
        WHEN Prices < 100 THEN 'Budget (Below 100)'
        WHEN Prices BETWEEN 100 AND 250 THEN 'Moderate (100-250)'
        WHEN Prices BETWEEN 251 AND 500 THEN 'Premium (251-500)'
        ELSE 'Luxury (Above 500)'
    END AS Price_Category,
    COUNT(*) AS Total_Items
FROM food_delivery
WHERE Prices IS NOT NULL
GROUP BY Price_Category
ORDER BY Total_Items DESC;