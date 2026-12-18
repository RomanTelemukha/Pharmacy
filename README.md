# Pharmacy Database (T-SQL / SQL Server)

A relational database implementation for a pharmacy management system built with **Microsoft SQL Server (T-SQL)**. It models inventory batches, suppliers, manufacturers, products, employee roles and authentication, customer loyalty, discounts, and order processing, alongside system-versioned temporal auditing and stored procedures for product management.

---

## Project Structure

The repository is organized as a sequence of T-SQL scripts:

| File | Purpose |
| :--- | :--- |
| `SQLQuery1.sql` | Creates the `Pharmacy` database and core tables (`Category`, `Supplier`, `Manufacturer`, `Inventory`, `Products`, `InventoryDetails`, `Position`, `Employee`, `EmployeePosition`, `Customer`, `Discount`, `Orders`, `OrderDetails`). |
| `SQLQuery2.sql` | Initial seed data for manufacturers, suppliers, categories, products, inventory batches, positions, discounts, employees, customers, and orders. |
| `SQLQuery3.sql` | Extended seed data reflecting a normalized schema (`MeasurementUnit`, `ReleaseForm`, `InventoryDetails.SupplierPrice`, `Products.ReleaseFormId`, `Products.MeasurementUnitId`). |
| `SQLQuery4.sql` | Adds `Products.Quantity` and enforces `CHECK` constraints across inventory, products, employees, customers, suppliers, manufacturers, and discounts (plus constraint-validation test inserts). |
| `SQLQuery5.sql` | Exploratory `SELECT` queries, `INNER` / `LEFT` / `RIGHT` / `FULL OUTER` joins, low-stock checks, monthly customer order aggregations, and `Orders.TotalPrice` updates. |
| `SQLQuery6.sql` | Enables SQL Server **System-Versioned Temporal Tables** on `dbo.Manufacturer` and `dbo.Products` and demonstrates `FOR SYSTEM_TIME` historical queries. |
| `SQLQuery7.sql` | Defines `dbo.sp_GetProducts` (filtered, sorted, paginated product lookup) with sample executions. |
| `SQLQuery8.sql` | Defines `dbo.sp_SetProduct` (transactional-style `INSERT`/`UPDATE` upsert with validation and `OUTPUT` identity) with sample execution. |

---

## Core Features

### 1. Relational Domain Model
- **Catalog & Supply Chain**: `Products` links to `Category`, `Manufacturer`, `ReleaseForm`, and `MeasurementUnit`. Stock is tracked per batch in `Inventory` (linked to `Supplier`) and `InventoryDetails` (tracking `Quantity`, `ExpirationDate`, and `SupplierPrice`).
- **Staff & Payroll**: `Employee` stores credentials and `TotalSalary`, while `EmployeePosition` tracks historical role assignments (`PositionId`, `EmploymentDate`, `DismissalDate`, `Salary`).
- **Sales & Promotions**: `Orders` (`TransactionTime`, `TransactionId`, `TotalPrice`) and `OrderDetails` track customer purchases, with `Customer.BonusPoints` for loyalty and `Discount` for time-bounded product promotions (`StartDate`, `EndDate`, `DiscountValue`).

### 2. Data Integrity & Constraints (`SQLQuery4.sql`)
- **Domain & Business Rules**:
  - `CK_InventoryDetails_Quantity`: `Quantity > 0`
  - `CK_InventoryDetails_ExpirationDate`: `ExpirationDate > GETDATE()` (added `WITH NOCHECK`)
  - `CK_Products_Quantity`: `Quantity >= 0`
  - `CK_Products_Price`: `Price > 0`
  - `CK_Employee_TotalSalary` / `CK_EmployeePosition_Salary`: `>= 8000`
  - `CK_Customer_BonusPoints`: `BonusPoints >= 0`
  - `CK_Discount_DiscountValue`: `DiscountValue > 0`
