-- ============================================================
-- Inventory Management System
-- Sample Seed Data (CockroachDB Compatible - Explicit IDs)
-- Total: 99 Records
-- Run schema.sql before this file.
-- ============================================================

BEGIN;

-- ============================================================
-- 1. Categories (9 Records)
-- ============================================================

INSERT INTO Categories (CategoryID, CategoryName, Description) VALUES
(1, 'Electronics', 'Electronic devices and accessories'),
(2, 'Office Supplies', 'Everyday office products'),
(3, 'Furniture', 'Office and home furniture'),
(4, 'Networking', 'Network equipment and accessories'),
(5, 'Storage', 'Storage devices and media'),
(6, 'Printers', 'Printers and printing accessories'),
(7, 'Stationery', 'Paper, pens and desk stationery'),
(8, 'Computer Accessories', 'Computer accessories'),
(9, 'Cleaning Supplies', 'Cleaning and maintenance products');

-- ============================================================
-- 2. Suppliers (9 Records)
-- ============================================================

INSERT INTO Suppliers
(SupplierID, CompanyName, ContactName, ContactTitle, Phone, Email,
 Address, City, State, PostalCode, Country)
VALUES
(1, 'TechSource Ltd.', 'Ahmed Hassan', 'Sales Manager', '01010000001', 'sales@techsource.example', '12 Industrial Zone', 'Cairo', 'Cairo', '11511', 'Egypt'),
(2, 'Office World', 'Sara Ali', 'Account Manager', '01010000002', 'contact@officeworld.example', '25 Business Street', 'Alexandria', 'Alexandria', '21500', 'Egypt'),
(3, 'Prime Furniture', 'Omar Samir', 'Supplier', '01010000003', 'info@primefurniture.example', '8 Factory Road', 'Giza', 'Giza', '12511', 'Egypt'),
(4, 'NetPlus Trading', 'Mariam Adel', 'Sales Executive', '01010000004', 'sales@netplus.example', '18 Tech Park', 'Cairo', 'Cairo', '11765', 'Egypt'),
(5, 'Digital House', 'Karim Nabil', 'Account Manager', '01010000005', 'hello@digitalhouse.example', '31 Canal Street', 'Port Said', 'Port Said', '42511', 'Egypt'),
(6, 'Paper & More', 'Hana Mostafa', 'Sales Manager', '01010000006', 'orders@paperandmore.example', '6 Station Road', 'Tanta', 'Gharbia', '31512', 'Egypt'),
(7, 'PrintPro Supplies', 'Amr Fawzy', 'Supplier', '01010000007', 'info@printpro.example', '44 Workshop Lane', 'Cairo', 'Cairo', '11835', 'Egypt'),
(8, 'Smart Storage Co.', 'Dina Wael', 'Sales Manager', '01010000008', 'sales@smartstorage.example', '9 Warehouse Avenue', 'Alexandria', 'Alexandria', '21615', 'Egypt'),
(9, 'CleanOffice Egypt', 'Tarek Said', 'Account Manager', '01010000009', 'contact@cleanoffice.example', '15 Service Road', 'Mansoura', 'Dakahlia', '35516', 'Egypt');

-- ============================================================
-- 3. Warehouses (6 Records)
-- ============================================================

INSERT INTO Warehouses
(WarehouseID, WarehouseName, Address, City, State, PostalCode,
 Country, Phone, ManagerName)
VALUES
(1, 'Main Warehouse', '10 Warehouse Road', 'Cairo', 'Cairo', '11511', 'Egypt', '0220000001', 'Mahmoud Adel'),
(2, 'Alexandria Warehouse', '5 Port Street', 'Alexandria', 'Alexandria', '21500', 'Egypt', '0320000002', 'Mona Ibrahim'),
(3, 'Giza Distribution Center', '22 Pyramids Road', 'Giza', 'Giza', '12521', 'Egypt', '0230000003', 'Hossam Amin'),
(4, 'Delta Storage Hub', '17 Industrial Street', 'Mansoura', 'Dakahlia', '35514', 'Egypt', '0503000004', 'Rania Fathy'),
(5, 'Canal Region Warehouse', '3 Suez Road', 'Ismailia', 'Ismailia', '41511', 'Egypt', '0643000005', 'Mostafa Younis'),
(6, 'Upper Egypt Depot', '11 Nile Street', 'Asyut', 'Asyut', '71515', 'Egypt', '0883000006', 'Salma Ehab');

-- ============================================================
-- 4. Customers (9 Records)
-- ============================================================

