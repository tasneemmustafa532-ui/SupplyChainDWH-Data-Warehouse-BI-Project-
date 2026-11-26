-- ==================   Silver.Customers ==================

SELECT
	TRY_CAST(Customer_id AS INT)					AS customer_id,
	TRY_CAST([Customer_Fname] AS nvarchar(50))    AS   [Customer_Fname],
	TRY_CAST([Customer_Lname] AS nvarchar(50))   AS [Customer_Lname],	 
	TRY_CAST([Customer_Segment] AS nvarchar(50))		AS [Customer_Segment],
	TRY_CAST([Customer_City] AS nvarchar(50))		AS [Customer_City],
	TRY_CAST([Customer_State] AS nvarchar(50))		AS [Customer_State],
	TRY_CAST([Customer_Street] AS nvarchar(50))		AS [Customer_Street],
	TRY_CAST([Customer_Zipcode] AS float)	AS [Customer_Zipcode],
	TRY_CAST([Customer_Country] AS nvarchar(50))	AS [Customer_Country],
	TRY_CAST([latitude] AS DECIMAL(9,4))    AS [latitude],
	TRY_CAST([longitude] AS DECIMAL(9,4))   AS [longitude],
	TRY_CAST([Customer_Birth_Date] AS datetime2(7))  AS [Customer_Birth_Date]
INTO Silver.[Customers]
FROM [Bronze].[Customers];

ALTER TABLE Silver.[Customers] ALTER COLUMN Customer_id INT NOT NULL;
ALTER TABLE Silver.[Customers] ADD CONSTRAINT PK_Silver_Customers PRIMARY KEY (Customer_id);

------------ Silver.Orders
SELECT
	TRY_CAST([Order_id] AS INT)                          AS [Order_id],
	TRY_CAST([Order_Item_id] AS nvarchar(max))           AS [Order_Item_id],
	TRY_CAST([Customer_id] AS INT)                       AS [Customer_id],
	TRY_CAST([Product_Card_id] AS INT)                   AS [Product_Card_id],
	CASE UPPER(LTRIM(RTRIM([Type])))
		WHEN 'CASH'     THEN 'CASH'
		WHEN 'PAYMENT'  THEN 'PAYMENT'
		WHEN 'DEBIT'    THEN 'DEBIT'
		WHEN 'TRANSFER' THEN 'TRANSFER'
		ELSE UPPER(LTRIM(RTRIM([Type])))
	END                                                  AS [Type],
	TRY_CAST([Days_for_shipping_real] AS tinyint)        AS [Days_for_shipping_real],
	TRY_CAST([Days_for_shipment_scheduled] AS tinyint)   AS [Days_for_shipment_scheduled],
	TRY_CAST([Benefit_per_order] AS decimal(9,5))        AS [Benefit_per_order],
	CASE LOWER(LTRIM(RTRIM([Delivery_Status])))
		WHEN 'advance shipping' THEN 'Advance shipping'
		WHEN 'shipping on time' THEN 'Shipping on time'
		WHEN 'LATE DELIVERY'    THEN 'Late delivery'
		When 'Advance  shipping' Then 'Advance shipping'
		When 'Late  delivery'   Then  'Late delivery'
		When 'Shipping  canceled' Then 'Shipping canceled'
		ELSE LTRIM(RTRIM([Delivery_Status]))
	END                                                  AS [Delivery_Status],

	CASE 
		WHEN UPPER(LTRIM(RTRIM([Market]))) IN ('USCA', 'U.S.A', 'U.S.-...', 'USA','US AND CANADA','U.S.-CANADA',
		'US & CANADA','US  & CANADA','US  AND CANADA') THEN 'USCA'
		WHEN UPPER(LTRIM(RTRIM([Market]))) IN ('PACIFIC ASIA', 'PACIFIC  ASIA','APAC') THEN 'ASIA-PACIFIC'
		WHEN UPPER(LTRIM(RTRIM([Market]))) IN ('LATIN  AMERICA', 'LATIN AMERICA') THEN 'LATAM'
		WHEN UPPER(LTRIM(RTRIM([Market]))) IN ('EU') THEN 'EUROPE'
		WHEN UPPER(LTRIM(RTRIM([Market]))) IN ('AFR') THEN 'AFRICA'
		ELSE UPPER(LTRIM(RTRIM([Market])))
	END                                                  AS [Market],
	CASE UPPER(LTRIM(RTRIM([Order_Region])))
		WHEN 'US CENTER'   THEN 'US Center'
		WHEN 'US  CENTER'   THEN 'US Center'
		WHEN 'WEST OF USA'  THEN 'West of USA'
		WHEN 'CARIBBEAN'    THEN 'Caribbean'
		WHEN 'caribbean'    THEN 'Caribbean'
		WHEN 'central america' THEN 'Central America'
		When 'central  america' Then 'Central America'
		WHEN 'CENTRAL AMERICA' THEN 'Central America'
		WHEN 'SOUTH AMERICA'  THEN  'South America'
		When 'Eastern  Asia'  Then  'Eastern Asia'
		When 'northern  europe' Then 'Northern Europe'
		When 'Central  Africa' Then  'Central Africa'
		When 'East  of USA'    Then  'East of USA'
		When 'East  Africa'   Then   'East Africa'
		When 'Eastern  Europe' Then  'Eastern Europe'
		When 'North  Africa'  Then   'North Africa'
		When 'South  America' Then   'South America'
		When 'SOUTH  ASIA'    Then    'SOUTH ASIA'
		When 'SOUTH OF  USA' Then    'South of USA'
		When 'Southeast  Asia' Then   'Southeast Asia'
		When 'Southern  Africa' Then  'Southern Africa'
		When  'Southern  Europe' Then 'Southern Europe'
		When 'West  Africa'   Then    'West Africa'
		When 'West  Asia'     Then    'West Asia'
		When 'West  of USA'   Then    'West of USA'
		When 'Western  Europe' Then   'Western Europe'
		ELSE LTRIM(RTRIM([Order_Region]))
	END                                                  AS [Order_Region],
	TRY_CAST([Order_State] AS nvarchar(50))              AS [Order_State],
	UPPER(LTRIM(RTRIM([Order_Status])))                  AS [Order_Status],
	TRY_CAST([Late_delivery_risk] AS bit)                AS [Late_delivery_risk],
	CASE
		WHEN [Order_Zipcode] IS NULL OR LTRIM(RTRIM(TRY_CAST([Order_Zipcode] AS nvarchar(50)))) IN ('', 'NULL')
			THEN 'Unknown'
		ELSE LTRIM(RTRIM(TRY_CAST([Order_Zipcode] AS nvarchar(50))))
	END                                                  AS [Order_Zipcode],
	TRY_CAST([order_date_DateOrders] AS datetime)        AS [order_date],
	TRY_CAST([shipping_date_DateOrders] AS datetime)    AS [shipping_date],
	CASE UPPER(LTRIM(RTRIM([Shipping_Mode])))
		WHEN 'Standard'  THEN 'Standard  Class'
		WHEN 'Std Class'   THEN 'Standard Class'
		WHEN 'FIRST CLASS' THEN  'First Class'
		WHEN 'STANDARD CLASS' THEN 'Standard Class'
		WHEN '1st Class'   THEN   'First Class'
		WHEN 'SECOND CLASS' THEN  'Second Class'
		WHEN 'first class' THEN   'First Class'
		WHEN '2nd Class'  THEN    'Second Class'
		WHEN 'standard class'THEN 'Standard Class'
		WHEN 'SAME DAY'   THEN    'Same Day'
		When 'Same-Day'   Then    'Same Day'
		When 'Same  Day'  Then    'Same Day'
		When 'First  Class' Then  'First Class'
		When 'Second  Class' Then 'Second Class'
		When 'Standard  Class' Then 'Standard Class'
		When 'Std  Class'  Then   'Standard Class'
		ELSE LTRIM(RTRIM([Shipping_Mode]))
	END                                                  AS [Shipping_Mode],
	
	TRY_CAST([Order_Item_Discount] AS decimal(9,4))      AS [Order_Item_Discount],
	TRY_CAST([Order_Item_Profit_Ratio] AS decimal(9,4))  AS [Order_Item_Profit_Ratio],
	TRY_CAST([Order_Item_Quantity] AS INT)               AS [Order_Item_Quantity],
	TRY_CAST([Order_Item_Total] AS float)                AS [Order_Item_Total],
	TRY_CAST([salesman_id] AS smallint)                  AS [salesman_id]
