/*
===============================================================================
DDL Script: Create zepto_raw and zepto Table
===============================================================================
Script Purpose:
    This script creates zepto_raw and zepto table, dropping existing table 
	if they already exist.
	  Run this script to re-define the DDL structure of zepto_raw and zepto table
===============================================================================
*/ 
IF OBJECT_ID('zepto_raw', 'U') IS NOT NULL
	DROP TABLE zepto_raw;
GO

CREATE TABLE zepto_raw (
	category NVARCHAR(200),
	name NVARCHAR(200),
	mrp NVARCHAR(50),
	discount_percent NVARCHAR(50),
	available_quantity NVARCHAR(50),
	discount_selling_price NVARCHAR(50),
	weight_in_gms NVARCHAR(50),
	out_of_stock NVARCHAR(10),
	quantity NVARCHAR(50)
);


IF OBJECT_ID('zepto', 'U') IS NOT NULL
	DROP TABLE zepto;
GO

CREATE TABLE zepto (
	sku_id INT IDENTITY(1,1) PRIMARY KEY,
	category NVARCHAR(150),
	name NVARCHAR(200),
	mrp DECIMAL(10,2),
	discount_percent DECIMAL(5,2),
	available_quantity INT,
	discounted_selling_price DECIMAL(10,2),
	weight_in_gms INT,
	out_of_stock BIT,
	quantity INT
);