INSERT INTO Customers
(CustomerID, CompanyName, ContactName, ContactTitle, Phone, Email,
 Address, City, State, PostalCode, Country)
VALUES
(1, 'Cairo Trading', 'Mohamed Fathy', 'Purchasing Manager', '01020000001', 'mohamed@cairotrading.example', '20 Tahrir Street', 'Cairo', 'Cairo', '11512', 'Egypt'),
(2, 'Alex Business Group', 'Nour Khaled', 'Owner', '01020000002', 'nour@alexgroup.example', '14 Corniche Road', 'Alexandria', 'Alexandria', '21510', 'Egypt'),
(3, 'Delta Solutions', 'Youssef Mostafa', 'Operations Manager', '01020000003', 'youssef@delta.example', '7 El-Gomhoria Street', 'Mansoura', 'Dakahlia', '35511', 'Egypt'),
(4, 'Nile Tech Services', 'Laila Samir', 'IT Manager', '01020000004', 'laila@niletech.example', '9 Abbas El-Akkad', 'Cairo', 'Cairo', '11759', 'Egypt'),
(5, 'Bright Future School', 'Hany Mahmoud', 'Administrator', '01020000005', 'hany@brightfuture.example', '16 School Road', 'Tanta', 'Gharbia', '31527', 'Egypt'),
(6, 'Coastal Medical Center', 'Reem Ashraf', 'Procurement Officer', '01020000006', 'reem@coastalmed.example', '2 Sea View Street', 'Alexandria', 'Alexandria', '21618', 'Egypt'),
(7, 'Modern Offices', 'Fady Nasser', 'General Manager', '01020000007', 'fady@modernoffices.example', '30 Smart Village', 'Giza', 'Giza', '12577', 'Egypt'),
(8, 'Green Line Company', 'Aya Hossam', 'Purchasing Officer', '01020000008', 'aya@greenline.example', '5 Garden Street', 'Ismailia', 'Ismailia', '41522', 'Egypt'),
(9, 'Pioneer Engineering', 'Ziad Tamer', 'Project Manager', '01020000009', 'ziad@pioneer.example', '19 University Street', 'Asyut', 'Asyut', '71521', 'Egypt');

-- ============================================================
-- 5. Products (15 Records)
-- ============================================================

INSERT INTO Products
(ProductID, ProductName, CategoryID, SupplierID, UnitPrice,
 UnitsInStock, UnitsOnOrder, ReorderLevel, Discontinued, Description)
VALUES
(1, 'Wireless Mouse', 1, 1, 350.00, 80, 10, 20, FALSE, 'Wireless optical mouse'),
(2, 'USB Keyboard', 1, 1, 500.00, 45, 5, 15, FALSE, 'USB keyboard'),
(3, 'A4 Paper Pack', 2, 2, 180.00, 120, 0, 30, FALSE, '500-sheet A4 paper pack'),
(4, 'Office Chair', 3, 3, 2200.00, 18, 4, 10, FALSE, 'Ergonomic office chair'),
(5, 'Laptop Stand', 8, 4, 650.00, 0, 0, 10, FALSE, 'Adjustable laptop stand'),
(6, 'Wi-Fi Router', 4, 4, 1450.00, 35, 8, 10, FALSE, 'Dual-band wireless router'),
(7, 'External SSD 1TB', 5, 5, 3200.00, 22, 5, 8, FALSE, 'Portable solid state drive'),
(8, 'Laser Printer', 6, 7, 5800.00, 12, 2, 5, FALSE, 'Monochrome laser printer'),
(9, 'Ballpoint Pens Box', 7, 6, 95.00, 200, 0, 50, FALSE, 'Box of 50 blue pens'),
(10, 'USB-C Hub', 8, 1, 780.00, 40, 5, 12, FALSE, '7-in-1 USB-C hub'),
(11, 'Network Switch 8-Port', 4, 4, 1100.00, 28, 4, 8, FALSE, 'Gigabit ethernet switch'),
(12, 'Printer Toner', 6, 7, 900.00, 60, 10, 15, FALSE, 'Compatible black toner cartridge'),
(13, 'Filing Cabinet', 3, 3, 3100.00, 9, 2, 5, FALSE, 'Metal four-drawer cabinet'),
(14, 'USB Flash Drive 64GB', 5, 5, 240.00, 100, 20, 25, FALSE, 'USB 3.0 flash drive'),
(15, 'Floor Cleaner', 9, 9, 130.00, 75, 0, 20, FALSE, 'Multi-purpose floor cleaner');

