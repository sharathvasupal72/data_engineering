-- =============================================
-- Create Schema
-- =============================================
IF NOT EXISTS (SELECT * FROM sys.schemas WHERE name = 'sales')
BEGIN
    EXEC('CREATE SCHEMA sales');
END;
GO

-- =============================================
-- Create Customers Table
-- =============================================
CREATE TABLE sales.Customers
(
    CustomerID     INT PRIMARY KEY,
    CustomerName   VARCHAR(100),
    City           VARCHAR(50),
    ModifiedDate   DATETIME
);

-- =============================================
-- Insert Data into Customers
-- =============================================
INSERT INTO sales.Customers
VALUES
    (101, 'John',  'New York', '2026-05-01 10:00:00'),
    (102, 'Mary',  'Dallas',   '2026-05-02 09:30:00'),
    (103, 'David', 'Seattle',  '2026-05-03 15:45:00');

-- For Testing 
INSERT INTO sales.Customers VALUES     (104, 'Raja', 'USA', GETDATE());

SELECT * FROM sales.Customers;

-- =============================================
-- Create Orders Table
-- =============================================
CREATE TABLE sales.Orders
(
    OrderID       INT PRIMARY KEY,
    CustomerID    INT,
    OrderAmount   DECIMAL(10,2),
    UpdatedDate   DATETIME
);

-- =============================================
-- Insert Data into Orders
-- =============================================
INSERT INTO sales.Orders
VALUES
    (1001, 101, 250.00, '2026-05-01 12:00:00'),
    (1002, 102, 475.50, '2026-05-02 14:00:00'),
    (1003, 103, 620.75, '2026-05-04 18:00:00');

--Testing
INSERT INTO sales.Orders VALUES (1004, 104, 850.65, GETDATE());

SELECT * FROM sales.Orders


-- =============================================
-- Create Products Table
-- =============================================
CREATE TABLE sales.Products
(
    ProductID      INT PRIMARY KEY,
    ProductName    VARCHAR(100),
    Category       VARCHAR(50)
);

-- =============================================
-- Insert Data into Products
-- =============================================
INSERT INTO sales.Products
VALUES
    (1, 'Laptop',   'Electronics'),
    (2, 'Mouse',    'Accessories'),
    (3, 'Desk',     'Furniture');

--Testing
INSERT INTO sales.Products VALUES  (4, 'Dashboard', 'Report');

SELECT * FROM sales.Products;

-- =============================================
-- Create ETL Metadata Table
-- =============================================
DROP TABLE IF EXISTS sales.etl_metadata;
CREATE TABLE sales.etl_metadata
(
    MetadataID        INT IDENTITY(1,1) PRIMARY KEY,
    PipelineName      VARCHAR(100),
    SourceSchema      VARCHAR(50),
    SourceTable       VARCHAR(100),
    WatermarkColumn   VARCHAR(100),
    LastWatermark     DATETIME,
    LoadType          VARCHAR(20),
    TargetPath        VARCHAR(200),
    IsActive          BIT
);

-- =============================================
-- Insert Data into ETL Metadata
-- ============================================= 
INSERT INTO sales.etl_metadata
(
    PipelineName,
    SourceSchema,
    SourceTable,
    WatermarkColumn,
    LastWatermark,
    LoadType,
    TargetPath,
    IsActive
)
VALUES
(
    'pl_data_ingestion',
    'sales',
    'Customers',
    'ModifiedDate',
    '2026-01-01 00:00:00',
    'Incremental',
    'bronze/customers/',
    1
),
(
    'pl_data_ingestion',
    'sales',
    'Orders',
    'UpdatedDate',
    '2026-01-01 00:00:00',
    'Incremental',
    'bronze/orders/',
    1
),
(
    'pl_data_ingestion',
    'sales',
    'Products',
    NULL,
    '1900-01-01 00:00:00',
    'Full',
    'bronze/products/',
    1
);



SELECT * FROM sales.etl_metadata;

-- =============================================
-- Create ETL Audit Table
-- =============================================
CREATE TABLE sales.etl_audit
(
    AuditID        INT IDENTITY(1,1) PRIMARY KEY,
    RunID          VARCHAR(100),
    SourceTable    VARCHAR(100),
    RowsCopied     INT,
    Status         VARCHAR(20),
    StartTime      DATETIME,
    EndTime        DATETIME,
    ErrorMessage   VARCHAR(MAX)
);

SELECT * FROM sales.etl_audit;

-- =============================================
-- Create Stored Procedure: usp_UpdateWatermark
-- =============================================
GO

CREATE PROCEDURE dbo.usp_UpdateWatermark
    @SourceTable    VARCHAR(100),
    @NewWatermark   DATETIME
AS
BEGIN

    UPDATE sales.etl_metadata
    SET LastWatermark = @NewWatermark
    WHERE SourceTable = @SourceTable;

END;

-- =============================================
-- Create Stored Procedure: usp_InsertAudit
-- =============================================
GO

CREATE PROCEDURE dbo.usp_InsertAudit
    @RunID          VARCHAR(100),
    @SourceTable    VARCHAR(100),
    @RowsCopied     INT,
    @Status         VARCHAR(20),
    @StartTime      DATETIME,
    @EndTime        DATETIME,
    @ErrorMessage   VARCHAR(MAX) = NULL
AS
BEGIN

    INSERT INTO sales.etl_audit
    (
        RunID,
        SourceTable,
        RowsCopied,
        Status,
        StartTime,
        EndTime,
        ErrorMessage
    )
    VALUES
    (
        @RunID,
        @SourceTable,
        @RowsCopied,
        @Status,
        @StartTime,
        @EndTime,
        @ErrorMessage
    );

END;

-- =============================================
-- Incremental Load Query
-- =============================================
SELECT *
FROM sales.Customers
WHERE ModifiedDate > '2026-01-01 00:00:00.000'
  AND ModifiedDate <= '2026-05-21T10:21:47.5073284Z';



-- =============================================
-- Read Metadata with Current Watermark
-- =============================================
SELECT
    *,
    GETDATE() AS CurrentWaterMark
FROM sales.etl_metadata
WHERE IsActive=1

SELECT * FROM sales.etl_audit;
SELECT GETDATE()

SELECT * FROM sales.etl_metadata;

SELECT * FROM sales.Customers
WHERE ModifiedDate>'2026-01-01 00:00:00.000' AND 
	  ModifiedDate<='2026-06-13 03:55:30.590'



@pipeline().parameters.pWatermarkColumn

PipelineName,
SourceSchema,
SourceTable,
WatermarkColumn,
LastWatermark,
LoadType,
TargetPath,
IsActive,
CurrentWaterMark

Failure happened on 'Source' side. 'Type=Microsoft.Data.SqlClient.SqlException,Message=Incorrect syntax near '*'.,Source=Framework Microsoft SqlClient Data Provider,'