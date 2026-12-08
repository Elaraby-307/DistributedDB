-- ============================================================
-- Inventory Management System
-- Sample Seed Data
-- Total: 99 Records
-- Run schema.sql before this file.
-- ============================================================

SET XACT_ABORT ON;

BEGIN TRY
BEGIN TRANSACTION;

-- ============================================================
-- 1. Categories (9 Records)
-- ============================================================

INSERT INTO Categories (CategoryName, Description) VALUES
(N'Electronics', N'Electronic devices and accessories'),
(N'Office Supplies', N'Everyday office products'),
(N'Furniture', N'Office and home furniture'),
(N'Networking', N'Network equipment and accessories'),
(N'Storage', N'Storage devices and media'),
(N'Printers', N'Printers and printing accessories'),
(N'Stationery', N'Paper, pens and desk stationery'),
(N'Computer Accessories', N'Computer accessories'),
(N'Cleaning Supplies', N'Cleaning and maintenance products');

-- ============================================================
-- 2. Suppliers (9 Records)
-- ============================================================

INSERT INTO Suppliers
(CompanyName, ContactName, ContactTitle, Phone, Email,
 Address, City, State, PostalCode, Country)
VALUES
(N'TechSource Ltd.', N'Ahmed Hassan', N'Sales Manager', N'01010000001', N'sales@techsource.example', N'12 Industrial Zone', N'Cairo', N'Cairo', N'11511', N'Egypt'),
(N'Office World', N'Sara Ali', N'Account Manager', N'01010000002', N'contact@officeworld.example', N'25 Business Street', N'Alexandria', N'Alexandria', N'21500', N'Egypt'),
(N'Prime Furniture', N'Omar Samir', N'Supplier', N'01010000003', N'info@primefurniture.example', N'8 Factory Road', N'Giza', N'Giza', N'12511', N'Egypt'),
(N'NetPlus Trading', N'Mariam Adel', N'Sales Executive', N'01010000004', N'sales@netplus.example', N'18 Tech Park', N'Cairo', N'Cairo', N'11765', N'Egypt'),
(N'Digital House', N'Karim Nabil', N'Account Manager', N'01010000005', N'hello@digitalhouse.example', N'31 Canal Street', N'Port Said', N'Port Said', N'42511', N'Egypt'),
(N'Paper & More', N'Hana Mostafa', N'Sales Manager', N'01010000006', N'orders@paperandmore.example', N'6 Station Road', N'Tanta', N'Gharbia', N'31512', N'Egypt'),
(N'PrintPro Supplies', N'Amr Fawzy', N'Supplier', N'01010000007', N'info@printpro.example', N'44 Workshop Lane', N'Cairo', N'Cairo', N'11835', N'Egypt'),
(N'Smart Storage Co.', N'Dina Wael', N'Sales Manager', N'01010000008', N'sales@smartstorage.example', N'9 Warehouse Avenue', N'Alexandria', N'Alexandria', N'21615', N'Egypt'),
(N'CleanOffice Egypt', N'Tarek Said', N'Account Manager', N'01010000009', N'contact@cleanoffice.example', N'15 Service Road', N'Mansoura', N'Dakahlia', N'35516', N'Egypt');

-- ============================================================
-- 3. Warehouses (6 Records)
-- ============================================================

INSERT INTO Warehouses
(WarehouseName, Address, City, State, PostalCode,
 Country, Phone, ManagerName)
VALUES
(N'Main Warehouse', N'10 Warehouse Road', N'Cairo', N'Cairo', N'11511', N'Egypt', N'0220000001', N'Mahmoud Adel'),
(N'Alexandria Warehouse', N'5 Port Street', N'Alexandria', N'Alexandria', N'21500', N'Egypt', N'0320000002', N'Mona Ibrahim'),
(N'Giza Distribution Center', N'22 Pyramids Road', N'Giza', N'Giza', N'12521', N'Egypt', N'0230000003', N'Hossam Amin'),
(N'Delta Storage Hub', N'17 Industrial Street', N'Mansoura', N'Dakahlia', N'35514', N'Egypt', N'0503000004', N'Rania Fathy'),
(N'Canal Region Warehouse', N'3 Suez Road', N'Ismailia', N'Ismailia', N'41511', N'Egypt', N'0643000005', N'Mostafa Younis'),
(N'Upper Egypt Depot', N'11 Nile Street', N'Asyut', N'Asyut', N'71515', N'Egypt', N'0883000006', N'Salma Ehab');

-- ============================================================
-- 4. Customers (9 Records)
-- ============================================================

INSERT INTO Customers
(CompanyName, ContactName, ContactTitle, Phone, Email,
 Address, City, State, PostalCode, Country)
