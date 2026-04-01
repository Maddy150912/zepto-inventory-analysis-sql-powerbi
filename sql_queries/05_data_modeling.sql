/*
===============================================================================
File: 05_data_modeling.sql
Project: Zepto Inventory Analysis
===============================================================================
Description:
    This script creates the final data model using a star schema design.
    It includes:
    - products (dimension)
    - dim_category (dimension)
    - product_category (bridge table)
    - fact_inventory (fact table)
===============================================================================
*/


-- ===============================
-- 1. PRODUCTS TABLE (DIMENSION)
-- ===============================

IF OBJECT_ID('products','U') IS NOT NULL
	DROP TABLE products;
GO

CREATE TABLE products (
	product_id INT PRIMARY KEY IDENTITY(1,1),
	name NVARCHAR(200),
	mrp DECIMAL(10,2),
	discounted_selling_price DECIMAL(10,2),
	discount_percent DECIMAL(5,2),
	weight_in_gms INT,
	initial_quantity INT,
	available_quantity INT,
	out_of_stock BIT
);

-- Insert unique products
INSERT INTO products (
	name, mrp, discounted_selling_price,
	discount_percent, weight_in_gms
)
SELECT DISTINCT 
	name, mrp, discounted_selling_price,
	discount_percent, weight_in_gms
FROM zepto;

-- Update quantity & stock info
UPDATE p
SET 
	p.initial_quantity = z.quantity,
	p.available_quantity = z.available_quantity,
	p.out_of_stock = z.out_of_stock
FROM products p
JOIN zepto z 
ON p.name = z.name
AND p.mrp = z.mrp
AND p.discount_percent = z.discount_percent
AND p.discounted_selling_price = z.discounted_selling_price
AND (p.weight_in_gms = z.weight_in_gms 
     OR (p.weight_in_gms IS NULL AND z.weight_in_gms IS NULL));


-- ===============================
-- 2. CATEGORY DIMENSION
-- ===============================

IF OBJECT_ID('dim_category', 'U') IS NOT NULL
	DROP TABLE dim_category;
GO

CREATE TABLE dim_category (
	category_id INT IDENTITY(1,1) PRIMARY KEY,
	category_name NVARCHAR(150)
);

INSERT INTO dim_category (category_name)
SELECT DISTINCT category
FROM zepto;


-- ===============================
-- 3. PRODUCT-CATEGORY BRIDGE TABLE
-- ===============================

IF OBJECT_ID('product_category','U') IS NOT NULL
	DROP TABLE product_category;
GO

CREATE TABLE product_category (
	product_id INT,
	category_id INT,
	FOREIGN KEY (product_id) REFERENCES products(product_id),
	FOREIGN KEY (category_id) REFERENCES dim_category(category_id)
);

INSERT INTO product_category (product_id, category_id)
SELECT 
	p.product_id,
	dc.category_id
FROM products p
JOIN zepto z
ON p.name = z.name
AND p.mrp = z.mrp
AND p.discount_percent = z.discount_percent
AND p.discounted_selling_price = z.discounted_selling_price
AND (p.weight_in_gms = z.weight_in_gms 
     OR (p.weight_in_gms IS NULL AND z.weight_in_gms IS NULL))
JOIN dim_category dc
ON z.category = dc.category_name;


-- ===============================
-- 4. FACT TABLE (INVENTORY)
-- ===============================

IF OBJECT_ID('fact_inventory', 'U') IS NOT NULL
	DROP TABLE fact_inventory;
GO

CREATE TABLE fact_inventory (
	product_id INT,
	category_id INT,
	mrp DECIMAL(10,2),
	discounted_selling_price DECIMAL(10,2),
	discounted_percent DECIMAL(5,2),  
	weight_in_gms INT,
	initial_quantity INT,
	available_quantity INT,
	stock_status NVARCHAR(50),
	FOREIGN KEY (product_id) REFERENCES products (product_id),
	FOREIGN KEY (category_id) REFERENCES dim_category (category_id)
);

INSERT INTO fact_inventory
SELECT 
	pc.product_id,
	pc.category_id,
	p.mrp,
	p.discounted_selling_price,
	p.discount_percent,  
	p.weight_in_gms,
	p.initial_quantity,
	p.available_quantity,
	CASE
		WHEN p.out_of_stock = 1 OR p.available_quantity = 0 THEN 'Out of Stock'
		ELSE 'In Stock'
	END
FROM product_category pc
JOIN products p
ON pc.product_id = p.product_id;