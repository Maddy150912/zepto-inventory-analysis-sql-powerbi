/*
===============================================================================
Stored Procedure: Load in zepto_raw (Source -> zepto_raw)
===============================================================================
Script Purpose:
    This stored procedure loads data into the zepto_raw from external CSV files. 
    It performs the following actions:
    - Truncates the zepto_raw table before loading data.
    - Uses the `BULK INSERT` command to load data from csv Files to zepto_raw table.

Parameters:
    None. 
	  This stored procedure does not accept any parameters or return any values.

Usage Example:
    EXEC load_data;
===============================================================================
*/
CREATE OR ALTER PROCEDURE load_data AS
BEGIN
    DECLARE @start_time DATETIME, @end_time DATETIME
    BEGIN TRY
        SET @start_time = GETDATE();
        PRINT '==============================================';
        PRINT '>>> Truncating Table: zepto_raw';
        PRINT '==============================================';
        TRUNCATE TABLE zepto_raw;

        PRINT '==============================================';
        PRINT '>>> Inserting Data Into: zepto_raw';
        PRINT '==============================================';
        BULK INSERT zepto_raw
        FROM 'your_file_path_here.csv' -- NOTE: Update file path before running
        WITH (
	        FIRSTROW = 2,
	        FIELDTERMINATOR = ',',
	        FORMAT = 'CSV',
	        TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '==============================================';
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '==============================================';
    END TRY
    BEGIN CATCH
		PRINT '==============================================';
		PRINT 'ERROR OCCURED DURING LOADING INTO zepto_raw';
		PRINT 'Error Message' + ERROR_MESSAGE();
		PRINT 'Error Number' + CAST (ERROR_NUMBER() AS NVARCHAR);
		PRINT 'Error State' + CAST (ERROR_STATE() AS NVARCHAR);
		PRINT '==============================================';
    END CATCH

END