VALUES
(N'Cairo Trading', N'Mohamed Fathy', N'Purchasing Manager', N'01020000001', N'mohamed@cairotrading.example', N'20 Tahrir Street', N'Cairo', N'Cairo', N'11512', N'Egypt'),
(N'Alex Business Group', N'Nour Khaled', N'Owner', N'01020000002', N'nour@alexgroup.example', N'14 Corniche Road', N'Alexandria', N'Alexandria', N'21510', N'Egypt'),
(N'Delta Solutions', N'Youssef Mostafa', N'Operations Manager', N'01020000003', N'youssef@delta.example', N'7 El-Gomhoria Street', N'Mansoura', N'Dakahlia', N'35511', N'Egypt'),
(N'Nile Tech Services', N'Laila Samir', N'IT Manager', N'01020000004', N'laila@niletech.example', N'9 Abbas El-Akkad', N'Cairo', N'Cairo', N'11759', N'Egypt'),
(N'Bright Future School', N'Hany Mahmoud', N'Administrator', N'01020000005', N'hany@brightfuture.example', N'16 School Road', N'Tanta', N'Gharbia', N'31527', N'Egypt'),
(N'Coastal Medical Center', N'Reem Ashraf', N'Procurement Officer', N'01020000006', N'reem@coastalmed.example', N'2 Sea View Street', N'Alexandria', N'Alexandria', N'21618', N'Egypt'),
(N'Modern Offices', N'Fady Nasser', N'General Manager', N'01020000007', N'fady@modernoffices.example', N'30 Smart Village', N'Giza', N'Giza', N'12577', N'Egypt'),
(N'Green Line Company', N'Aya Hossam', N'Purchasing Officer', N'01020000008', N'aya@greenline.example', N'5 Garden Street', N'Ismailia', N'Ismailia', N'41522', N'Egypt'),
(N'Pioneer Engineering', N'Ziad Tamer', N'Project Manager', N'01020000009', N'ziad@pioneer.example', N'19 University Street', N'Asyut', N'Asyut', N'71521', N'Egypt');

-- ============================================================
-- 5. Products (15 Records)
-- ============================================================

INSERT INTO Products
(ProductName, CategoryID, SupplierID, UnitPrice,
 UnitsInStock, UnitsOnOrder, ReorderLevel, Discontinued, Description)
VALUES
(N'Wireless Mouse', 1, 1, 350.00, 80, 10, 20, 0, N'Wireless optical mouse'),
(N'USB Keyboard', 1, 1, 500.00, 45, 5, 15, 0, N'USB keyboard'),
(N'A4 Paper Pack', 2, 2, 180.00, 120, 0, 30, 0, N'500-sheet A4 paper pack'),
(N'Office Chair', 3, 3, 2200.00, 18, 4, 10, 0, N'Ergonomic office chair'),
(N'Laptop Stand', 8, 4, 650.00, 0, 0, 10, 0, N'Adjustable laptop stand'),
(N'Wi-Fi Router', 4, 4, 1450.00, 35, 8, 10, 0, N'Dual-band wireless router'),
(N'External SSD 1TB', 5, 5, 3200.00, 22, 5, 8, 0, N'Portable solid state drive'),
(N'Laser Printer', 6, 7, 5800.00, 12, 2, 5, 0, N'Monochrome laser printer'),
(N'Ballpoint Pens Box', 7, 6, 95.00, 200, 0, 50, 0, N'Box of 50 blue pens'),
(N'USB-C Hub', 8, 1, 780.00, 40, 5, 12, 0, N'7-in-1 USB-C hub'),
(N'Network Switch 8-Port', 4, 4, 1100.00, 28, 4, 8, 0, N'Gigabit ethernet switch'),
(N'Printer Toner', 6, 7, 900.00, 60, 10, 15, 0, N'Compatible black toner cartridge'),
(N'Filing Cabinet', 3, 3, 3100.00, 9, 2, 5, 0, N'Metal four-drawer cabinet'),
(N'USB Flash Drive 64GB', 5, 5, 240.00, 100, 20, 25, 0, N'USB 3.0 flash drive'),
(N'Floor Cleaner', 9, 9, 130.00, 75, 0, 20, 0, N'Multi-purpose floor cleaner');

-- ============================================================
-- 6. Inventory (21 Records)
-- ============================================================

