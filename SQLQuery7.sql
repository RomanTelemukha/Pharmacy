CREATE OR ALTER PROCEDURE dbo.sp_GetProducts
    @ProductId INT = NULL,
    @Name NVARCHAR(200) = NULL,
    @CategoryId INT = NULL,
    @ManufacturerId INT = NULL,
    @Prescription BIT = NULL,
    @MinPrice DECIMAL(18,2) = NULL,
    @MaxPrice DECIMAL(18,2) = NULL,

    @PageSize INT = 20,
    @PageNumber INT = 1,

    @SortColumn VARCHAR(128) = 'ProductId', 
    @SortDirection BIT = 0                    
AS
BEGIN
    SET NOCOUNT ON;

    IF @ProductId IS NOT NULL 
       AND NOT EXISTS (SELECT 1 FROM [Pharmacy].[dbo].[Products] WHERE ProductId = @ProductId)
    BEGIN
        PRINT 'Incorrect value of @ProductId';
        RETURN;
    END

    SELECT
        ProductId,
        CategoryId,
        Price,
        Prescription,
        BarCode,
        ManufacturerId,
        ReleaseFormId,
        MeasurementUnitId,
        Quantity,
        Name
    FROM [Pharmacy].[dbo].[Products]
    WHERE
        (ProductId = @ProductId OR @ProductId IS NULL)
        AND (CategoryId = @CategoryId OR @CategoryId IS NULL)
        AND (ManufacturerId = @ManufacturerId OR @ManufacturerId IS NULL)
        AND (Prescription = @Prescription OR @Prescription IS NULL)
        AND (Name LIKE @Name + '%' OR @Name IS NULL)
        AND (Price >= @MinPrice OR @MinPrice IS NULL)
        AND (Price <= @MaxPrice OR @MaxPrice IS NULL)
    ORDER BY
        CASE WHEN @SortDirection = 0 THEN
            CASE @SortColumn
                WHEN 'ProductId' THEN RIGHT('          ' + CAST(ProductId AS NVARCHAR(50)), 10)
                WHEN 'Name' THEN Name
                WHEN 'Price' THEN CAST(Price AS NVARCHAR(50))
                WHEN 'CategoryId' THEN CAST(CategoryId AS NVARCHAR(50))
                WHEN 'ManufacturerId' THEN CAST(ManufacturerId AS NVARCHAR(50))
            END
        END ASC,
        CASE WHEN @SortDirection = 1 THEN
            CASE @SortColumn
                WHEN 'ProductId' THEN RIGHT('          ' + CAST(ProductId AS NVARCHAR(50)), 10)
                WHEN 'Name' THEN Name
                WHEN 'Price' THEN CAST(Price AS NVARCHAR(50))
                WHEN 'CategoryId' THEN CAST(CategoryId AS NVARCHAR(50))
                WHEN 'ManufacturerId' THEN CAST(ManufacturerId AS NVARCHAR(50))
            END
        END DESC
    OFFSET (@PageNumber - 1) * @PageSize ROWS
    FETCH NEXT @PageSize ROWS ONLY;
END
GO



EXEC dbo.sp_GetProducts
    @CategoryId = 3,
    @PageSize = 10,
    @PageNumber = 1;

EXEC dbo.sp_GetProducts
    @Name = 'Un',
    @SortColumn = 'Price',
    @SortDirection = 1;

EXEC dbo.sp_GetProducts
    @MinPrice = 10,
    @MaxPrice = 50000;
