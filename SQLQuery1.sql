-- Create Staging area 

CREATE DATABASE EcommerceStaging;
GO

USE EcommerceStaging;
GO

Select  *,
        CAST(NULL AS DATETIME2(0)) AS LoadDateTime,
        CAST(NULL AS NVARCHAR(50)) AS SourceSystem,
        CAST(NULL AS BIGINT) AS BatchID
into dbo.Countries
From EcommerceOLTP.dbo.Countries 
Where 1 = 2

Select  *,
        CAST(NULL AS DATETIME2(0)) AS LoadDateTime,
        CAST(NULL AS NVARCHAR(50)) AS SourceSystem,
        CAST(NULL AS BIGINT) AS BatchID
into dbo.Cities
From EcommerceOLTP.dbo.Cities 
Where 1 = 2

Select  *,   
        CAST(NULL AS DATETIME2(0)) AS LoadDateTime,
        CAST(NULL AS NVARCHAR(50)) AS SourceSystem,
        CAST(NULL AS BIGINT) AS BatchID
into dbo.Categories
From EcommerceOLTP.dbo.Categories
Where 1 = 2

Select  *,
        CAST(NULL AS DATETIME2(0)) AS LoadDateTime,
        CAST(NULL AS NVARCHAR(50)) AS SourceSystem,
        CAST(NULL AS BIGINT) AS BatchID
into dbo.Customers
From EcommerceOLTP.dbo.Customers
Where 1 = 2

Select  *,
        CAST(NULL AS DATETIME2(0)) AS LoadDateTime,
        CAST(NULL AS NVARCHAR(50)) AS SourceSystem,
        CAST(NULL AS BIGINT) AS BatchID
into dbo.Products
From EcommerceOLTP.dbo.Products
Where 1 = 2

Select  *,
        CAST(NULL AS DATETIME2(0)) AS LoadDateTime,
        CAST(NULL AS NVARCHAR(50)) AS SourceSystem,
        CAST(NULL AS BIGINT) AS BatchID
into dbo.PaymentMethods
From EcommerceOLTP.dbo.PaymentMethods
Where 1 = 2

Select  *,
        CAST(NULL AS DATETIME2(0)) AS LoadDateTime,
        CAST(NULL AS NVARCHAR(50)) AS SourceSystem,
        CAST(NULL AS BIGINT) AS BatchID
into dbo.OrderStatuses
From EcommerceOLTP.dbo.OrderStatuses
Where 1 = 2

Select  *,
        CAST(NULL AS DATETIME2(0)) AS LoadDateTime,
        CAST(NULL AS NVARCHAR(50)) AS SourceSystem,
        CAST(NULL AS BIGINT) AS BatchID
into dbo.Orders
From EcommerceOLTP.dbo.Orders
Where 1 = 2

Select  *,
        CAST(NULL AS DATETIME2(0)) AS LoadDateTime,
        CAST(NULL AS NVARCHAR(50)) AS SourceSystem,
        CAST(NULL AS BIGINT) AS BatchID
into dbo.OrderItems
From EcommerceOLTP.dbo.OrderItems
Where 1 = 2

/* ========================================================================================================= */
-- Load to Staging area 

Declare @BatchID int = 1;

Insert into dbo.Countries
Select *,
    GETDATE(),
    N'EcommerceOLTP',
    @BatchID
From EcommerceOLTP.dbo.Countries
 
Insert into dbo.Cities
Select *,
    GETDATE(),
    N'EcommerceOLTP',
    @BatchID
From EcommerceOLTP.dbo.Cities
 
Insert into dbo.Categories
Select *,
    GETDATE(),
    N'EcommerceOLTP',
    @BatchID
From EcommerceOLTP.dbo.Categories
 
Insert into dbo.Customers
Select *,
    GETDATE(),
    N'EcommerceOLTP',
    @BatchID
From EcommerceOLTP.dbo.Customers
 
Insert into dbo.Products
Select *,
    GETDATE(),
    N'EcommerceOLTP',
    @BatchID
From EcommerceOLTP.dbo.Products
 
