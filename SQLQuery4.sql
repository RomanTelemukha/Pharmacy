USE Pharmacy;

ALTER TABLE InventoryDetails 
ADD CONSTRAINT CK_InventoryDetails_Quantity CHECK(Quantity > 0);

ALTER TABLE InventoryDetails
WITH NOCHECK
ADD CONSTRAINT CK_InventoryDetails_ExpirationDate CHECK(ExpirationDate > GETDATE());

ALTER TABLE Products
ADD Quantity INT NOT NULL DEFAULT 0;

ALTER TABLE Products
ADD CONSTRAINT CK_Products_Quantity CHECK(Quantity >= 0);

ALTER TABLE Products
ADD CONSTRAINT CK_Products_Price CHECK(Price > 0);

ALTER TABLE Employee
ADD CONSTRAINT CK_Employee_TotalSalary CHECK(TotalSalary >= 8000);

ALTER TABLE EmployeePosition
ADD CONSTRAINT CK_EmployeePosition_Salary CHECK(Salary >= 8000);

ALTER TABLE Customer
ADD CONSTRAINT CK_Customer_BonusPoints CHECK(BonusPoints >= 0);

ALTER TABLE Discount
ADD CONSTRAINT CK_Discount_DiscountValue CHECK(DiscountValue > 0);

ALTER TABLE Supplier
WITH NOCHECK
ADD CONSTRAINT CK_Supplier_PhoneNumber CHECK(PhoneNumber NOT LIKE '%[^0-9]%' AND LEN(PhoneNumber) BETWEEN 10 AND 15);

ALTER TABLE Supplier
WITH NOCHECK
ADD CONSTRAINT CK_Supplier_SupplierEmail CHECK(SupplierEmail LIKE '_%@_%._%');

ALTER TABLE Supplier
WITH NOCHECK
ADD CONSTRAINT CK_Supplier_ContactPerson CHECK(ContactPerson NOT LIKE '%[0-9]%');

ALTER TABLE Manufacturer
WITH NOCHECK
ADD CONSTRAINT CK_Manufacturer_ManufacturerName CHECK(ManufacturerName NOT LIKE '%[0-9]%');

ALTER TABLE Employee
WITH NOCHECK
ADD CONSTRAINT CK_Employee_PhoneNumber CHECK(PhoneNumber NOT LIKE '%[^0-9]%' AND LEN(PhoneNumber) BETWEEN 10 AND 15);

ALTER TABLE Employee
WITH NOCHECK
ADD CONSTRAINT CK_Employee_FirstName CHECK(FirstName NOT LIKE '%[0-9]%');

ALTER TABLE Employee
WITH NOCHECK
ADD CONSTRAINT CK_Employee_LastName CHECK(LastName NOT LIKE '%[0-9]%');

ALTER TABLE Customer
WITH NOCHECK
ADD CONSTRAINT CK_Customer_PhoneNumber CHECK(PhoneNumber NOT LIKE '%[^0-9]%' AND LEN(PhoneNumber) BETWEEN 10 AND 15);

ALTER TABLE Customer
WITH NOCHECK
ADD CONSTRAINT CK_Customer_FirstName CHECK(FirstName NOT LIKE '%[0-9]%');

ALTER TABLE Employee
WITH NOCHECK
ADD CONSTRAINT CK_Customer_LastName CHECK(LastName NOT LIKE '%[0-9]%');

INSERT INTO [dbo].[Supplier]
           ([CompanyName]
           ,[PhoneNumber]
           ,[SupplierEmail]
           ,[SupplierAddress]
           ,[ContactPerson])
     VALUES
			('PNU DRUGS'
           ,'0667155678'
           ,'ddhhd@gmail.com'
           ,'BAD ADRESS'
           ,'SEMENUK ROMAN');

INSERT INTO [dbo].[InventoryDetails]
           ([Quantity]
           ,[ExpirationDate]
           ,[ProductId]
           ,[InventoryId]
           ,[SupplierPrice])
     VALUES(
		   -1,
           '2020-02-03',
           0,
           1,
           10);
