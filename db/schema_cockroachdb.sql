-- ============================================================
-- Inventory Management System
-- Database Schema
-- CockroachDB v23.1
-- ============================================================

-- 1. Categories
CREATE TABLE Categories (
    CategoryID INT8 PRIMARY KEY DEFAULT unique_rowid(),
    CategoryName STRING NOT NULL UNIQUE,
    Description STRING,
    CreatedDate TIMESTAMPTZ DEFAULT now(),
    ModifiedDate TIMESTAMPTZ DEFAULT now()
);

CREATE INDEX IX_Categories_CategoryName
ON Categories(CategoryName);

-- 2. Suppliers
CREATE TABLE Suppliers (
    SupplierID INT8 PRIMARY KEY DEFAULT unique_rowid(),
    CompanyName STRING NOT NULL,
    ContactName STRING,
    ContactTitle STRING,
    Phone STRING,
    Email STRING,
    Address STRING,
    City STRING,
    State STRING,
    PostalCode STRING,
    Country STRING DEFAULT 'USA',
    CreatedDate TIMESTAMPTZ DEFAULT now(),
    ModifiedDate TIMESTAMPTZ DEFAULT now()
);

CREATE INDEX IX_Suppliers_CompanyName
ON Suppliers(CompanyName);

CREATE INDEX IX_Suppliers_Email
ON Suppliers(Email);

-- 3. Warehouses
CREATE TABLE Warehouses (
    WarehouseID INT8 PRIMARY KEY DEFAULT unique_rowid(),
    WarehouseName STRING NOT NULL,
    Address STRING,
    City STRING,
    State STRING,
    PostalCode STRING,
    Country STRING DEFAULT 'USA',
    Phone STRING,
    ManagerName STRING,
    CreatedDate TIMESTAMPTZ DEFAULT now(),
    ModifiedDate TIMESTAMPTZ DEFAULT now()
);

CREATE INDEX IX_Warehouses_WarehouseName
ON Warehouses(WarehouseName);

-- 4. Products
CREATE TABLE Products (
    ProductID INT8 PRIMARY KEY DEFAULT unique_rowid(),
    ProductName STRING NOT NULL,
    CategoryID INT NOT NULL,
    SupplierID INT NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL CHECK (UnitPrice >= 0),
    UnitsInStock INT NOT NULL DEFAULT 0 CHECK (UnitsInStock >= 0),
    UnitsOnOrder INT NOT NULL DEFAULT 0 CHECK (UnitsOnOrder >= 0),
    ReorderLevel INT NOT NULL DEFAULT 0 CHECK (ReorderLevel >= 0),
    Discontinued BOOL NOT NULL DEFAULT false,
    Description STRING,
    CreatedDate TIMESTAMPTZ DEFAULT now(),
    ModifiedDate TIMESTAMPTZ DEFAULT now(),

    CONSTRAINT FK_Products_Categories
        FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID),

    CONSTRAINT FK_Products_Suppliers
        FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID)
);

CREATE INDEX IX_Products_ProductName ON Products(ProductName);
CREATE INDEX IX_Products_CategoryID ON Products(CategoryID);
CREATE INDEX IX_Products_SupplierID ON Products(SupplierID);
CREATE INDEX IX_Products_UnitPrice ON Products(UnitPrice);

-- 5. Inventory
CREATE TABLE Inventory (
    InventoryID INT8 PRIMARY KEY DEFAULT unique_rowid(),
    ProductID INT NOT NULL,
    WarehouseID INT NOT NULL,
    Quantity INT NOT NULL DEFAULT 0 CHECK (Quantity >= 0),
    MinStock INT NOT NULL DEFAULT 0 CHECK (MinStock >= 0),
    MaxStock INT NOT NULL,
    LastUpdated TIMESTAMPTZ DEFAULT now(),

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

CREATE INDEX IX_Inventory_ProductID ON Inventory(ProductID);
CREATE INDEX IX_Inventory_WarehouseID ON Inventory(WarehouseID);
CREATE INDEX IX_Inventory_Quantity ON Inventory(Quantity);

-- 6. Customers
CREATE TABLE Customers (
    CustomerID INT8 PRIMARY KEY DEFAULT unique_rowid(),
    CompanyName STRING NOT NULL,
    ContactName STRING,
    ContactTitle STRING,
    Phone STRING,
    Email STRING,
    Address STRING,
    City STRING,
    State STRING,
    PostalCode STRING,
    Country STRING DEFAULT 'USA',
    CreatedDate TIMESTAMPTZ DEFAULT now(),
    ModifiedDate TIMESTAMPTZ DEFAULT now()
);

CREATE INDEX IX_Customers_CompanyName ON Customers(CompanyName);
CREATE INDEX IX_Customers_Email ON Customers(Email);

-- 7. Orders
CREATE TABLE Orders (
    OrderID INT8 PRIMARY KEY DEFAULT unique_rowid(),
    CustomerID INT NOT NULL,
    OrderDate TIMESTAMPTZ NOT NULL DEFAULT now(),
    RequiredDate TIMESTAMPTZ,
    ShippedDate TIMESTAMPTZ,
    OrderStatus STRING NOT NULL DEFAULT 'Pending'
        CHECK (OrderStatus IN
        ('Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled')),
    TotalAmount DECIMAL(12,2) NOT NULL DEFAULT 0 CHECK (TotalAmount >= 0),
    CreatedDate TIMESTAMPTZ DEFAULT now(),
    ModifiedDate TIMESTAMPTZ DEFAULT now(),

    CONSTRAINT FK_Orders_Customers
        FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE INDEX IX_Orders_CustomerID ON Orders(CustomerID);
CREATE INDEX IX_Orders_OrderDate ON Orders(OrderDate);
CREATE INDEX IX_Orders_OrderStatus ON Orders(OrderStatus);

-- 8. OrderDetails
CREATE TABLE OrderDetails (
    OrderDetailID INT8 PRIMARY KEY DEFAULT unique_rowid(),
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL CHECK (Quantity > 0),
    UnitPrice DECIMAL(10,2) NOT NULL CHECK (UnitPrice >= 0),
    Discount DECIMAL(4,2) NOT NULL DEFAULT 0
        CHECK (Discount >= 0 AND Discount <= 1),

    LineTotal DECIMAL(12,2) AS (Quantity * UnitPrice * (1 - Discount)) STORED,

    CONSTRAINT FK_OrderDetails_Orders
        FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
        ON DELETE CASCADE,

    CONSTRAINT FK_OrderDetails_Products
        FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

CREATE INDEX IX_OrderDetails_OrderID ON OrderDetails(OrderID);
CREATE INDEX IX_OrderDetails_ProductID ON OrderDetails(ProductID);

-- 9. InventoryAudit
CREATE TABLE InventoryAudit (
    AuditID INT8 PRIMARY KEY DEFAULT unique_rowid(),
    ProductID INT NOT NULL,
    WarehouseID INT NOT NULL,
    OldQuantity INT,
    NewQuantity INT,
    ChangeType STRING NOT NULL,
    ChangeDate TIMESTAMPTZ DEFAULT now(),
    UserName STRING DEFAULT current_user(),
    Reason STRING
);

CREATE INDEX IX_InventoryAudit_ProductID
ON InventoryAudit(ProductID);

CREATE INDEX IX_InventoryAudit_ChangeDate
ON InventoryAudit(ChangeDate);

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
WHERE p.Discontinued = false
GROUP BY
    p.ProductID,
    p.ProductName,
    c.CategoryName,
    s.CompanyName,
    p.UnitPrice,
    p.ReorderLevel;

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