-- ============================================================
-- 6. Inventory (21 Records)
-- ============================================================

INSERT INTO Inventory
(InventoryID, ProductID, WarehouseID, Quantity, MinStock, MaxStock)
VALUES
(1, 1, 1, 50, 10, 100),
(2, 1, 2, 30, 10, 80),
(3, 2, 1, 45, 15, 90),
(4, 2, 3, 20, 10, 60),
(5, 3, 1, 100, 30, 200),
(6, 3, 2, 20, 10, 100),
(7, 4, 1, 8, 10, 40),
(8, 4, 3, 10, 5, 30),
(9, 5, 1, 0, 5, 30),
(10, 5, 2, 0, 5, 20),
(11, 6, 2, 20, 5, 50),
(12, 6, 4, 15, 5, 40),
(13, 7, 1, 12, 5, 30),
(14, 7, 5, 10, 5, 25),
(15, 8, 1, 7, 2, 20),
(16, 8, 3, 5, 2, 15),
(17, 9, 2, 120, 30, 250),
(18, 9, 4, 80, 20, 180),
(19, 10, 1, 25, 8, 60),
(20, 11, 5, 18, 5, 40),
(21, 12, 6, 30, 10, 80);

-- ============================================================
-- 7. Orders (9 Records)
-- ============================================================

INSERT INTO Orders
(OrderID, CustomerID, OrderDate, RequiredDate, ShippedDate, OrderStatus, TotalAmount)
VALUES
(1, 1, '2026-11-20 10:00:00', '2026-11-27', '2026-11-22 14:00:00', 'Shipped', 1200.00),
(2, 2, '2026-11-25 12:30:00', '2026-12-02', NULL, 'Processing', 2200.00),
(3, 3, '2026-12-01 09:15:00', '2026-12-08', NULL, 'Pending', 360.00),
(4, 4, '2026-12-02 11:00:00', '2026-12-09', NULL, 'Pending', 1450.00),
(5, 5, '2026-12-03 13:20:00', '2026-12-10', '2026-12-05 10:00:00', 'Shipped', 950.00),
(6, 6, '2026-12-04 08:45:00', '2026-12-11', NULL, 'Processing', 3200.00),
(7, 7, '2026-12-05 15:10:00', '2026-12-12', NULL, 'Pending', 780.00),
(8, 8, '2026-12-06 09:30:00', '2026-12-13', '2026-12-07 16:00:00', 'Delivered', 1100.00),
(9, 9, '2026-12-07 14:00:00', '2026-12-14', NULL, 'Cancelled', 240.00);

-- ============================================================
-- 8. OrderDetails (12 Records)
-- ============================================================

INSERT INTO OrderDetails
(OrderDetailID, OrderID, ProductID, Quantity, UnitPrice, Discount)
VALUES
(1, 1, 1, 2, 350.00, 0.00),
(2, 1, 2, 1, 500.00, 0.00),
(3, 2, 4, 1, 2200.00, 0.00),
(4, 3, 3, 2, 180.00, 0.00),
(5, 4, 6, 1, 1450.00, 0.00),
(6, 5, 9, 10, 95.00, 0.00),
(7, 6, 7, 1, 3200.00, 0.00),
(8, 7, 10, 1, 780.00, 0.00),
(9, 8, 11, 1, 1100.00, 0.00),
(10, 9, 14, 1, 240.00, 0.00),
(11, 5, 3, 2, 180.00, 0.05),
(12, 1, 10, 1, 780.00, 0.10);

-- ============================================================
-- 9. InventoryAudit (9 Records)
-- ============================================================

INSERT INTO InventoryAudit
(AuditID, ProductID, WarehouseID, OldQuantity, NewQuantity, ChangeType, Reason)
VALUES
(1, 1, 1, 45, 50, 'Increase', 'Received new shipment'),
(2, 4, 1, 10, 8, 'Decrease', 'Fulfilled customer order'),
(3, 5, 1, 5, 0, 'Decrease', 'Product stock depleted'),
(4, 6, 2, 12, 20, 'Increase', 'Restocked router inventory'),
(5, 7, 1, 15, 12, 'Decrease', 'Sales order fulfilled'),
(6, 8, 3, 3, 5, 'Increase', 'Transferred units from main warehouse'),
(7, 9, 2, 100, 120, 'Increase', 'New stationery shipment'),
(8, 10, 1, 30, 25, 'Decrease', 'Customer order fulfilled'),
(9, 14, 5, 25, 18, 'Decrease', 'Inventory correction');

COMMIT;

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
