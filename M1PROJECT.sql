use Project;

--KPI 1 : TOTAL SALES--
SELECT 
ROUND (SUM(Sales),0) AS Total_Sales
FROM m1project;

--KPI 2 : PROFIT MARGIN(%)--

SELECT 
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 0) AS Profit_Margin
FROM m1project;

--KPI 3 : AVG ORDER VALUE--

SELECT 
   ROUND (Avg(Sales),2) AS Avg_Order_Value
FROM m1project;

--SALES BY SEGMENT--

SELECT Segment, 
ROUND(SUM(Sales) / 100000.0, 2) AS Total_Sales
FROM m1project
GROUP BY Segment;

--SALES TREND--

SELECT 
    DATENAME(MONTH, Order_Date) AS Month_Name,
    MONTH(Order_Date) AS Month_Number,
    ROUND(SUM(Sales) / 100000.0, 2) AS Total_Sales_Lakhs
FROM m1project
GROUP BY MONTH(Order_Date), DATENAME(MONTH, Order_Date)
ORDER BY Month_Number;

--SALES BY REGION--
 
SELECT Region, 
ROUND(SUM(Sales) / 100000.0, 2) AS Total_Sales
FROM m1project
GROUP BY Region;

--TOP 10 PRODUCTS--

SELECT TOP 10 
    Sub_Category, 
    ROUND(SUM(Sales) / 100000.0, 2) AS Total_Sales
FROM m1project
GROUP BY Sub_Category
ORDER BY Total_Sales DESC;

--PROFIT BY YEAR--

SELECT YEAR(Order_Date) AS Year, 
ROUND(SUM(Profit),0) AS Total_Profit
FROM m1project
GROUP BY YEAR(Order_Date)
ORDER BY Year;

--SALES BY CATEGORY--

SELECT Category, 
ROUND(SUM(Sales) / 100000.0, 2) AS Total_Sales
FROM m1project
GROUP BY Category;