Insert into dbo.PaymentMethods
Select *,
    GETDATE(),
    N'EcommerceOLTP',
    @BatchID
From EcommerceOLTP.dbo.PaymentMethods
 
Insert into dbo.OrderStatuses
Select *,
    GETDATE(),
    N'EcommerceOLTP',
    @BatchID
From EcommerceOLTP.dbo.OrderStatuses
 
Insert into dbo.Orders
Select *,
    GETDATE(),
    N'EcommerceOLTP',
    @BatchID
From EcommerceOLTP.dbo.Orders
 
Insert into dbo.OrderItems
Select *,
    GETDATE(),
    N'EcommerceOLTP',
    @BatchID
From EcommerceOLTP.dbo.OrderItems

--Ensure that the data has been fully transferred
 Select 'Countries' AS TableName,
       (Select COUNT(*) From EcommerceOLTP.dbo.Countries) AS SourceRows,
       (Select COUNT(*) From EcommerceStaging.dbo.Countries) AS StagingRows
UNION ALL
Select 'Cities',
       (Select COUNT(*) From EcommerceOLTP.dbo.Cities),
       (Select COUNT(*) From EcommerceStaging.dbo.Cities)
UNION ALL
Select 'Customers',
       (Select COUNT(*) From EcommerceOLTP.dbo.Customers),
       (Select COUNT(*) From EcommerceStaging.dbo.Customers)
UNION ALL
Select 'Categories',
       (Select COUNT(*) From EcommerceOLTP.dbo.Categories),
       (Select COUNT(*) From EcommerceStaging.dbo.Categories)
UNION ALL
Select 'Products',
       (Select COUNT(*) From EcommerceOLTP.dbo.Products),
       (Select COUNT(*) From EcommerceStaging.dbo.Products)
UNION ALL
Select 'OrderStatuses',
       (Select COUNT(*) From EcommerceOLTP.dbo.OrderStatuses),
       (Select COUNT(*) From EcommerceStaging.dbo.OrderStatuses)
UNION ALL
Select 'PaymentMethods',
       (Select COUNT(*) From EcommerceOLTP.dbo.PaymentMethods),
       (Select COUNT(*) From EcommerceStaging.dbo.PaymentMethods)
UNION ALL
Select 'Orders',
       (Select COUNT(*) From EcommerceOLTP.dbo.Orders),
       (Select COUNT(*) From EcommerceStaging.dbo.Orders)
UNION ALL
Select 'OrderItems',
       (Select COUNT(*) From EcommerceOLTP.dbo.OrderItems),
       (Select COUNT(*) From EcommerceStaging.dbo.OrderItems)
ORDER BY TableName;
     

/* ========================================================================================================= */
--Data Profilling

--Checking for null values
SELECT
    SUM(CASE WHEN CustomerID IS NULL THEN 1 ELSE 0 END) AS NullCustomerID,
    SUM(CASE WHEN CustomerName IS NULL OR LTRIM(RTRIM(CustomerName)) = '' THEN 1 ELSE 0 END) AS MissingCustomerName,
    SUM(CASE WHEN Phone IS NULL THEN 1 ELSE 0 END) AS NullPhone,
    SUM(CASE WHEN RegistrationDate IS NULL THEN 1 ELSE 0 END) AS NullRegistrationDate,
    SUM(CASE WHEN CityID IS NULL THEN 1 ELSE 0 END) AS NullCityID
FROM dbo.Customers;

SELECT
    SUM(CASE WHEN ProductID IS NULL THEN 1 ELSE 0 END) AS NullProductID,
    SUM(CASE WHEN ProductName IS NULL OR LTRIM(RTRIM(ProductName)) = ''
             THEN 1 ELSE 0 END) AS MissingProductName,
    SUM(CASE WHEN CategoryID IS NULL THEN 1 ELSE 0 END) AS NullCategoryID,
        SUM(CASE WHEN CurrentUnitPrice IS NULL THEN 1 ELSE 0 END) AS NullCurrentUnitPrice
FROM dbo.Products;

