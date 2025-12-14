CREATE DATABASE Pharmacy;
USE Pharmacy;
CREATE TABLE Category (
	CategoryId INT PRIMARY KEY IDENTITY(1, 1),
	CategoryName NVARCHAR(50) NOT NULL
);
CREATE TABLE Supplier (
	SupplierId INT PRIMARY KEY IDENTITY(1, 1),
	CompanyName NVARCHAR(100) NOT NULL,
	PhoneNumber NVARCHAR(20) NOT NULL,
	SupplierEmail NVARCHAR(100) NULL,
	SupplierAddress NVARCHAR(200) NULL,
	ContactPerson NVARCHAR(100) NOT NULL
);
CREATE TABLE Manufacturer (
	ManufacturerId INT PRIMARY KEY IDENTITY(1, 1),
	ManufacturerName NVARCHAR(100) NOT NULL,
	ManufacturerAddress NVARCHAR(200) NOT NULL
);
CREATE TABLE Inventory(
	InventoryId INT PRIMARY KEY IDENTITY(1, 1),
	BatchNumber NVARCHAR(50) UNIQUE,
	SupplierId INT NOT NULL,
	FOREIGN KEY (SupplierId) REFERENCES Supplier(SupplierId)
);
CREATE TABLE Products (
	ProductId INT PRIMARY KEY IDENTITY(1, 1),
	CategoryId INT NOT NULL,
	Price DECIMAL(10, 2) NOT NULL,
	Prescription BIT NOT NULL DEFAULT 0,
	BarCode NVARCHAR(50) NOT NULL UNIQUE,
	ManufacturerId INT NOT NULL,
	ReleaseForm NVARCHAR(50) NOT NULL,
	MeasurementUnit NVARCHAR(50) NOT NULL
	FOREIGN KEY (CategoryId) REFERENCES Category(CategoryId),
	FOREIGN KEY (ManufacturerId) REFERENCES Manufacturer(ManufacturerId)
);
CREATE TABLE InventoryDetails (
	InventoryDetailsId INT PRIMARY KEY IDENTITY(1, 1),
	Quantity INT NOT NULL,
	ExpirationDate Date NOT NULL,
	ProductId INT NOT NULL,
	InventoryId INT NOT NULL,
	FOREIGN KEY (ProductId) REFERENCES Products(ProductId),
	FOREIGN KEY (InventoryId) REFERENCES Inventory(InventoryId)
);
CREATE TABLE Position (
	PositionId INT PRIMARY KEY IDENTITY(1, 1),
	PositionName NVARCHAR(50) NOT NULL
);
CREATE TABLE Employee (
	EmployeeId INT PRIMARY KEY IDENTITY(1, 1),
	FirstName NVARCHAR(50) NOT NULL,
	LastName  NVARCHAR(50) NOT NULL,
	PhoneNumber  NVARCHAR(20) NOT NULL,
	TotalSalary DECIMAL(8, 3) NOT NULL,
	EmployeeLogin NVARCHAR(50) NOT NULL UNIQUE,
	EmployeePassword VARBINARY(64) NOT NULL
);
CREATE TABLE EmployeePosition (
	EmployeePositionId INT PRIMARY KEY IDENTITY(1, 1),
	EmploymentDate DATE NOT NULL,
	DismissalDate DATE NULL,
	Salary DECIMAL(8, 3) NOT NULL,
	EmployeeId INT NOT NULL,
	PositionId INT NOT NULL,
	FOREIGN KEY (EmployeeId) REFERENCES Employee(EmployeeId),
	FOREIGN KEY (PositionId) REFERENCES Position(PositionId)
);
CREATE TABLE Customer (
	CustomerId INT PRIMARY KEY IDENTITY(1, 1),
	FirstName NVARCHAR(50) NOT NULL,
	LastName NVARCHAR(50) NOT NULL,
	PhoneNumber NVARCHAR(20) NOT NULL,
	BonusPoints INT NULL
);
CREATE TABLE Discount (
	DiscountId INT PRIMARY KEY IDENTITY(1, 1),
	DiscountName NVARCHAR(50) NOT NULL,
	ProductId INT NOT NULL,
	DiscountValue INT NOT NULL,
	StartDate Date NOT NULL,
	EndDate Date NOT NULL,
	FOREIGN KEY (ProductId) REFERENCES Products(ProductId)
);
CREATE TABLE Orders (
	OrderId INT PRIMARY KEY IDENTITY(1, 1),
	TransactionTime DateTime NOT NULL,
	TotalPrice DECIMAL(10, 2) NOT NULL,
	TransactionId VARCHAR(20) NOT NULL UNIQUE,
	CustomerId INT NOT NULL,
	FOREIGN KEY (CustomerId) REFERENCES Customer(CustomerId)
);
CREATE TABLE OrderDetails (
	OrderDetailsId INT PRIMARY KEY IDENTITY(1, 1),
	OrderId INT NOT NULL,
	ProductId INT NOT NULL,
	Quantity INT NOT NULL,
	TotalPrice DECIMAL(10, 2) NOT NULL,
	FOREIGN KEY (OrderId) REFERENCES Orders(OrderId),
	FOREIGN KEY (ProductId) REFERENCES Products(ProductId)
);