INTO [Silver].[Orders]
FROM [Bronze].[Orders];

Alter TABLE Silver.[Orders] Alter Column Order_Item_Id Nvarchar(100) NOT NULL;
ALTER TABLE Silver.[Orders] ALTER COLUMN Order_Item_id INT NOT NULL;
ALTER TABLE Silver.[Orders] ADD CONSTRAINT PK_Silver_Orders PRIMARY KEY (Order_Item_id);

-----------Silver. Products
SELECT
	TRY_CAST([Product_Card_Id] AS smallint)		AS [Product_Card_Id],
	TRY_CAST([Product_Name] AS nvarchar(50))		AS [Product_Name],
	TRY_CAST( [Product_Price] AS float)     AS [Product_Price],
	TRY_CAST([Product_Status] AS tinyint)		AS [Product_Status],
	TRY_CAST([Category_Id] AS tinyint)    AS [Category_id],
	TRY_CAST([Category_Name] AS nvarchar(50))   AS [Category_Name],
	TRY_CAST([Department_Id] AS INT)    	   AS [Department_Id],
	TRY_CAST([Department_Name] AS nvarchar(50))	    	AS [Department_Name]
INTO Silver.[Products]
FROM [Bronze].[Products];

ALTER TABLE Silver.[Products] ALTER COLUMN Product_Card_Id INT NOT NULL;
ALTER TABLE Silver.[Products] ADD CONSTRAINT PK_Silver_Products PRIMARY KEY (Product_Card_Id);

------------Silver.Salesman
SELECT
	TRY_CAST(Salesman_Id AS smallint)	   	AS Salesman_Id,
	TRY_CAST(Salesman_Fname AS nvarchar(50)) AS Salesman_Fname,
	TRY_CAST(Salesman_Lname AS nvarchar(50)) AS [Salesman_Lname],
	TRY_CAST(Salesman_Email AS nvarchar(50)) AS [Salesman_Email],
	TRY_CAST(Market AS nvarchar(50))   	     AS [Market],
	TRY_CAST(Region AS nvarchar(50))         AS [Region],
	TRY_CAST(Hire_Date AS date)              AS [Hire_Date],
	TRY_CAST(Commission_Rate AS float)       AS [Commission_Rate]
INTO Silver.[Salesman]
FROM [Bronze].[Salesman];

ALTER TABLE Silver.[Salesman] ALTER COLUMN Salesman_Id INT NOT NULL;
ALTER TABLE Silver.[Salesman] ADD CONSTRAINT PK_Silver_Salesman PRIMARY KEY (Salesman_Id);

SELECT TOP 5 *
FROM Silver.Customers;


SELECT TOP 5 *
FROM Silver.Orders;


SELECT TOP 5 *
FROM Silver.Products;


SELECT TOP 5 *
FROM Silver.Salesman;