SELECT
    SUM(CASE WHEN CountryID IS NULL THEN 1 ELSE 0 END) AS NullCountryID,
    SUM(CASE WHEN CountryName IS NULL OR LTRIM(RTRIM(CountryName)) = ''
             THEN 1 ELSE 0 END) AS MissingCountryName
    FROM dbo.Countries;

SELECT
SUM(CASE WHEN CityID IS NULL THEN 1 ELSE 0 END) AS NullCityID,
SUM(CASE WHEN CityName IS NULL OR LTRIM(RTRIM(CityName)) = ''
        THEN 1 ELSE 0 END) AS MissingCityName
FROM dbo.Cities;

SELECT
SUM(CASE WHEN PaymentMethodID IS NULL THEN 1 ELSE 0 END) AS NullPaymentMethodID,
SUM(CASE WHEN MethodName IS NULL OR LTRIM(RTRIM(MethodName)) = ''
            THEN 1 ELSE 0 END) AS MissingMethodName
FROM dbo.PaymentMethods;

    SELECT
SUM(CASE WHEN StatusID IS NULL THEN 1 ELSE 0 END) AS NullStatusID,
SUM(CASE WHEN StatusName IS NULL OR LTRIM(RTRIM(StatusName)) = ''
            THEN 1 ELSE 0 END) AS MissingStatusName
FROM dbo.OrderStatuses;

SELECT
SUM(CASE WHEN OrderID IS NULL THEN 1 ELSE 0 END) AS NullOrderID,
SUM(CASE WHEN CustomerID IS NULL THEN 1 ELSE 0 END) AS NullCustomerID,
SUM(CASE WHEN OrderDate IS NULL THEN 1 ELSE 0 END) AS NullOrderDate,
SUM(CASE WHEN StatusID IS NULL THEN 1 ELSE 0 END) AS NullStatusID,
SUM(CASE WHEN PaymentMethodID IS NULL THEN 1 ELSE 0 END) AS NullPaymentMethodID,
SUM(CASE WHEN ShippingCityID IS NULL THEN 1 ELSE 0 END) AS NullShippingCityID
FROM dbo.Orders;

--Duplicate business keys
SELECT CustomerID, COUNT(*) AS DuplicateCount
FROM dbo.Customers GROUP BY CustomerID HAVING COUNT(*) > 1;

SELECT ProductID, COUNT(*) AS DuplicateCount
FROM dbo.Products GROUP BY ProductID HAVING COUNT(*) > 1;

SELECT OrderID, COUNT(*) AS DuplicateCount
FROM dbo.Orders GROUP BY OrderID HAVING COUNT(*) > 1;

SELECT OrderItemID, COUNT(*) AS DuplicateCount
FROM dbo.OrderItems GROUP BY OrderItemID HAVING COUNT(*) > 1;

SELECT CountryID, COUNT(*) AS DuplicateCount
FROM dbo.Countries
GROUP BY CountryID
HAVING COUNT(*) > 1;

SELECT CityID, COUNT(*) AS DuplicateCount
FROM dbo.Cities
GROUP BY CityID
HAVING COUNT(*) > 1;

SELECT CategoryID, COUNT(*) AS DuplicateCount
FROM dbo.Categories
GROUP BY CategoryID
HAVING COUNT(*) > 1;

SELECT PaymentMethodID, COUNT(*) AS DuplicateCount
FROM dbo.PaymentMethods
GROUP BY PaymentMethodID
HAVING COUNT(*) > 1;

SELECT StatusID, COUNT(*) AS DuplicateCount
FROM dbo.OrderStatuses
GROUP BY StatusID
HAVING COUNT(*) > 1;

--Checking the relationships between the keys
SELECT c.CustomerID, c.CityID
FROM dbo.Customers c
LEFT JOIN dbo.Cities ci ON ci.CityID = c.CityID
WHERE ci.CityID IS NULL;

SELECT ci.CityID, ci.CountryID
FROM dbo.Cities ci
LEFT JOIN dbo.Countries co ON co.CountryID = ci.CountryID
WHERE co.CountryID IS NULL;

