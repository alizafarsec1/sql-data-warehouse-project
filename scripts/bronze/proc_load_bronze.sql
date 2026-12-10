/*
===============================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
===============================================================================
Script Purpose:
    This stored procedure loads data into the 'bronze' schema from external CSV files.
    It performs the following actions:
    - Truncates the bronze tables before loading data.
    - Uses the `BULK INSERT` command to load data from csv Files to bronze tables.

Parameters:
    None.
      This stored procedure does not accept any parameters or return any values.

Usage Example:
    EXEC bronze.load_bronze;

Note:
    The BULK INSERT paths point to 'C:\sql\dwh_project\01_datasets\'.
    Change them to the folder where you saved the datasets.
===============================================================================
*/
--Creating The Stored Procedure For the "bronze_load" =====

CREATE OR ALTER PROCEDURE bronze.load_bronze 
AS
BEGIN
	DECLARE @start_time DATETIME, @end_time DATETIME;
	DECLARE @bronze_start_time DATETIME, @bronze_end_time DATETIME;

	BEGIN TRY
		SET @bronze_start_time = GETDATE();
		PRINT '==========================================================';
		PRINT 'Loading Bronze Layer';
		PRINT '==========================================================';

		PRINT '-----------------------------------------------------------';
		PRINT 'Loading CRM Table';
		PRINT '-----------------------------------------------------------';

		--Getting Data From "cust_info.csv" File ===
		SET @start_time = GETDATE();
		PRINT '>> Trancating Table: bronze.crm_cust_info';
		TRUNCATE TABLE bronze.crm_cust_info

		PRINT '>> Inserting Data Into: bronze.crm_cust_info';
		BULK INSERT bronze.crm_cust_info
		FROM 'C:\cde_batch_6\sql_with_baraa\sql-data-warehouse-project-main\01_datasets\source_crm\cust_info.csv'
		WITH (
			FIRSTROW = 2 ,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT 'Load Duration: ' +CAST(DATEDIFF(SECOND, @start_time, @end_time ) AS VARCHAR) + ' secounds';
		PRINT '>> ------------';


		--Getting Data From "prd_info.csv" File ===
		SET @start_time = GETDATE();
		PRINT '>> Trancating Table: bronze.crm_prd_info';
		TRUNCATE TABLE bronze.crm_prd_info

		PRINT '>> Inserting Data Into: bronze.crm_prd_info';
		BULK INSERT bronze.crm_prd_info
		FROM 'C:\cde_batch_6\sql_with_baraa\sql-data-warehouse-project-main\01_datasets\source_crm\prd_info.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT 'Loading Duration: ' +CAST(DATEDIFF(SECOND, @start_time, @end_time ) AS VARCHAR) + ' secounds';
		PRINT '>> ------------';

		--Getting Data From "sales_details.csv" File ===
		SET @start_time = GETDATE();
		PRINT '>> Trancating Table: bronze.crm_sales_details';
		TRUNCATE TABLE bronze.crm_sales_details

		PRINT '>> Inserting Data Into: bronze.crm_sales_details';
		BULK INSERT bronze.crm_sales_details
		FROM 'C:\cde_batch_6\sql_with_baraa\sql-data-warehouse-project-main\01_datasets\source_crm\sales_details.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE()
		PRINT 'Loading Duration: ' +CAST(DATEDIFF(SECOND, @start_time, @end_time ) AS VARCHAR) + ' secounds';
		PRINT '>> ------------';



		--Another Source folder ======
		PRINT '-----------------------------------------------------------';
		PRINT 'Loading ERP Table';
		PRINT '-----------------------------------------------------------';

		--Getting Data From "CUST_AZ12.csv" File ===
		SET @start_time = GETDATE();
		PRINT '>> Trancating Table: bronze.erp_cust_az12';
		TRUNCATE TABLE bronze.erp_cust_az12
		PRINT '>> Inserting Data Into: bronze.erp_cust_az12';
		BULK INSERT bronze.erp_cust_az12
		FROM 'C:\cde_batch_6\sql_with_baraa\sql-data-warehouse-project-main\01_datasets\source_erp\CUST_AZ12.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT 'Loading Duration: ' +CAST(DATEDIFF(SECOND, @start_time, @end_time ) AS VARCHAR) + ' secounds';
		PRINT '>> ------------';


		--Getting Data From "LOC_A101.csv" File ===
		SET @start_time = GETDATE();
		PRINT '>> Trancating Table: bronze.erp_loc_a101';
		TRUNCATE TABLE bronze.erp_loc_a101

		PRINT '>> Inserting Data Into: bronze.erp_loc_a101';
		BULK INSERT bronze.erp_loc_a101
		FROM 'C:\cde_batch_6\sql_with_baraa\sql-data-warehouse-project-main\01_datasets\source_erp\LOC_A101.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT 'Loading Duration: ' +CAST(DATEDIFF(SECOND, @start_time, @end_time ) AS VARCHAR) + ' secounds';
		PRINT '>> ------------';



		--Getting Data From "PX_CAT_G1V2.csv" File ===
		SET @start_time = GETDATE();
		PRINT '>> Trancating Table: bronze.erp_px_cat_g1v2';
		TRUNCATE TABLE bronze.erp_px_cat_g1v2
		PRINT '>> Inserting Data Into: bronze.erp_px_cat_g1v2';
		BULK INSERT bronze.erp_px_cat_g1v2
		FROM 'C:\cde_batch_6\sql_with_baraa\sql-data-warehouse-project-main\01_datasets\source_erp\PX_CAT_G1V2.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT 'Loading Duration: ' +CAST(DATEDIFF(SECOND, @start_time, @end_time ) AS VARCHAR) + ' secounds';
		PRINT '>> ------------';

		
		SET @bronze_end_time = GETDATE();
		PRINT '>> ========================';
		PRINT 'BRONZE Layer Loading Duration.....';
		PRINT '  -Total Load Duration ' + CAST(DATEDIFF(SECOND, @bronze_start_time, @bronze_end_time ) AS VARCHAR) + ' secounds';
		PRINT '>> ------------';

	END TRY
	BEGIN CATCH
		PRINT '==========================================================='
		PRINT 'ERROR OCCURED DURING LOADING BRONZE LAYER';
		PRINT 'ERROR Message' + ERROR_MESSAGE();
		PRINT 'ERROR Message' + CAST(ERROR_NUMBER() AS VARCHAR);
		PRINT 'ERROR Message' + CAST(ERROR_STATE() AS VARCHAR);
		PRINT '==========================================================='
	END CATCH

END

EXEC bronze.load_bronze;
