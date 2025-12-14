CREATE OR ALTER PROCEDURE dbo.sp_SetProduct
    @ProductId INT = NULL OUTPUT,
    @CategoryId INT = NULL,
    @Price DECIMAL(18,2) = NULL,
    @Prescription BIT = NULL,
    @BarCode NVARCHAR(50) = NULL,
    @ManufacturerId INT = NULL,
    @ReleaseFormId INT = NULL,
    @MeasurementUnitId INT = NULL,
    @Quantity INT = NULL,
    @Name NVARCHAR(200) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        IF @ProductId IS NULL
        BEGIN
            IF @Name IS NULL 
                THROW 50001, 'Name is required for INSERT', 1;

            IF @CategoryId IS NULL 
                THROW 50002, 'CategoryId is required for INSERT', 1;

            IF @Price IS NULL 
                THROW 50003, 'Price is required for INSERT', 1;
        END

        IF @ProductId IS NULL
        BEGIN
            INSERT INTO Pharmacy.dbo.Products
            (
                CategoryId, Price, Prescription, BarCode,
                ManufacturerId, ReleaseFormId, MeasurementUnitId, Quantity, Name
            )
            VALUES
            (
                @CategoryId, @Price, ISNULL(@Prescription,0),
                @BarCode, @ManufacturerId, @ReleaseFormId,
                @MeasurementUnitId, ISNULL(@Quantity,0), @Name
            );

            SET @ProductId = SCOPE_IDENTITY();
        END
        ELSE

        BEGIN
            IF NOT EXISTS(SELECT 1 FROM Pharmacy.dbo.Products WHERE ProductId = @ProductId)
                THROW 50004, 'ProductId does not exist', 1;

            UPDATE Pharmacy.dbo.Products
            SET
                CategoryId = ISNULL(@CategoryId, CategoryId),
                Price = ISNULL(@Price, Price),
                Prescription = ISNULL(@Prescription, Prescription),
                BarCode = ISNULL(@BarCode, BarCode),
                ManufacturerId = ISNULL(@ManufacturerId, ManufacturerId),
                ReleaseFormId = ISNULL(@ReleaseFormId, ReleaseFormId),
                MeasurementUnitId = ISNULL(@MeasurementUnitId, MeasurementUnitId),
                Quantity = ISNULL(@Quantity, Quantity),
                Name = ISNULL(@Name, Name)
            WHERE ProductId = @ProductId;
        END

    END TRY

    BEGIN CATCH
        THROW;
    END CATCH
END
GO

EXEC dbo.sp_SetProduct
    @ProductId = NULL,
    @Name = N'Nurofen',
    @CategoryId = 3,
    @Price = 129.50,
    @Prescription = 0,
    @Quantity = 50,
    @BarCode = N'4820001234567',
    @ManufacturerId = 1,
    @ReleaseFormId = 2,
    @MeasurementUnitId = 1;