SELECT p.ProductID, p.CategoryID
FROM dbo.Products p
LEFT JOIN dbo.Categories c ON c.CategoryID = p.CategoryID
WHERE c.CategoryID IS NULL;

SELECT o.OrderID, o.CustomerID
FROM dbo.Orders o
LEFT JOIN dbo.Customers c ON c.CustomerID = o.CustomerID
WHERE c.CustomerID IS NULL;

SELECT o.OrderID, o.StatusID
FROM dbo.Orders o
LEFT JOIN dbo.OrderStatuses s ON s.StatusID = o.StatusID
WHERE s.StatusID IS NULL;

SELECT o.OrderID, o.PaymentMethodID
FROM dbo.Orders o
LEFT JOIN dbo.PaymentMethods p ON p.PaymentMethodID = o.PaymentMethodID
WHERE p.PaymentMethodID IS NULL;

SELECT o.OrderID, o.ShippingCityID
FROM dbo.Orders o
LEFT JOIN dbo.Cities c ON c.CityID = o.ShippingCityID
WHERE c.CityID IS NULL;

SELECT oi.OrderItemID, oi.OrderID
FROM dbo.OrderItems oi
LEFT JOIN dbo.Orders o ON o.OrderID = oi.OrderID
WHERE o.OrderID IS NULL;

SELECT oi.OrderItemID, oi.ProductID
FROM dbo.OrderItems oi
LEFT JOIN dbo.Products p ON p.ProductID = oi.ProductID
WHERE p.ProductID IS NULL;

-- Check that all tables have been assigned a metadata value
SELECT 'Countries' AS TableName, COUNT(*) AS MissingMetadataRows
FROM dbo.Countries
WHERE LoadDateTime IS NULL OR SourceSystem IS NULL OR BatchID IS NULL

UNION ALL
SELECT 'Cities', COUNT(*)
FROM dbo.Cities
WHERE LoadDateTime IS NULL OR SourceSystem IS NULL OR BatchID IS NULL

UNION ALL
SELECT 'Customers', COUNT(*)
FROM dbo.Customers
WHERE LoadDateTime IS NULL OR SourceSystem IS NULL OR BatchID IS NULL

UNION ALL
SELECT 'Categories', COUNT(*)
FROM dbo.Categories
WHERE LoadDateTime IS NULL OR SourceSystem IS NULL OR BatchID IS NULL

UNION ALL
SELECT 'Products', COUNT(*)
FROM dbo.Products
WHERE LoadDateTime IS NULL OR SourceSystem IS NULL OR BatchID IS NULL

UNION ALL
SELECT 'PaymentMethods', COUNT(*)
FROM dbo.PaymentMethods
WHERE LoadDateTime IS NULL OR SourceSystem IS NULL OR BatchID IS NULL

UNION ALL
SELECT 'OrderStatuses', COUNT(*)
FROM dbo.OrderStatuses
WHERE LoadDateTime IS NULL OR SourceSystem IS NULL OR BatchID IS NULL

UNION ALL
SELECT 'Orders', COUNT(*)
FROM dbo.Orders
WHERE LoadDateTime IS NULL OR SourceSystem IS NULL OR BatchID IS NULL

UNION ALL
SELECT 'OrderItems', COUNT(*)
FROM dbo.OrderItems
WHERE LoadDateTime IS NULL OR SourceSystem IS NULL OR BatchID IS NULL;

--Check the range of order dates and the accuracy of sales metrics.
SELECT
    MIN(OrderDate) AS FirstOrderDate,
    MAX(OrderDate) AS LastOrderDate,
    COUNT(*) AS TotalOrders
FROM dbo.Orders;

SELECT
    MIN(Quantity) AS MinQuantity,
    MAX(Quantity) AS MaxQuantity,
    AVG(CAST(Quantity AS DECIMAL(10,2))) AS AvgQuantity,
    SUM(CASE WHEN Quantity <= 0 THEN 1 ELSE 0 END) AS InvalidQuantityRows
FROM dbo.OrderItems;

