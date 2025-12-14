USE Pharmacy;


INSERT INTO MeasurementUnit ([Name]) VALUES
('mg'),
('g'),
('ml'),
('l'),
('pcs');

INSERT INTO ReleaseForm ([Name]) VALUES
('Tablets'),
('Capsules'),
('Syrup'),
('Injection'),
('Ointment');

INSERT INTO Manufacturer (ManufacturerName, ManufacturerAddress) 
VALUES ('NovaDynamics Corporation', '56 Quantum Avenue, Innovation Valley, Amsterdam, Netherlands, 1012 AB'),
('StellarWorks Manufacturing', '8900 Horizon Parkway, Industrial Zone, Toronto, Canada, M4B 1B4');

INSERT INTO Supplier (CompanyName, PhoneNumber, SupplierEmail, SupplierAddress, ContactPerson)
VALUES ('GlobalParts Ltd', '+49-30-555-1234', 'contact@globalparts.com', '12 Trade Street, Hamburg, Germany, 20095', 'Anna Müller'),
('EverGreen Supplies', '+1-212-888-4567', 'sales@evergreensupplies.us', '450 Greenway Blvd, New York, USA, 10001', 'John Peterson'),
('TechLine Distributors', '+44-20-7946-7890', 'info@techlinedist.co.uk', '78 Innovation Road, London, UK, SW1A 1AA', 'Emily Carter'),
('BalticTrade Group', '+371-67-890-321', 'support@baltictrade.lv', '34 Daugava Street, Riga, Latvia, LV-1050', 'Mārtiņš Ozols'),
('Sunrise Exporters', '+81-3-4567-8901', 'export@sunrise.jp', '9-11 Sakura Avenue, Tokyo, Japan, 100-0001', 'Yuki Tanaka');

INSERT INTO Category (CategoryName) VALUES
('Nervous system'),
('Cardiovascular'),
('Respiratory'),
('Alimentary'),
('Anti-infectives'),
('Hormonal'),
('Immunological'),
('Anti-inflammatory'),
('Vitamins & supplements');

INSERT INTO Products 
(CategoryID, Price, Prescription, BarCode, ManufacturerID, ReleaseFormId, MeasurementUnitId)
VALUES
(1, 12.50, 1, '4006381333931', 1, 1, 2),
(2, 45.00, 1, '8901234567890', 2, 2, 2),
(3, 8.75, 0, '5012345678901', 1, 3, 1),
(4, 19.20, 0, '9780201379624', 1, 4, 2),
(5, 65.00, 1, '7351353700001', 2, 1, 1);

INSERT INTO Inventory (BatchNumber, SupplierId)
VALUES
('BATCH-2025-001', 1),
('BATCH-2025-002', 2),
('BATCH-2025-003', 3),
('BATCH-2025-004', 4),
('BATCH-2025-005', 5);

INSERT INTO InventoryDetails (Quantity, ExpirationDate, ProductId, InventoryId, SupplierPrice)
VALUES
(120, '2026-03-15', 5, 1, 10.2),
(80,  '2026-05-10', 4, 1, 50.3),
(250, '2025-12-01', 8, 2, 238),
(150, '2026-01-20', 8, 4, 233.9),
(75,  '2027-07-30', 6, 5, 300),
(50,  '2027-09-15', 6, 3, 10.7),
(400, '2026-11-20', 4, 3, 400),
(200, '2027-03-05', 4, 1, 4.9),
(60,  '2025-09-10', 5, 1, 55),
(90,  '2026-02-28', 5, 2, 15);

INSERT INTO Position (PositionName) 
VALUES ('Pharmacist'),
('Cleaner');

INSERT INTO Discount (DiscountName, ProductId, DiscountValue, StartDate, EndDate)
VALUES
('Spring Sale', 8, 10, '2025-03-01', '2025-03-31'),
('Holiday Special', 6, 15, '2025-12-15', '2025-12-31'),
('New Year Offer', 6, 20, '2025-12-25', '2026-01-10'),
('Health Week', 8, 5, '2025-06-01', '2025-06-07'),
('Vitamin Boost', 5, 12, '2025-09-01', '2025-09-30');


INSERT INTO Employee (FirstName, LastName, PhoneNumber, EmployeeLogin, EmployeePassword)
VALUES 
('Helena', 'Ivanivna', '+3800667155778', 'HelenPharmacist', HASHBYTES('SHA2_512', 'helen_5209')),
('Ivan', 'Petrov', '+3800667123456', 'IvanCleaner', HASHBYTES('SHA2_512', 'ivan_2134')),
('Olena', 'Kovalenko', '+3800667987654', 'OlenaPharmacist', HASHBYTES('SHA2_512', 'olena_9876'));

INSERT INTO EmployeePosition (EmploymentDate, Salary, EmployeeId, PositionId)
VALUES 
('2025-01-15', 16200, 1, 1),
('2025-02-01', 16200, 3, 1),
('2025-01-20', 13160, 2, 2);

INSERT INTO Customer (FirstName, LastName, PhoneNumber)
VALUES 
('Anna', 'Shevchenko', '+380501112233'),
('Oleh', 'Kravets', '+380501223344'),
('Kateryna', 'Bondarenko', '+380501334455'),
('Dmytro', 'Tkachenko', '+380501445566'),
('Olena', 'Moroz', '+380501556677'),
('Ivan', 'Petrenko', '+380501667788'),
('Sofia', 'Kovalenko', '+380501778899'),
('Mykola', 'Savchenko', '+380501889900');

INSERT INTO Orders (TransactionTime, TotalPrice, TransactionId, CustomerId)
VALUES
('2025-09-23 15:30:00', 0, 1001, 1),
('2025-09-23 15:45:00', 0, 1002, 2),
('2025-09-23 16:10:00', 0, 1003, 3),
('2025-09-23 16:30:00', 0, 1004, 4),
('2025-09-23 17:05:00', 0, 1005, 5);

INSERT INTO OrderDetails (OrderId, ProductId, Quantity, TotalPrice)
SELECT 1, 1, 2, Price * 2
FROM Products
WHERE ProductId = 1;

INSERT INTO OrderDetails (OrderId, ProductId, Quantity, TotalPrice)
SELECT 2, 2, 3, Price * 3
FROM Products
WHERE ProductId = 2;

INSERT INTO OrderDetails (OrderId, ProductId, Quantity, TotalPrice)
SELECT 3, 3, 1, Price * 1
FROM Products
WHERE ProductId = 3;

INSERT INTO OrderDetails (OrderId, ProductId, Quantity, TotalPrice)
SELECT 4, 4, 5, Price * 5
FROM Products
WHERE ProductId = 4;

INSERT INTO OrderDetails (OrderId, ProductId, Quantity, TotalPrice)
SELECT 5, 4, 3, Price * 3
FROM Products
WHERE ProductId = 4;