- **Format Validation** (added `WITH NOCHECK`):
  - Phone numbers (`Supplier`, `Employee`, `Customer`): digits only, length `10`–`15` (`NOT LIKE '%[^0-9]%' AND LEN(PhoneNumber) BETWEEN 10 AND 15`).
  - Email (`Supplier`): basic pattern `LIKE '_%@_%._%'`.
  - Names (`Manufacturer.ManufacturerName`, `Supplier.ContactPerson`, `Employee.FirstName`/`LastName`, `Customer.FirstName`): disallows digits (`NOT LIKE '%[0-9]%'`).

### 3. System-Versioned Temporal Tables (`SQLQuery6.sql`)
Both `dbo.Manufacturer` and `dbo.Products` are configured with `SYSTEM_VERSIONING = ON`:
- Hidden `DATETIME2` period columns (`ValidFrom`, `ValidTo`) managed automatically by SQL Server (`GENERATED ALWAYS AS ROW START/END HIDDEN`).
- Dedicated history tables: `dbo.Manufacturer_History` and `dbo.Products_History`.
- Supports point-in-time and range auditing via:
  - `FOR SYSTEM_TIME ALL`
  - `FOR SYSTEM_TIME FROM '2024-01-01' TO '2024-12-31'`
  - `FOR SYSTEM_TIME AS OF '2024-01-01'`

### 4. Reporting & Analytical Queries (`SQLQuery5.sql`)
Includes ready-to-run queries for:
- Low-stock monitoring (`Products WHERE Quantity < 5`).
- Discounted vs. non-discounted order line inspection (`OrderDetails.DiscountId IS NULL` / `IS NOT NULL`).
- Cross-entity lookups (`INNER`, `LEFT`, `RIGHT`, `FULL OUTER` joins).
- Monthly customer spend aggregation (`COUNT(*)`, `SUM(TotalPrice)` grouped by `CustomerId` for `MONTH(TransactionTime) = 9`).

---

## Stored Procedures

### `dbo.sp_GetProducts` (`SQLQuery7.sql`)
Retrieves products with optional multi-criteria filtering, dynamic sorting, and server-side pagination.

**Parameters:**

| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `@ProductId` | `INT` | `NULL` | Exact product ID filter; prints a message and returns early if the ID does not exist. |
| `@Name` | `NVARCHAR(200)` | `NULL` | Prefix search (`Name LIKE @Name + '%'`). |
| `@CategoryId` | `INT` | `NULL` | Filter by category. |
| `@ManufacturerId` | `INT` | `NULL` | Filter by manufacturer. |
| `@Prescription` | `BIT` | `NULL` | Filter by prescription requirement (`0` or `1`). |
| `@MinPrice` | `DECIMAL(18,2)` | `NULL` | Minimum inclusive price. |
| `@MaxPrice` | `DECIMAL(18,2)` | `NULL` | Maximum inclusive price. |
| `@PageSize` | `INT` | `20` | Number of rows per page. |
| `@PageNumber` | `INT` | `1` | 1-based page index. |
| `@SortColumn` | `VARCHAR(128)` | `'ProductId'` | Sort field: `'ProductId'`, `'Name'`, `'Price'`, `'CategoryId'`, or `'ManufacturerId'`. |
| `@SortDirection` | `BIT` | `0` | `0` for `ASC`, `1` for `DESC`. |

**Example:**
```sql
EXEC dbo.sp_GetProducts
    @Name = 'Un',
    @SortColumn = 'Price',
    @SortDirection = 1;
```

---

### `dbo.sp_SetProduct` (`SQLQuery8.sql`)
Upsert procedure that inserts a new product when `@ProductId IS NULL` or partially updates an existing product when `@ProductId` is provided.

**Parameters:**

| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `@ProductId` | `INT OUTPUT` | `NULL` | Pass `NULL` to insert (returns the new ID via `SCOPE_IDENTITY()`); pass an existing ID to update. |
| `@CategoryId` | `INT` | `NULL` | Required on `INSERT`; optional on `UPDATE`. |
| `@Price` | `DECIMAL(18,2)` | `NULL` | Required on `INSERT`; optional on `UPDATE`. |
| `@Prescription` | `BIT` | `NULL` | Defaults to `0` on `INSERT`. |
| `@BarCode` | `NVARCHAR(50)` | `NULL` | Product barcode. |
| `@ManufacturerId` | `INT` | `NULL` | Manufacturer foreign key. |
| `@ReleaseFormId` | `INT` | `NULL` | Release form foreign key. |
| `@MeasurementUnitId` | `INT` | `NULL` | Measurement unit foreign key. |
| `@Quantity` | `INT` | `NULL` | Defaults to `0` on `INSERT`. |
| `@Name` | `NVARCHAR(200)` | `NULL` | Required on `INSERT`; optional on `UPDATE`. |

**Error Handling & Validation:**
- Wrapped in `BEGIN TRY ... BEGIN CATCH` with `THROW;` to preserve original error numbers, severity, and line numbers.
- Raises custom error codes on invalid input:
  - `50001`: `Name is required for INSERT`
  - `50002`: `CategoryId is required for INSERT`
  - `50003`: `Price is required for INSERT`
  - `50004`: `ProductId does not exist`
- Uses `ISNULL(@Param, Column)` during `UPDATE` so omitted parameters leave existing column values untouched.

**Example:**
```sql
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
```

---

## Best Practices

### Implemented in This Project
1. **`SET NOCOUNT ON` in Stored Procedures**: Suppresses `(N rows affected)` messages in `sp_GetProducts` and `sp_SetProduct`, reducing network traffic and preventing client driver issues.
2. **Hashed Credentials**: `Employee.EmployeePassword` is stored as `VARBINARY(64)` using `HASHBYTES('SHA2_512', ...)` rather than plaintext.
3. **Safe Identity Retrieval**: `sp_SetProduct` uses `SCOPE_IDENTITY()` instead of `@@IDENTITY` to avoid trigger-induced identity pollution.
4. **Structured Error Propagation**: `sp_SetProduct` validates inputs up front with `THROW` and re-raises unexpected errors in `BEGIN CATCH`.
5. **Server-Side Pagination**: `sp_GetProducts` uses standard `OFFSET ... FETCH NEXT` pagination rather than returning unbounded result sets.
6. **Temporal Auditing**: Critical catalog tables (`Products`, `Manufacturer`) use SQL Server system versioning for zero-trigger historical tracking.

### Known Gaps & Hardening Recommendations
- **Schema Evolution Alignment**: Scripts `SQLQuery3.sql`, `SQLQuery5.sql`, `SQLQuery7.sql`, and `SQLQuery8.sql` reference columns and tables not present in `SQLQuery1.sql` (`MeasurementUnit`, `ReleaseForm`, `Products.Name`, `Products.ReleaseFormId`, `Products.MeasurementUnitId`, `InventoryDetails.SupplierPrice`, `OrderDetails.DiscountId`). Consolidating these `CREATE`/`ALTER` statements into a single migration script ensures clean execution from scratch.
- **Numeric Sorting in `sp_GetProducts`**: The `CASE` expression in `ORDER BY` casts `Price`, `CategoryId`, and `ManufacturerId` to `NVARCHAR(50)`, which sorts them lexicographically (e.g., `'100'` before `'20'`). Splitting numeric and string `CASE` branches in `ORDER BY` will preserve numeric ordering.
- **Password Salting**: Adding a per-user cryptographic salt before `HASHBYTES('SHA2_512', ...)` protects against rainbow-table attacks.
- **Constraint Target Typo**: In `SQLQuery4.sql` (lines 67–69), `CK_Customer_LastName` is applied to `Employee` instead of `Customer`.
- **Test Data Isolation**: `SQLQuery4.sql` includes an intentionally failing `INSERT` into `InventoryDetails` (`Quantity = -1`) to test constraints; separating verification tests from schema migration scripts prevents batch failures during deployment.
