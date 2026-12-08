-- ============================================================
-- Inventory Management System
-- Database Schema
-- SQL Server
-- ============================================================

-- 1. Categories
CREATE TABLE Categories (
    CategoryID INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName NVARCHAR(50) NOT NULL UNIQUE,
    Description NVARCHAR(255),
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    ModifiedDate DATETIME2 DEFAULT GETDATE()
);

CREATE NONCLUSTERED INDEX IX_Categories_CategoryName
ON Categories(CategoryName);
GO

-- 2. Suppliers
CREATE TABLE Suppliers (
    SupplierID INT IDENTITY(1,1) PRIMARY KEY,
    CompanyName NVARCHAR(100) NOT NULL,
    ContactName NVARCHAR(50),
    ContactTitle NVARCHAR(50),
    Phone NVARCHAR(20),
    Email NVARCHAR(100),
    Address NVARCHAR(100),
    City NVARCHAR(50),
    State NVARCHAR(20),
    PostalCode NVARCHAR(20),
    Country NVARCHAR(50) DEFAULT 'USA',
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    ModifiedDate DATETIME2 DEFAULT GETDATE()
);

CREATE NONCLUSTERED INDEX IX_Suppliers_CompanyName
ON Suppliers(CompanyName);

CREATE NONCLUSTERED INDEX IX_Suppliers_Email
ON Suppliers(Email);
GO

-- 3. Warehouses
CREATE TABLE Warehouses (
    WarehouseID INT IDENTITY(1,1) PRIMARY KEY,
    WarehouseName NVARCHAR(100) NOT NULL,
    Address NVARCHAR(100),
    City NVARCHAR(50),
    State NVARCHAR(20),
    PostalCode NVARCHAR(20),
    Country NVARCHAR(50) DEFAULT 'USA',
    Phone NVARCHAR(20),
    ManagerName NVARCHAR(50),
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    ModifiedDate DATETIME2 DEFAULT GETDATE()
);

CREATE NONCLUSTERED INDEX IX_Warehouses_WarehouseName
ON Warehouses(WarehouseName);
GO

-- 4. Products
CREATE TABLE Products (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName NVARCHAR(100) NOT NULL,
    CategoryID INT NOT NULL,
    SupplierID INT NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL CHECK (UnitPrice >= 0),
    UnitsInStock INT NOT NULL DEFAULT 0 CHECK (UnitsInStock >= 0),
    UnitsOnOrder INT NOT NULL DEFAULT 0 CHECK (UnitsOnOrder >= 0),
    ReorderLevel INT NOT NULL DEFAULT 0 CHECK (ReorderLevel >= 0),
    Discontinued BIT NOT NULL DEFAULT 0,
    Description NVARCHAR(500),
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    ModifiedDate DATETIME2 DEFAULT GETDATE(),

    CONSTRAINT FK_Products_Categories
        FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID),

    CONSTRAINT FK_Products_Suppliers
        FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID)
);

CREATE NONCLUSTERED INDEX IX_Products_ProductName ON Products(ProductName);
CREATE NONCLUSTERED INDEX IX_Products_CategoryID ON Products(CategoryID);
CREATE NONCLUSTERED INDEX IX_Products_SupplierID ON Products(SupplierID);
CREATE NONCLUSTERED INDEX IX_Products_UnitPrice ON Products(UnitPrice);
GO

-- 5. Inventory
CREATE TABLE Inventory (
    InventoryID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT NOT NULL,
    WarehouseID INT NOT NULL,
    Quantity INT NOT NULL DEFAULT 0 CHECK (Quantity >= 0),
    MinStock INT NOT NULL DEFAULT 0 CHECK (MinStock >= 0),
    MaxStock INT NOT NULL,
    LastUpdated DATETIME2 DEFAULT GETDATE(),

    CONSTRAINT FK_Inventory_Products
        FOREIGN KEY (ProductID) REFERENCES Products(ProductID),

    CONSTRAINT FK_Inventory_Warehouses
        FOREIGN KEY (WarehouseID) REFERENCES Warehouses(WarehouseID),

    CONSTRAINT UK_Inventory_Product_Warehouse
        UNIQUE (ProductID, WarehouseID),

    CONSTRAINT CK_Inventory_MaxStock
        CHECK (MaxStock >= MinStock),

    CONSTRAINT CK_Inventory_StockLevels
        CHECK (MaxStock >= MinStock AND Quantity >= 0)
);

CREATE NONCLUSTERED INDEX IX_Inventory_ProductID ON Inventory(ProductID);
CREATE NONCLUSTERED INDEX IX_Inventory_WarehouseID ON Inventory(WarehouseID);
CREATE NONCLUSTERED INDEX IX_Inventory_Quantity ON Inventory(Quantity);
GO

