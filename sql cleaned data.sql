use may11;
select * from cleaned_superstore;

-- Total Rcords
SELECT count(*) as Total_Records
 FROM cleaned_superstore;
 
 -- Describe Data
describe cleaned_superstore;

-- Total Sales
SELECT SUM(Sales) AS Total_Sales
FROM cleaned_superstore;

-- Total Profit
SELECT Sum(Profit) as Total_Profit
from cleaned_superstore;

-- Total Customers
SELECT  COUNT(DISTINCT `Customer`) AS Total_Customers
FROM cleaned_superstore;

-- Total Orders
SELECT COUNT(DISTINCT `Order_ID`) AS Total_Orders
FROM cleaned_superstore;

-- top 10 customers by sales
SELECT Customer,sum(Sales) as Total_sales
from cleaned_superstore group by Customer
order by Total_sales Desc limit 10;

-- top 10 product by Sales
SELECT Product,sum(Sales) as Total_sales
from cleaned_superstore group by Product
order by Total_sales Desc limit 10;

-- Sales by Category
SELECT
    Category,SUM(Sales) AS Total_Sales
FROM cleaned_superstore
GROUP BY Category
ORDER BY Total_Sales DESC;

-- Profit by Category
SELECT
    Category,SUM(Profit) AS Total_Profit
FROM cleaned_superstore
GROUP BY Category
ORDER BY Total_Profit DESC;

-- Sales by Region
 SELECT Region,SUM(Sales) AS Total_Sales
FROM cleaned_superstore
GROUP BY Region
ORDER BY Total_Sales DESC;

-- Profit by Region
SELECT
    Region, SUM(Profit) AS Total_Profit
FROM cleaned_superstore
GROUP BY Region
ORDER BY Total_Profit DESC;

-- Top 10 states by sales
SELECT State, sum(Sales) as Total_Sales
FROM cleaned_superstore
group by state
order by Total_Sales desc limit 10;

-- Average order value
SELECT(SUM(Sales) / COUNT(DISTINCT `Order_ID`)) AS Average_Order_Value
FROM cleaned_superstore;