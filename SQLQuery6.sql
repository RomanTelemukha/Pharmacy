USE Pharmacy;

ALTER TABLE dbo.Manufacturer ADD
    ValidFrom DATETIME2 GENERATED ALWAYS AS ROW START HIDDEN
         CONSTRAINT DF_Manufacturer_ValidFrom DEFAULT SYSUTCDATETIME(),
    ValidTo DATETIME2 GENERATED ALWAYS AS ROW END HIDDEN
         CONSTRAINT DF_Manufacturer_ValidTo DEFAULT CONVERT(DATETIME2, '9999-12-31 23:59:59.9999999'),
    PERIOD FOR SYSTEM_TIME (ValidFrom, ValidTo);

ALTER TABLE dbo.Manufacturer
    SET (SYSTEM_VERSIONING = ON (HISTORY_TABLE = dbo.Manufacturer_History));

ALTER TABLE dbo.Products ADD
    ValidFrom DATETIME2 GENERATED ALWAYS AS ROW START HIDDEN
         CONSTRAINT DF_Products_ValidFrom DEFAULT SYSUTCDATETIME(),
    ValidTo DATETIME2 GENERATED ALWAYS AS ROW END HIDDEN
         CONSTRAINT DF_Products_ValidTo DEFAULT CONVERT(DATETIME2, '9999-12-31 23:59:59.9999999'),
    PERIOD FOR SYSTEM_TIME (ValidFrom, ValidTo);

ALTER TABLE dbo.Products
    SET (SYSTEM_VERSIONING = ON (HISTORY_TABLE = dbo.Products_History));

SELECT * FROM dbo.Manufacturer;

SELECT * FROM dbo.Manufacturer
FOR SYSTEM_TIME ALL;

SELECT * FROM dbo.Manufacturer
FOR SYSTEM_TIME FROM '2024-01-01' TO '2024-12-31';

SELECT * FROM dbo.Manufacturer
FOR SYSTEM_TIME AS OF '2024-01-01';

SELECT * FROM dbo.Products;

SELECT * FROM dbo.Products
FOR SYSTEM_TIME ALL;

SELECT * FROM dbo.Products
FOR SYSTEM_TIME FROM '2024-01-01' TO '2024-12-31';

SELECT * FROM dbo.Products
FOR SYSTEM_TIME AS OF '2024-01-01';

UPDATE [Pharmacy].[dbo].[Products]
SET Price = Price * 1.10   -- +10%
WHERE CategoryId = 3;

UPDATE [Pharmacy].[dbo].[Products]
SET Price = Price * 1.10   -- +10%
WHERE CategoryId = 2;