SELECT
        SUM(CASE WHEN UnitPriceAtSale < 0 THEN 1 ELSE 0 END) AS NegativePriceRows,
        SUM(CASE WHEN LineTotal < 0 THEN 1 ELSE 0 END) AS NegativeLineTotalRows,
        SUM(CASE WHEN ABS(LineTotal - (Quantity * UnitPriceAtSale)) > 0 THEN 1 ELSE 0 END) AS LineTotalMismatchRows
FROM dbo.OrderItems;



/* ========================================================================================================= */
--Create Fact and Dimenssions 

Create DATABASE EcommerceDWH;
GO
USE EcommerceDWH;
GO
CREATE SCHEMA DWH;
GO

CREATE TABLE DWH.Dim_Date
    (
        DateKey INT NOT NULL PRIMARY KEY, 
        FullDate DATE NOT NULL UNIQUE,
        DayNumber TINYINT NOT NULL,
        MonthNumber TINYINT NOT NULL,
        MonthName NVARCHAR(20) NOT NULL,
        QuarterNumber TINYINT NOT NULL,
        YearNumber SMALLINT NOT NULL,
        IsWeekend BIT NOT NULL
    );


CREATE TABLE DWH.Dim_Customer
    (
        CustomerKey BIGINT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        CustomerID INT NOT NULL UNIQUE,
        CustomerName NVARCHAR(150) NULL,
        Email NVARCHAR(254) NULL,
        Phone NVARCHAR(30) NULL,
        City NVARCHAR(100) NULL,
        Country NVARCHAR(100) NULL,
        RegistrationDate DATE NULL
    );


CREATE TABLE DWH.Dim_Product
    (
        ProductKey BIGINT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        ProductID INT NOT NULL UNIQUE,
        ProductName NVARCHAR(150) NULL,
        CategoryName NVARCHAR(100) NULL,
        CurrentUnitPrice DECIMAL(12,2) NULL,
        IsActive BIT NULL
    );


CREATE TABLE DWH.Dim_PaymentMethod
    (
        PaymentMethodKey BIGINT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        PaymentMethodID INT NOT NULL UNIQUE,
        MethodName NVARCHAR(100) NULL
    );


CREATE TABLE DWH.Dim_OrderStatus
    (
        OrderStatusKey BIGINT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        StatusID INT NOT NULL UNIQUE,
        StatusName NVARCHAR(100) NULL
    );


CREATE TABLE DWH.Dim_ShippingLocation
    (
        ShippingLocationKey BIGINT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        CityID INT NOT NULL UNIQUE,
        CityName NVARCHAR(100) NULL,
        CountryName NVARCHAR(100) NULL
    );


CREATE TABLE DWH.Fact_Sales
    (
        SalesLineKey BIGINT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        DateKey INT NOT NULL,
        CustomerKey BIGINT NOT NULL,
        ProductKey BIGINT NOT NULL,
        PaymentMethodKey BIGINT NOT NULL,
        OrderStatusKey BIGINT NOT NULL,
        ShippingLocationKey BIGINT NOT NULL,
        OrderID INT NOT NULL,       -- Degenerate Dimension
        OrderItemID INT NOT NULL,   -- Degenerate Dimension / Fact grain
        Quantity INT NOT NULL,
        UnitPriceAtSale DECIMAL(12,2) NOT NULL,
        LineTotal DECIMAL(12,2) NOT NULL,
        CONSTRAINT UQ_FactSales_OrderItemID UNIQUE (OrderItemID),
        CONSTRAINT FK_FactSales_DimDate FOREIGN KEY (DateKey) REFERENCES DWH.Dim_Date(DateKey),
        CONSTRAINT FK_FactSales_DimCustomer FOREIGN KEY (CustomerKey) REFERENCES DWH.Dim_Customer(CustomerKey),
        CONSTRAINT FK_FactSales_DimProduct FOREIGN KEY (ProductKey) REFERENCES DWH.Dim_Product(ProductKey),
        CONSTRAINT FK_FactSales_DimPaymentMethod FOREIGN KEY (PaymentMethodKey) REFERENCES DWH.Dim_PaymentMethod(PaymentMethodKey),
        CONSTRAINT FK_FactSales_DimOrderStatus FOREIGN KEY (OrderStatusKey) REFERENCES DWH.Dim_OrderStatus(OrderStatusKey),
        CONSTRAINT FK_FactSales_DimShippingLocation FOREIGN KEY (ShippingLocationKey) REFERENCES DWH.Dim_ShippingLocation(ShippingLocationKey)
    );

