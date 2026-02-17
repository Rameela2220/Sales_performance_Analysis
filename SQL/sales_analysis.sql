
SELECT ROUND(SUM(sales),2)AS Total_Sales
FROM sample_superstore_cleaned;

SELECT ROUND(SUM(Profit),2)AS Total_Profit
FROM sample_superstore_cleaned;

SELECT COUNT(DISTINCT Order_ID)AS Total_Orders
FROM sample_superstore_cleaned;

SELECT Region,
ROUND(SUM(Sales),2)AS Total_Sales
FROM sample_superstore_cleaned
GROUP BY Region
ORDER BY Total_Sales DESC;

SELECT Product_Name,
ROUND(SUM(Sales),2)AS Total_Sales
FROM sample_superstore_cleaned
GROUP BY Product_Name
ORDER BY Total_Sales DESC
LIMIT 10;

SELECT YEAR(Order_Date)AS Year,
ROUND(SUM(Sales),2)AS Total_Sales
FROM sample_superstore_cleaned
GROUP BY Year
ORDER BY Year;

SELECT YEAR(Order_Date)AS Year,
MONTH(Order_Date)AS Month,
ROUND(SUM(Sales),2)AS Monthly_Sales
FROM sample_superstore_cleaned
GROUP BY Year,Month
ORDER BY Year,Month;

SELECT Customer_Name,
ROUND(SUM(Sales),2)AS Total_Sales
FROM sample_superstore_cleaned
GROUP BY Customer_Name
ORDER BY Total_Sales DESC
LIMIT 5;

SELECT 
ROUND((SUM(Profit)/SUM(Sales))*100,2)AS Profit_Margin_Percentage
FROM sample_superstore_cleaned;



