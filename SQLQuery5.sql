USE Pharmacy;

SELECT * FROM [dbo].[Category];
SELECT * FROM [dbo].[Position];
SELECT * FROM [dbo].[Customer];
SELECT * FROM [dbo].[Orders];
SELECT * FROM [dbo].[InventoryDetails];
SELECT * FROM [dbo].[ReleaseForm];
SELECT * FROM [dbo].[Supplier];
SELECT * FROM [dbo].[OrderDetails];
SELECT * FROM [dbo].[Products];
SELECT * FROM [dbo].[MeasurementUnit];
SELECT * FROM [dbo].[Manufacturer];
SELECT * FROM [dbo].[Inventory];
SELECT * FROM [dbo].[Discount];
SELECT * FROM [dbo].[EmployeePosition];
SELECT * FROM [dbo].[Employee];

SELECT BarCode, Price FROM Products
WHERE Price > 10;

SELECT * FROM [dbo].[OrderDetails] AS d
WHERE d.DiscountId IS NULL;

SELECT * FROM [dbo].[OrderDetails] AS d
WHERE d.DiscountId IS NOT NULL;

SELECT a.FirstName,
b.FirstName,
b.TotalSalary
FROM Customer AS a
JOIN Employee AS b
ON a.LastName = b.LastName AND a.FirstName = b.FirstName;

SELECT *
FROM Manufacturer AS a
LEFT JOIN Supplier AS b
ON a.ManufacturerName = b.CompanyName;

SELECT *
FROM Manufacturer AS a
RIGHT JOIN Supplier AS b
ON a.ManufacturerName = b.CompanyName;

SELECT * 
FROM Products
WHERE Quantity < 5;

SELECT * 
FROM Orders
WHERE TotalPrice = 0;

SELECT a.Prescription, a.BarCode, b.CategoryName
FROM Products AS a
FULL OUTER JOIN Category AS b
ON a.CategoryId = b.CategoryId;

SELECT COUNT(*), SUM(TotalPrice), c.CustomerId
FROM Orders o
JOIN Customer c ON o.CustomerId = c.CustomerId
WHERE MONTH(TransactionTime) = 9
GROUP BY c.CustomerId
ORDER BY 2
DESC;

SELECT * FROM Orders;

UPDATE Orders
SET TotalPrice = 1000
WHERE OrderID = 1;

UPDATE Orders
SET TotalPrice = 10000
WHERE OrderID = 2;

UPDATE Orders
SET TotalPrice = 1200
WHERE OrderID = 3;

UPDATE Orders
SET TotalPrice = 2000
WHERE OrderID = 4;

UPDATE Orders
SET TotalPrice = 550
WHERE OrderID = 5;