/* ========================================================================================================= */
--Load Data to Dimensions 

--DateDim
WITH DateBounds AS
(
    SELECT
        MIN(CAST(OrderDate AS DATE)) AS MinDate,
        MAX(CAST(OrderDate AS DATE)) AS MaxDate
    FROM EcommerceStaging.dbo.Orders
),
Calendar AS
(
    SELECT MinDate AS FullDate
    FROM DateBounds
    WHERE MinDate IS NOT NULL

    UNION ALL

    SELECT DATEADD(DAY, 1, c.FullDate)
    FROM Calendar c
    CROSS JOIN DateBounds b
    WHERE c.FullDate < b.MaxDate
)


INSERT INTO DWH.Dim_Date
(
    DateKey,
    FullDate,
    DayNumber,
    MonthNumber,
    MonthName,
    QuarterNumber,
    YearNumber,
    IsWeekend
)
SELECT
    CONVERT(INT, CONVERT(CHAR(8), FullDate, 112)) AS DateKey,
    FullDate,
    DAY(FullDate) AS DayNumber,
    MONTH(FullDate) AS MonthNumber,
    DATENAME(MONTH, FullDate) AS MonthName,
    DATEPART(QUARTER, FullDate) AS QuarterNumber,
    YEAR(FullDate) AS YearNumber,
    CASE
        WHEN DATEDIFF(DAY, CONVERT(DATE, '19000101', 112), FullDate) % 7 IN (5, 6)
        THEN 1 ELSE 0
    END AS IsWeekend
FROM Calendar
OPTION (MAXRECURSION 0);

--DimCustomer: clean customer attributes and enrich with home city and country
INSERT INTO DWH.Dim_Customer
(
    CustomerID,
    CustomerName,
    Email,
    Phone,
    City,
    Country,
    RegistrationDate
)
SELECT
    c.CustomerID,
    NULLIF(LTRIM(RTRIM(c.CustomerName)), '') AS CustomerName,
    NULLIF(LOWER(LTRIM(RTRIM(c.Email))), '') AS Email,
    NULLIF(LTRIM(RTRIM(c.Phone)), '') AS Phone,
    NULLIF(LTRIM(RTRIM(ci.CityName)), '') AS HomeCity,
    NULLIF(LTRIM(RTRIM(co.CountryName)), '') AS HomeCountry,
    TRY_CONVERT(DATE, c.RegistrationDate) AS RegistrationDate
FROM EcommerceStaging.dbo.Customers c
LEFT JOIN EcommerceStaging.dbo.Cities ci
    ON ci.CityID = c.CityID
LEFT JOIN EcommerceStaging.dbo.Countries co
    ON co.CountryID = ci.CountryID;

--DimProduct: clean product name and flatten CategoryName into the product dimension. 
INSERT INTO DWH.Dim_Product
(
    ProductID,
    ProductName,
    CategoryName,
    IsActive,
    CurrentUnitPrice
)
SELECT
    p.ProductID,
    NULLIF(LTRIM(RTRIM(p.ProductName)), '') AS ProductName,
    NULLIF(LTRIM(RTRIM(c.CategoryName)), '') AS CategoryName,
    p.IsActive,
    p.CurrentUnitPrice
FROM EcommerceStaging.dbo.Products p
LEFT JOIN EcommerceStaging.dbo.Categories c
    ON c.CategoryID = p.CategoryID;

--DimPaymentMethod: standardize the method name
INSERT INTO DWH.Dim_PaymentMethod
(
    PaymentMethodID,
    MethodName
)
SELECT
    PaymentMethodID,
    NULLIF(LTRIM(RTRIM(MethodName)), '') AS MethodName
FROM EcommerceStaging.dbo.PaymentMethods;

