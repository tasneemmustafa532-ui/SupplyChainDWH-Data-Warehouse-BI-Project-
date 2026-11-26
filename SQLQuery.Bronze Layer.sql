CREATE DATABASE SupplyChainDWH;
GO


USE SupplyChainDWH;
GO

CREATE SCHEMA Bronze;
GO

CREATE SCHEMA Silver;
GO

CREATE SCHEMA Gold;
GO

-- Customers

-- ========= 1- Nulls =========

SELECT 
	SUM(CASE WHEN Customer_Id IS NULL OR Customer_Id = '' THEN 1 ELSE 0 END ) AS blank_Customer_id,
	SUM(CASE WHEN [Customer_Fname] IS NULL OR [Customer_Fname] = '' THEN 1 ELSE 0 END) AS blank_Fname,	
	SUM(CASE WHEN [Customer_Lname] IS NULL OR [Customer_Lname] = '' THEN 1 ELSE 0 END) AS blank_Lname,
	SUM(CASE WHEN [Customer_Segment] IS NULL OR [Customer_Segment] = '' THEN 1 ELSE 0 END) AS blank_Segmant,
	SUM(CASE WHEN [Customer_City] IS NULL OR [Customer_City] = '' THEN 1 ELSE 0 END) AS blank_City,
	SUM(CASE WHEN [Customer_State] IS NULL OR [Customer_State]= '' THEN 1 ELSE 0 END) AS blank_State,
	SUM(CASE WHEN [Customer_Street] IS NULL OR [Customer_Street] = '' THEN 1 ELSE 0 END) AS blank_Sreet,
	SUM(CASE WHEN [Customer_Zipcode] IS NULL OR [Customer_Zipcode] = '' THEN 1 ELSE 0 END) AS blank_Zipcode,
	SUM(CASE WHEN [Customer_Country] IS NULL OR [Customer_Country] = '' THEN 1 ELSE 0 END) AS blank_Country,
	SUM(CASE WHEN [Customer_Birth_Date] IS NULL OR [Customer_Birth_Date] = '' THEN 1 ELSE 0 END) AS blank_Birth_Date
FROM Bronze.[Customers];

-------- values that fail numeric conversion =========
SELECT * 
FROM [Bronze].[Customers]
WHERE TRY_CAST([Customer_Id] AS INT) IS NULL;

SELECT * 
FROM Bronze.[Customers]
WHERE TRY_CAST([Customer_Zipcode] AS float) IS NULL;

SELECT * 
FROM Bronze.[Customers]
WHERE TRY_CAST([Latitude] AS float) IS NULL;

SELECT * 
FROM Bronze.[Customers]
WHERE TRY_CAST([Longitude] AS float) IS NULL;

SELECT * 
FROM Bronze.[Customers]
WHERE TRY_CAST([Customer_Birth_Date] AS datetime) IS NULL;

-- ========= Duplicates IDs =========
SELECT [Customer_Id],
	COUNT(*) AS CNT
FROM Bronze.[Customers]
GROUP BY ([Customer_Id])
HAVING COUNT(*) > 1;

-- =========Total rows count =========
SELECT COUNT(*) AS total_rows
FROM [Bronze].[Customers] ;


-------- Orders
------- NULLS --------
SELECT 
	SUM(CASE WHEN Order_Id IS NULL OR Order_Id = '' THEN 1 ELSE 0 END ) AS blank_Order_id,
	SUM(CASE WHEN [Order_Item_Id] IS NULL OR [Order_Item_Id] = '' THEN 1 ELSE 0 END) AS blank_Order_Item_id,	
	SUM(CASE WHEN [Customer_Id] IS NULL OR [Customer_Id] = '' THEN 1 ELSE 0 END) AS blank_Customer_id,
	SUM(CASE WHEN [Product_Card_Id] IS NULL OR [Product_Card_Id] = '' THEN 1 ELSE 0 END) AS blank_Product_id,
	SUM(CASE WHEN [Order_Region] IS NULL OR [Order_Region] = '' THEN 1 ELSE 0 END) AS blank_Order_Region,
	SUM(CASE WHEN [Order_State] IS NULL OR [Order_State]= '' THEN 1 ELSE 0 END) AS blank_State,
	SUM(CASE WHEN [order_date_DateOrders] IS NULL OR [order_date_DateOrders] = '' THEN 1 ELSE 0 END) AS blank_order_date,
	SUM(CASE WHEN [Order_Zipcode] IS NULL OR [Order_Zipcode] = '' THEN 1 ELSE 0 END) AS blank_Zipcode,
	SUM(CASE WHEN [shipping_date_DateOrders] IS NULL OR [shipping_date_DateOrders] = '' THEN 1 ELSE 0 END) AS blank_shipping_date,
	SUM(CASE WHEN [salesman_id] IS NULL OR [salesman_id] = '' THEN 1 ELSE 0 END) AS Salesman_id
FROM [Bronze].[Orders];

--======values that fail numeric conversion =========


SELECT * 
FROM [Bronze].[Orders]
WHERE TRY_CAST([Order_Id] AS INT) IS NULL;

SELECT * 
FROM [Bronze].[Orders]
WHERE TRY_CAST([Order_Item_Id] AS INT) IS NULL;

SELECT * 
FROM [Bronze].[Orders]
WHERE TRY_CAST([Customer_Id] AS INT) IS NULL;