-- 6. Customers
CREATE TABLE Customers (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    CompanyName NVARCHAR(100) NOT NULL,
    ContactName NVARCHAR(50),
    ContactTitle NVARCHAR(50),
    Phone NVARCHAR(20),
    Email NVARCHAR(100),
    Address NVARCHAR(100),
    City NVARCHAR(50),
    State NVARCHAR(20),
    PostalCode NVARCHAR(20),
    Country NVARCHAR(50) DEFAULT 'USA',
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    ModifiedDate DATETIME2 DEFAULT GETDATE()
);

CREATE NONCLUSTERED INDEX IX_Customers_CompanyName ON Customers(CompanyName);
CREATE NONCLUSTERED INDEX IX_Customers_Email ON Customers(Email);
GO

-- 7. Orders
CREATE TABLE Orders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATETIME2 NOT NULL DEFAULT GETDATE(),
    RequiredDate DATETIME2,
    ShippedDate DATETIME2,
    OrderStatus NVARCHAR(20) NOT NULL DEFAULT 'Pending'
        CHECK (OrderStatus IN
        ('Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled')),
    TotalAmount DECIMAL(12,2) NOT NULL DEFAULT 0 CHECK (TotalAmount >= 0),
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    ModifiedDate DATETIME2 DEFAULT GETDATE(),

    CONSTRAINT FK_Orders_Customers
        FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE NONCLUSTERED INDEX IX_Orders_CustomerID ON Orders(CustomerID);
CREATE NONCLUSTERED INDEX IX_Orders_OrderDate ON Orders(OrderDate);
CREATE NONCLUSTERED INDEX IX_Orders_OrderStatus ON Orders(OrderStatus);
GO

-- 8. OrderDetails
CREATE TABLE OrderDetails (
    OrderDetailID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL CHECK (Quantity > 0),
    UnitPrice DECIMAL(10,2) NOT NULL CHECK (UnitPrice >= 0),
    Discount DECIMAL(4,2) NOT NULL DEFAULT 0
        CHECK (Discount >= 0 AND Discount <= 1),

    LineTotal AS
        (Quantity * UnitPrice * (1 - Discount)) PERSISTED,

    CONSTRAINT FK_OrderDetails_Orders
        FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
        ON DELETE CASCADE,

    CONSTRAINT FK_OrderDetails_Products
        FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

CREATE NONCLUSTERED INDEX IX_OrderDetails_OrderID ON OrderDetails(OrderID);
CREATE NONCLUSTERED INDEX IX_OrderDetails_ProductID ON OrderDetails(ProductID);
GO

-- 9. InventoryAudit
CREATE TABLE InventoryAudit (
    AuditID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT NOT NULL,
    WarehouseID INT NOT NULL,
    OldQuantity INT,
    NewQuantity INT,
    ChangeType NVARCHAR(20) NOT NULL,
    ChangeDate DATETIME2 DEFAULT GETDATE(),
    UserName NVARCHAR(50) DEFAULT SYSTEM_USER,
    Reason NVARCHAR(255)
);

CREATE NONCLUSTERED INDEX IX_InventoryAudit_ProductID
ON InventoryAudit(ProductID);

CREATE NONCLUSTERED INDEX IX_InventoryAudit_ChangeDate
ON InventoryAudit(ChangeDate);
GO

-- ============================================================
-- VIEWS
-- ============================================================

-- Product Inventory Summary
CREATE VIEW vw_ProductInventorySummary AS
SELECT
    p.ProductID,
    p.ProductName,
    c.CategoryName,
    s.CompanyName AS SupplierName,
    p.UnitPrice,
    SUM(i.Quantity) AS TotalStock,
    p.ReorderLevel,
    CASE
        WHEN SUM(i.Quantity) IS NULL OR SUM(i.Quantity) = 0
            THEN 'Out of Stock'
        WHEN SUM(i.Quantity) <= p.ReorderLevel
            THEN 'Low Stock'
        ELSE 'In Stock'
    END AS StockStatus
FROM Products p
LEFT JOIN Categories c ON p.CategoryID = c.CategoryID
LEFT JOIN Suppliers s ON p.SupplierID = s.SupplierID
LEFT JOIN Inventory i ON p.ProductID = i.ProductID
WHERE p.Discontinued = 0
GROUP BY
    p.ProductID,
    p.ProductName,
    c.CategoryName,
    s.CompanyName,
    p.UnitPrice,
    p.ReorderLevel;
GO

-- Order Summary
CREATE VIEW vw_OrderSummary AS
SELECT
    o.OrderID,
    c.CompanyName AS CustomerName,
    o.OrderDate,
    o.OrderStatus,
    COUNT(od.OrderDetailID) AS ItemCount,
    SUM(od.LineTotal) AS OrderTotal
FROM Orders o
INNER JOIN Customers c ON o.CustomerID = c.CustomerID
LEFT JOIN OrderDetails od ON o.OrderID = od.OrderID
GROUP BY
    o.OrderID,
    c.CompanyName,
    o.OrderDate,
    o.OrderStatus;
GO