--DimOrderStatus: standardize the status name 
INSERT INTO DWH.Dim_OrderStatus
(
    StatusID,
    StatusName
)
SELECT
    StatusID,
    NULLIF(LTRIM(RTRIM(StatusName)), '') AS StatusName
FROM EcommerceStaging.dbo.OrderStatuses;

--DimShippingLocation: include cities used as shipping destinations only
INSERT INTO DWH.Dim_ShippingLocation
(
    CityID,
    CityName,
    CountryName
)
SELECT DISTINCT
    ci.CityID,
    NULLIF(LTRIM(RTRIM(ci.CityName)), '') AS CityName,
    NULLIF(LTRIM(RTRIM(co.CountryName)), '') AS CountryName
FROM EcommerceStaging.dbo.Orders o
INNER JOIN EcommerceStaging.dbo.Cities ci
    ON ci.CityID = o.ShippingCityID
LEFT JOIN EcommerceStaging.dbo.Countries co
    ON co.CountryID = ci.CountryID
WHERE o.ShippingCityID IS NOT NULL;

/* Review dimension row counts and generated surrogate keys. */
SELECT 'DimCustomer',
       (SELECT COUNT_BIG(*) FROM DWH.Dim_Customer),
       (SELECT COUNT_BIG(*) FROM EcommerceStaging.dbo.Customers)

UNION ALL
SELECT 'DimProduct',
       (SELECT COUNT_BIG(*) FROM DWH.Dim_Product),
       (SELECT COUNT_BIG(*) FROM EcommerceStaging.dbo.Products)

UNION ALL
SELECT 'DimPaymentMethod',
       (SELECT COUNT_BIG(*) FROM DWH.Dim_PaymentMethod),
       (SELECT COUNT_BIG(*) FROM EcommerceStaging.dbo.PaymentMethods)

UNION ALL
SELECT 'DimOrderStatus',
       (SELECT COUNT_BIG(*) FROM DWH.Dim_OrderStatus),
       (SELECT COUNT_BIG(*) FROM EcommerceStaging.dbo.OrderStatuses)

UNION ALL
SELECT 'DimShippingLocation',
       (SELECT COUNT_BIG(*) FROM DWH.Dim_ShippingLocation),
       (SELECT COUNT_BIG(*) FROM EcommerceStaging.dbo.Orders);

/* ========================================================================================================= */
--Load Data to Fact 

INSERT INTO DWH.Fact_Sales
(
    DateKey,
    CustomerKey,
    ProductKey,
    PaymentMethodKey,
    OrderStatusKey,
    ShippingLocationKey,
    OrderID,
    OrderItemID,
    Quantity,
    UnitPriceAtSale,
    LineTotal
)
SELECT
    dd.DateKey,
    dc.CustomerKey,
    dp.ProductKey,
    pm.PaymentMethodKey,
    os.OrderStatusKey,
    sl.ShippingLocationKey,
    o.OrderID,
    oi.OrderItemID,
    oi.Quantity,
    CAST(oi.UnitPriceAtSale AS DECIMAL(12,2)) AS UnitPriceAtSale,
    CAST(oi.LineTotal AS DECIMAL(12,2)) AS LineTotal
FROM EcommerceStaging.dbo.OrderItems oi
INNER JOIN EcommerceStaging.dbo.Orders o
    ON o.OrderID = oi.OrderID
INNER JOIN DWH.Dim_Date dd
    ON dd.FullDate = CAST(o.OrderDate AS DATE)
INNER JOIN DWH.Dim_Customer dc
    ON dc.CustomerID = o.CustomerID
INNER JOIN DWH.Dim_Product dp
    ON dp.ProductID = oi.ProductID
INNER JOIN DWH.Dim_PaymentMethod pm
    ON pm.PaymentMethodID = o.PaymentMethodID
INNER JOIN DWH.Dim_OrderStatus os
    ON os.StatusID = o.StatusID
INNER JOIN DWH.Dim_ShippingLocation sl
    ON sl.CityID = o.ShippingCityID;


/* ========================================================================================================= */
--BUSINESS QUESTION 