SELECT * 
FROM [Bronze].[Orders]
WHERE TRY_CAST([Product_card_Id] AS INT) IS NULL;

SELECT * 
FROM [Bronze].[Orders]
WHERE TRY_CAST([Days_for_shipment_scheduled] AS INT) IS NULL;

SELECT * 
FROM [Bronze].[Orders]
WHERE TRY_CAST([Order_Item_Quantity] AS INT) IS NULL;

SELECT * 
FROM [Bronze].[Orders]
WHERE TRY_CAST([Order_Item_Total] AS INT) IS NULL;

SELECT * 
FROM [Bronze].[Orders]
WHERE TRY_CAST( [salesman_id] AS INT) IS NULL;

SELECT * 
FROM [Bronze].[Orders]
WHERE TRY_CAST( [Order_Item_Discount] AS INT) IS NULL;

SELECT * 
FROM [Bronze].[Orders]
WHERE TRY_CAST([Order_Item_Profit_Ratio] AS INT) IS NULL;

SELECT * 
FROM [Bronze].[Orders]
WHERE TRY_CAST([order_date_DateOrders] AS datetime) IS NULL;

--------- -- ========= Duplicates IDs =========
SELECT Order_Item_id,
	COUNT(*) AS CNT
FROM Bronze.[Orders]
GROUP BY (Order_item_id)
HAVING COUNT(*) > 1;


-- ========= Total rows count =========
SELECT COUNT(*) AS total_rows
FROM Bronze.[Orders];

-------------- Products
------- NULLS --------
SELECT 
	SUM(CASE WHEN Product_Card_Id IS NULL OR Product_Card_Id = '' THEN 1 ELSE 0 END ) AS blank_Product_id,
	SUM(CASE WHEN [Product_Name] IS NULL OR [Product_Name] = '' THEN 1 ELSE 0 END) AS blank_Product_Name,
	SUM(CASE WHEN [Category_Id] IS NULL OR [Category_Id] = '' THEN 1 ELSE 0 END) AS blank_Category_id,
	SUM(CASE WHEN [Category_Name] IS NULL OR [Category_Name] = '' THEN 1 ELSE 0 END) AS blank_Category_Name,
	SUM(CASE WHEN [Department_Id] IS NULL OR [Department_Id] = '' THEN 1 ELSE 0 END) AS blank_Department_Id,
	SUM(CASE WHEN [Department_Name] IS NULL OR [Department_Name] = '' THEN 1 ELSE 0 END) AS [Department_Name]
FROM [Bronze].Products;

--========= values that fail numeric conversion =========

SELECT * 
FROM Bronze.[Products]
WHERE TRY_CAST([Product_Card_Id] AS INT) IS NULL;


SELECT * 
FROM Bronze.[Products]
WHERE TRY_CAST([Product_Price] AS INT) IS NULL;


SELECT * 
FROM Bronze.[Products]
WHERE TRY_CAST([Category_Id] AS INT) IS NULL;


SELECT * 
FROM Bronze.[Products]
WHERE TRY_CAST([Department_Id] AS INT) IS NULL;

--Duplicates IDs =========
SELECT Product_Card_id,
	COUNT(*) AS CNT
FROM Bronze.[Products]
GROUP BY (Product_Card_id)
HAVING COUNT(*) > 1;


--========= Total rows count =========
SELECT COUNT(*) AS total_rows
FROM Bronze.[Products];

-------- Salseman
-- ========= Nulls =========

SELECT 
	SUM(CASE WHEN Salesman_Id IS NULL OR Salesman_id = '' THEN 1 ELSE 0 END ) AS blank_Salesman_id,
	SUM(CASE WHEN [Salesman_Fname] IS NULL OR [Salesman_Fname] = '' THEN 1 ELSE 0 END) AS blank_Salesman_Fname,
	SUM(CASE WHEN [Salesman_Lname] IS NULL OR [Salesman_Lname]  = '' THEN 1 ELSE 0 END) AS blank_sales_lname,
	SUM(CASE WHEN [Hire_Date] IS NULL OR [Hire_Date]= '' THEN 1 ELSE 0 END) AS blank_Hire_date,
	SUM(CASE WHEN [Region] IS NULL OR [Region] = '' THEN 1 ELSE 0 END) AS blank_Region,
	SUM(CASE WHEN [Commission_Rate] IS NULL OR [Commission_Rate] = '' THEN 1 ELSE 0 END) AS blank_Commission_Rate
FROM [Bronze].[Salesman];

--========= values that fail numeric conversion =========

SELECT * 
FROM Bronze.[Salesman]
WHERE TRY_CAST([Salesman_Id] AS INT) IS NULL;

SELECT * 
FROM Bronze.[Salesman]
WHERE TRY_CAST([Hire_Date] AS date) IS NULL;

SELECT * 
FROM Bronze.[Salesman]
WHERE TRY_CAST([Commission_Rate] AS INT) IS NULL;

----Duplicates IDs =========
SELECT Salesman_Id,
	COUNT(*) AS CNT
FROM Bronze.[Salesman]
GROUP BY (Salesman_id)
HAVING COUNT(*) > 1;


--========= Total rows count =========
SELECT COUNT(*) AS total_rows
FROM Bronze.[Salesman];

