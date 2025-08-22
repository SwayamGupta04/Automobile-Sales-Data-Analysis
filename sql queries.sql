
USE automobiledb;
Select *from cleaned_automobile_sales_data;

select *from cleaned_automobile_sales_data;

-- Total Sales by Fuel_Type--

SELECT Fuel_Type, 
       SUM(Units_Sold) AS total_units_sold,
       SUM(Revenue) AS total_revenue
FROM cleaned_automobile_sales_data
GROUP BY Fuel_Type
ORDER BY total_units_sold DESC;

-- Top 10 Best-Selling Models--

SELECT Model, 
       SUM(Units_Sold) AS total_units_sold
FROM cleaned_automobile_sales_data
GROUP BY Model
ORDER BY total_units_sold DESC
LIMIT 10;

-- Monthly Sales Trend --

SELECT DATE_FORMAT(Date, '%Y-%m') AS month,
       SUM(Units_Sold) AS total_units_sold,
       SUM(Revenue) AS total_revenue
FROM cleaned_automobile_sales_data
GROUP BY month
ORDER BY month;

-- Average Price by Body Type --

SELECT Body_Type,
       ROUND(AVG(Price), 2) AS avg_price
FROM cleaned_automobile_sales_data
GROUP BY Body_Type
ORDER BY avg_price DESC;

 -- Inventory Status by City--

SELECT City,
       SUM(Inventory_Left) AS total_inventory
FROM cleaned_automobile_sales_data
GROUP BY City
ORDER BY total_inventory DESC;

-- Revenue by Region & Fuel Type --

SELECT Region, Fuel_Type,
       SUM(Revenue) AS total_revenue
FROM cleaned_automobile_sales_data
GROUP BY Region, Fuel_Type
ORDER BY Region, total_revenue DESC;

-- Customer Interest Trends --

SELECT Customer_Interest,
       SUM(Units_Sold) AS total_units_sold
FROM cleaned_automobile_sales_data
GROUP BY Customer_Interest
ORDER BY total_units_sold DESC;

-- Top 5 Cities with Highest Revenue-- 

SELECT City,
       SUM(Revenue) AS total_revenue
FROM cleaned_automobile_sales_data
GROUP BY City
ORDER BY total_revenue DESC
LIMIT 5;

-- Most Popular Fuel Type by Region --

SELECT Region, Fuel_Type,
       SUM(Units_Sold) AS total_units
FROM cleaned_automobile_sales_data
GROUP BY Region, Fuel_Type
ORDER BY Region, total_units DESC;

-- Sales Performance by Income Bracket --

SELECT Income_Bracket,
       COUNT(*) AS total_customers,
       SUM(Units_Sold) AS total_units_sold,
       ROUND(AVG(Revenue), 2) AS avg_revenue
FROM cleaned_automobile_sales_data
GROUP BY Income_Bracket
ORDER BY total_units_sold DESC;