--What is the monthly completed sales amount?
SELECT
    d.YearNumber,
    d.MonthNumber,
    d.MonthName,
    SUM(f.LineTotal) AS MonthlyCompletedSales
FROM DWH.Fact_Sales f
INNER JOIN DWH.Dim_Date d
    ON d.DateKey = f.DateKey
INNER JOIN DWH.Dim_OrderStatus s
    ON s.OrderStatusKey = f.OrderStatusKey
WHERE s.StatusName = 'Completed'
GROUP BY
    d.YearNumber,
    d.MonthNumber,
    d.MonthName
ORDER BY
    d.YearNumber,
    d.MonthNumber;


--Which product categories generate the highest sales?
SELECT
    p.CategoryName,
    SUM(f.LineTotal) AS CompletedSalesAmount
FROM DWH.Fact_Sales f
INNER JOIN DWH.Dim_Product p
    ON p.ProductKey = f.ProductKey
INNER JOIN DWH.Dim_OrderStatus s
    ON s.OrderStatusKey = f.OrderStatusKey
WHERE s.StatusName = 'Completed'
GROUP BY
    p.CategoryName
ORDER BY
    CompletedSalesAmount DESC;


--Who are the top customers based on sales value?
SELECT
    c.CustomerID,
    c.CustomerName,
    SUM(f.LineTotal) AS CompletedSalesAmount
FROM DWH.Fact_Sales f
INNER JOIN DWH.Dim_Customer c
    ON c.CustomerKey = f.CustomerKey
INNER JOIN DWH.Dim_OrderStatus s
    ON s.OrderStatusKey = f.OrderStatusKey
WHERE s.StatusName = 'Completed'
GROUP BY
    c.CustomerID,
    c.CustomerName
ORDER BY
    CompletedSalesAmount DESC;


--Which shipping cities generate the highest sales?
SELECT
    sl.CityName AS ShippingCity,
    sl.CountryName,
    SUM(f.LineTotal) AS CompletedSalesAmount
FROM DWH.Fact_Sales f
INNER JOIN DWH.Dim_ShippingLocation sl
    ON sl.ShippingLocationKey = f.ShippingLocationKey
INNER JOIN DWH.Dim_OrderStatus s
    ON s.OrderStatusKey = f.OrderStatusKey
WHERE s.StatusName = 'Completed'
GROUP BY
    sl.CityName,
    sl.CountryName
ORDER BY
    CompletedSalesAmount DESC;


--Which products sell the most units?
SELECT
    p.ProductID,
    p.ProductName,
    SUM(f.Quantity) AS TotalUnitsSold
FROM DWH.Fact_Sales f
INNER JOIN DWH.Dim_Product p
    ON p.ProductKey = f.ProductKey
GROUP BY
    p.ProductID,
    p.ProductName
ORDER BY
    TotalUnitsSold DESC;


--Which payment methods are used most frequently?
SELECT
    pm.MethodName AS PaymentMethod,
    COUNT(DISTINCT f.OrderID) AS NumberOfOrders,
    SUM(f.LineTotal) AS SalesAmount
FROM DWH.Fact_Sales f
INNER JOIN DWH.Dim_PaymentMethod pm
    ON pm.PaymentMethodKey = f.PaymentMethodKey
GROUP BY
    pm.MethodName
ORDER BY
    NumberOfOrders DESC;


--What is the order cancellation rate?
SELECT
    COUNT(DISTINCT
        CASE
            WHEN s.StatusName = 'Cancelled' THEN f.OrderID
        END
    ) AS CancelledOrders,

    COUNT(DISTINCT f.OrderID) AS TotalOrders,

    CAST(
        100.0 *
        COUNT(DISTINCT
            CASE
                WHEN s.StatusName = 'Cancelled' THEN f.OrderID
            END
        )
        / NULLIF(COUNT(DISTINCT f.OrderID), 0)
        AS DECIMAL(6,2)
    ) AS CancellationRatePercentage

FROM DWH.Fact_Sales f
INNER JOIN DWH.Dim_OrderStatus s
    ON s.OrderStatusKey = f.OrderStatusKey;
