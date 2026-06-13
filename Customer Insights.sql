SELECT * FROM SalesData;

-- Data Quality Check
SELECT * FROM SalesData 
WHERE Total_Amount <= 0 OR Quantity <= 0;

-- improvment
DELETE FROM SalesData 
WHERE Total_Amount <= 0 OR Quantity <= 0;

--Summary
SELECT 
    SUM(Total_Amount) AS Total_Revenue,
    AVG(Unit_Price) AS Average_Price,
    MAX(Total_Amount) AS Highest_Transaction,
    COUNT(Transaction_ID) AS Total_Orders
FROM SalesData; 

-- best sales
SELECT TOP 5 
    Product_Name, 
    SUM(Quantity) AS Total_Quantity_Sold,
    SUM(Total_Amount) AS Total_Sales
FROM SalesData
GROUP BY Product_Name
ORDER BY Total_Sales DESC;


--إجمالي المبيعات
SELECT SUM(Total_Amount) FROM SalesData;

-- اكتر منتج بيتباع 
SELECT Product_Name, SUM(Quantity) AS TotalQty 
FROM SalesData 
GROUP BY Product_Name 
ORDER BY TotalQty DESC;


--المبيعات حسب Region
SELECT Region, SUM(Total_Amount) AS Revenue 
FROM SalesData 
GROUP BY Region;

--Payment Methods
SELECT 
    Payment_Method, 
    COUNT(*) AS Usage_Count,
    CAST(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM SalesData) AS DECIMAL(10,2)) AS Percentage
FROM SalesData
GROUP BY Payment_Method;

-- sales based on gender
SELECT 
    Product_Category, 
    Customer_Gender, 
    SUM(Total_Amount) AS Total_Sales,
    COUNT(*) AS Number_of_Orders
FROM SalesData
GROUP BY Product_Category, Customer_Gender
ORDER BY Product_Category;

-- sales based on age
SELECT 
    CASE 
        WHEN Customer_Age < 30 THEN 'Youth'
        WHEN Customer_Age BETWEEN 30 AND 50 THEN 'Adult'
        ELSE 'Senior'
    END AS Age_Group,
    SUM(Total_Amount) AS Total_Revenue
FROM SalesData
GROUP BY 
    CASE 
        WHEN Customer_Age < 30 THEN 'Youth'
        WHEN Customer_Age BETWEEN 30 AND 50 THEN 'Adult'
        ELSE 'Senior'
    END;


-- VIP Customers
SELECT TOP 10 
    Customer_ID, 
    Customer_Gender,
    COUNT(Transaction_ID) AS Number_of_Purchases,
    SUM(Total_Amount) AS Total_Spent
FROM SalesData
GROUP BY Customer_ID, Customer_Gender
ORDER BY Total_Spent DESC;

-- Weekdays Analysis
SELECT 
    DATEPART(WEEKDAY, Date) AS Day_Number,
    DATENAME(WEEKDAY, Date) AS Day_Name,
    COUNT(*) AS Total_Transactions,
    SUM(Total_Amount) AS Total_Revenue
FROM SalesData
GROUP BY DATEPART(WEEKDAY, Date), DATENAME(WEEKDAY, Date)
ORDER BY Day_Number;


-- Time-Series
SELECT 
    MONTH(Date) AS Month_Number, 
    DATENAME(MONTH, Date) AS Month_Name,
    SUM(Total_Amount) AS Monthly_Revenue
FROM SalesData
GROUP BY MONTH(Date), DATENAME(MONTH, Date)
ORDER BY Month_Number;


-- Average Value of Order 
SELECT 
    AVG(Total_Amount) AS Average_Order_Value
FROM SalesData;

