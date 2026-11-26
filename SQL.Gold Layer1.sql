-- DimDate

CREATE TABLE Gold.DimDate (
	datekey    INT NOT NULL PRIMARY KEY,
	full_date  DATE NOT NULL,
	[year]     INT NOT NULL,
	[quarter]  INT NOT NULL,
	[month]    INT NOT NULL,
	month_name VARCHAR(20) NOT NULL,
	[day]	   INT NOT NULL,
	day_name   VARCHAR(20) NOT NULL,
	is_weekend BIT NOT NULL
);
GO

;WITH DateSeries AS (
    SELECT CAST('2015-01-01' AS DATE) AS dt
    UNION ALL
    SELECT DATEADD(DAY, 1, dt)
    FROM DateSeries
    WHERE dt < '2018-01-31'
)
INSERT INTO Gold.DimDate (
    datekey,
    full_date,
    [year],
    [quarter],
    [month],
    month_name,
    [day],
    day_name,
    is_weekend
)
SELECT
    CAST(CONVERT(VARCHAR(8), dt, 112) AS INT) AS datekey,
    dt AS full_date,
    YEAR(dt) AS [year],
    DATEPART(QUARTER, dt) AS [quarter],
    MONTH(dt) AS [month],
    DATENAME(MONTH, dt) AS month_name,
    DAY(dt) AS [day],
    DATENAME(WEEKDAY, dt) AS day_name,
    CASE WHEN DATENAME(WEEKDAY, dt) IN ('Saturday', 'Sunday') THEN 1 ELSE 0 END AS is_weekend
FROM DateSeries
OPTION (MAXRECURSION 2000);

SELECT MIN(datekey) AS min_dim_date, MAX(datekey) AS max_dim_date
FROM Gold.DimDate;

-- DimCustomers
SELECT *
INTO Gold.DimCustomers
FROM [Silver].[Customers];

ALTER TABLE Gold.DimCustomers ALTER COLUMN Customer_Id INT NOT NULL;
ALTER TABLE Gold.DimCustomers ADD CONSTRAINT PK_DimCustomers PRIMARY KEY (Customer_Id);


-- DimProducts
SELECT *
INTO Gold.DimProducts
FROM [Silver].[Products];

ALTER TABLE Gold.DimProducts ALTER COLUMN Product_Card_Id INT NOT NULL;
ALTER TABLE Gold.DimProducts ADD CONSTRAINT PK_DimProducts PRIMARY KEY (Product_Card_Id);

-- DimSalesman
SELECT *
INTO Gold.DimSalesman
FROM [Silver].[Salesman];

ALTER TABLE Gold.DimSalesman ALTER COLUMN Salesman_Id INT NOT NULL;
ALTER TABLE Gold.DimSalesman ADD CONSTRAINT PK_DimSalesman PRIMARY KEY (Salesman_Id);

--------FactOrders
SELECT *
INTO Gold.FactOrders
FROM  [Silver].[Orders];

ALTER TABLE Gold.FactOrders ALTER COLUMN Order_Item_Id INT NOT NULL;
ALTER TABLE Gold.FactOrders ADD CONSTRAINT PK_FactOrders PRIMARY KEY (Order_Item_Id);
ALTER TABLE Gold.FactOrders ADD date_key INT NULL;
UPDATE Gold.FactOrders SET date_key= CONVERT(INT, FORMAT (order_date,'yyyyMMdd'));
ALTER TABLE Gold.FactOrders ALTER COLUMN [Salesman_Id] INT NULL;
-- foreign keys

ALTER TABLE Gold.FactOrders
ADD CONSTRAINT FK_Fact_DimDate FOREIGN KEY (date_key)
REFERENCES Gold.DimDate ([datekey]);
GO
ALTER TABLE Gold.FactOrders
	ADD CONSTRAINT FK_Fact_DimCustomer FOREIGN KEY ([Customer_Id]) 
	REFERENCES Gold.DimCustomers ([Customer_Id]);
GO

ALTER TABLE Gold.FactOrders
	ADD CONSTRAINT FK_Fact_DimProducts FOREIGN KEY ([Product_Card_Id]) 
	REFERENCES Gold.DimProducts ([Product_Card_Id]);
GO

ALTER TABLE Gold.FactOrders
	ADD CONSTRAINT FK_Fact_DimSalesman FOREIGN KEY ([Salesman_Id]) 
	REFERENCES Gold.DimSalesman ([Salesman_Id]);
GO

-- Indexes
CREATE INDEX IX_Fact_DateKey    ON Gold.FactOrders (date_key);
CREATE INDEX IX_Fact_CustomerId    ON Gold.FactOrders ([Customer_id]);
CREATE INDEX IX_Fact_ProductId     ON Gold.FactOrders ([Product_Card_id]);
CREATE INDEX IX_Fact_Salesman_Id ON Gold.FactOrders   ([Salesman_id]);