INSERT INTO Inventory
(ProductID, WarehouseID, Quantity, MinStock, MaxStock)
VALUES
(1, 1, 50, 10, 100),
(1, 2, 30, 10, 80),
(2, 1, 45, 15, 90),
(2, 3, 20, 10, 60),
(3, 1, 100, 30, 200),
(3, 2, 20, 10, 100),
(4, 1, 8, 10, 40),
(4, 3, 10, 5, 30),
(5, 1, 0, 5, 30),
(5, 2, 0, 5, 20),
(6, 2, 20, 5, 50),
(6, 4, 15, 5, 40),
(7, 1, 12, 5, 30),
(7, 5, 10, 5, 25),
(8, 1, 7, 2, 20),
(8, 3, 5, 2, 15),
(9, 2, 120, 30, 250),
(9, 4, 80, 20, 180),
(10, 1, 25, 8, 60),
(11, 5, 18, 5, 40),
(12, 6, 30, 10, 80);

-- ============================================================
-- 7. Orders (9 Records)
-- ============================================================

INSERT INTO Orders
(CustomerID, OrderDate, RequiredDate, ShippedDate, OrderStatus, TotalAmount)
VALUES
(1, '2026-11-20T10:00:00', '2026-11-27', '2026-11-22T14:00:00', N'Shipped', 1200.00),
(2, '2026-11-25T12:30:00', '2026-12-02', NULL, N'Processing', 2200.00),
(3, '2026-12-01T09:15:00', '2026-12-08', NULL, N'Pending', 360.00),
(4, '2026-12-02T11:00:00', '2026-12-09', NULL, N'Pending', 1450.00),
(5, '2026-12-03T13:20:00', '2026-12-10', '2026-12-05T10:00:00', N'Shipped', 950.00),
(6, '2026-12-04T08:45:00', '2026-12-11', NULL, N'Processing', 3200.00),
(7, '2026-12-05T15:10:00', '2026-12-12', NULL, N'Pending', 780.00),
(8, '2026-12-06T09:30:00', '2026-12-13', '2026-12-07T16:00:00', N'Delivered', 1100.00),
(9, '2026-12-07T14:00:00', '2026-12-14', NULL, N'Cancelled', 240.00);

-- ============================================================
-- 8. OrderDetails (12 Records)
-- ============================================================

INSERT INTO OrderDetails
(OrderID, ProductID, Quantity, UnitPrice, Discount)
VALUES
(1, 1, 2, 350.00, 0.00),
(1, 2, 1, 500.00, 0.00),
(2, 4, 1, 2200.00, 0.00),
(3, 3, 2, 180.00, 0.00),
(4, 6, 1, 1450.00, 0.00),
(5, 9, 10, 95.00, 0.00),
(6, 7, 1, 3200.00, 0.00),
(7, 10, 1, 780.00, 0.00),
(8, 11, 1, 1100.00, 0.00),
(9, 14, 1, 240.00, 0.00),
(5, 3, 2, 180.00, 0.05),
(1, 10, 1, 780.00, 0.10);

-- ============================================================
-- 9. InventoryAudit (9 Records)
-- ============================================================

INSERT INTO InventoryAudit
(ProductID, WarehouseID, OldQuantity, NewQuantity, ChangeType, Reason)
VALUES
(1, 1, 45, 50, N'Increase', N'Received new shipment'),
(4, 1, 10, 8, N'Decrease', N'Fulfilled customer order'),
(5, 1, 5, 0, N'Decrease', N'Product stock depleted'),
(6, 2, 12, 20, N'Increase', N'Restocked router inventory'),
(7, 1, 15, 12, N'Decrease', N'Sales order fulfilled'),
(8, 3, 3, 5, N'Increase', N'Transferred units from main warehouse'),
(9, 2, 100, 120, N'Increase', N'New stationery shipment'),
(10, 1, 30, 25, N'Decrease', N'Customer order fulfilled'),
(14, 5, 25, 18, N'Decrease', N'Inventory correction');

COMMIT TRANSACTION;

END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW;
END CATCH;

-- ============================================================
-- DATA VERIFICATION
-- ============================================================

SELECT 'Categories' AS TableName, COUNT(*) AS TotalRecords FROM Categories
UNION ALL
SELECT 'Suppliers', COUNT(*) FROM Suppliers
UNION ALL
SELECT 'Warehouses', COUNT(*) FROM Warehouses
UNION ALL
SELECT 'Customers', COUNT(*) FROM Customers
UNION ALL
SELECT 'Products', COUNT(*) FROM Products
UNION ALL
SELECT 'Inventory', COUNT(*) FROM Inventory
UNION ALL
SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL
SELECT 'OrderDetails', COUNT(*) FROM OrderDetails
UNION ALL
SELECT 'InventoryAudit', COUNT(*) FROM InventoryAudit;

-- ============================================================
-- END OF SEED DATA
-- ============================================================