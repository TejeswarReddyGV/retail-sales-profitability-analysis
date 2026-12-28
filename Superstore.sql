CREATE DATABASE retail_sales;
USE retail_sales;
#display first 10 data
select* FROM superstore LIMIT 10;
#count total records
SELECT COUNT(*) AS Total_Records FROM superstore;
#Check column names and data types
DESCRIBE superstore
#Check total sales
SELECT SUM(Sales) as Total_Sales From superstore;
#Total _profits
SELECT SUM(Profit) AS Total_Profit FROM superstore;
#Sales by category
Select Category,SUM(Sales) AS Total_sales From superstore group by Category order by Total_sales desc;
#profits by region
SELECT
    Region,
    SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Region
ORDER BY Total_Profit DESC;
#Top 10 products by sales
SELECT
    `Product Name`,
    SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY `Product Name`
ORDER BY Total_Sales DESC
LIMIT 10;
#Find products with negative profit
SELECT
    'Product Name',
    SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY 'Product Name'
HAVING SUM(Profit) < 0
ORDER BY Total_Profit;
#monthly sales
SELECT
    DATE_FORMAT(`Order Date`, '%Y-%m') AS Month,
    SUM(Sales) AS Monthly_Sales
FROM superstore
GROUP BY DATE_FORMAT(`Order Date`, '%Y-%m')
ORDER BY Month;
#avg order value
SELECT
    AVG(Order_Sales) AS Average_Order_Value
FROM (
    SELECT
        `Order ID`,
        SUM(Sales) AS Order_Sales
    FROM superstore
    GROUP BY `Order ID`
) AS OrderSummary;

#top10 customers
SELECT
    `Customer Name`,
    SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY `Customer Name`
ORDER BY Total_Sales DESC
LIMIT 10;
