/*
===============================================================================
Stored Procedure: load_zepto_data
===============================================================================
Script Purpose:
    This stored procedure loads transformed data into the clean `zepto` table 
    from the staging table `zepto_raw`. It performs the following actions:
    - Truncates the `zepto` table before loading data to avoid duplicates.
    - Resets the identity seed so that `sku_id` starts from 1.
    - Transforms raw data during insert:
        * Converts monetary values from paisa to rupees.
        * Safely casts text values to appropriate numeric types using TRY_CAST.
        * Converts 'TRUE'/'FALSE' strings in `out_of_stock` to BIT (1/0).
    - Inserts the cleaned and normalized data into the `zepto` table.

Parameters:
    None.
    This stored procedure does not accept any parameters or return values.

Usage Example:
    EXEC dbo.load_zepto_data;

Notes:
    - Source data is assumed to already be present in `zepto_raw` 
      (e.g., loaded via BULK INSERT from CSV).
    - This procedure focuses on the transform + load phase of ETL.
===============================================================================
*/

IF OBJECT_ID('load_zepto_data', 'P') IS NOT NULL
    DROP PROCEDURE load_zepto_data;
GO

CREATE OR ALTER PROCEDURE load_zepto_data AS
BEGIN 
	SET NOCOUNT ON;

	BEGIN TRY
		-- Clear existing data
		TRUNCATE TABLE zepto;
		
		DBCC CHECKIDENT ('zepto', RESEED, 0);

		-- Transform and load from raw table
		INSERT INTO zepto (
			category, name, mrp, discount_percent,
			available_quantity, discounted_selling_price,
			weight_in_gms, out_of_stock, quantity 
		) 
		SELECT 
			category,
			name,
			TRY_CAST(mrp AS decimal(10,2)) /100.0 AS mrp,
			TRY_CAST(discount_percent AS decimal(5,2)),
			TRY_CAST(available_quantity AS INT),
			TRY_CAST(discount_selling_price AS decimal(10,2))/100.0 AS discounted_selling_price,
			TRY_CAST(weight_in_gms AS INT),
			CASE
				WHEN out_of_stock = 'TRUE' THEN 1 ELSE 0
			END AS out_of_stock,
			TRY_CAST(quantity AS INT)
		FROM zepto_raw;
		PRINT 'Data successfully loaded into zepto';
	END TRY
	BEGIN CATCH
		PRINT 'Error occurred while loading data: ' + ERROR_MESSAGE();
	END CATCH
END

