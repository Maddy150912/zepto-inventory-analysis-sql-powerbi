/*
===============================================================================
File: 04_data_quality_checks.sql
Project: Zepto Inventory Analysis
===============================================================================
Description:
    This script performs data quality checks and basic cleaning on the zepto table.
    It helps identify data inconsistencies, invalid values, and ensures data integrity
    before data modeling.

===============================================================================
*/


-- ===============================
-- 1. NULL VALUE CHECK
-- ===============================
-- Identify rows with missing values

SELECT *
FROM zepto
WHERE category IS NULL
OR name IS NULL
OR mrp IS NULL
OR discount_percent IS NULL
OR available_quantity IS NULL
OR discounted_selling_price IS NULL
OR weight_in_gms IS NULL
OR out_of_stock IS NULL
OR quantity IS NULL;


-- ===============================
-- 2. INVALID PRICE CHECK
-- ===============================
-- Find records where price is zero

SELECT *
FROM zepto
WHERE mrp = 0 OR discounted_selling_price = 0;

-- Cleaning Step: Remove invalid price records
DELETE FROM zepto
WHERE mrp = 0 OR discounted_selling_price = 0;


-- ===============================
-- 3. DUPLICATE CHECK
-- ===============================
-- Check for duplicate SKU IDs

SELECT sku_id, COUNT(*) 
FROM zepto 
GROUP BY sku_id 
HAVING COUNT(*) > 1;


-- ===============================
-- 4. DISCOUNT VALIDATION
-- ===============================
-- Check for invalid discount values

SELECT *
FROM zepto 
WHERE discount_percent < 0 OR discount_percent > 100;


-- ===============================
-- 5. NEGATIVE QUANTITY CHECK
-- ===============================

SELECT *
FROM zepto 
WHERE available_quantity < 0 OR quantity < 0;


-- ===============================
-- 6. PRICE CONSISTENCY CHECK
-- ===============================
-- Discounted price should not exceed MRP

SELECT *
FROM zepto 
WHERE discounted_selling_price > mrp;


-- ===============================
-- 7. STOCK CONSISTENCY CHECK
-- ===============================
-- Out of stock but quantity still available

SELECT *
FROM zepto 
WHERE out_of_stock = 1 AND available_quantity > 0;


-- ===============================
-- 8. TEXT CLEANING CHECK
-- ===============================
-- Detect leading/trailing spaces in product names

SELECT name
FROM zepto
GROUP BY name
HAVING LEN(TRIM(name)) != LEN(name);


-- ===============================
-- 9. INVALID WEIGHT CHECK
-- ===============================

SELECT *
FROM zepto
WHERE weight_in_gms <= 0;


-- ===============================
-- 10. CATEGORY DISTRIBUTION CHECK
-- ===============================
-- Understand category spread

SELECT category, COUNT(name) AS product_count
FROM zepto
GROUP BY category
ORDER BY product_count DESC;