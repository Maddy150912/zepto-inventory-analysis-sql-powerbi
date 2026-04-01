/*
===============================================================================
File: 06_analysis_queries.sql
Project: Zepto Inventory Analysis
===============================================================================
Description:
    This script contains ad-hoc SQL queries used for business analysis and insights.
    These queries demonstrate SQL skills including joins, aggregations,
    window functions, and real-world business problem solving.

Author: Your Name
===============================================================================
*/


-- 1. Total number of products in each category
SELECT 
	dc.category_name,
	COUNT(pc.product_id) AS products_count
FROM product_category pc
JOIN dim_category dc
ON pc.category_id = dc.category_id
GROUP BY dc.category_name
ORDER BY products_count DESC;


-- 2. Top 5 categories with highest number of products
-- Approach 1: Using DENSE_RANK (may return more than 5 rows if ties exist)
SELECT 
	category_name,
	product_cnt
FROM (
	SELECT 
		dc.category_name,
		COUNT(pc.product_id) AS product_cnt,
		DENSE_RANK() OVER(ORDER BY COUNT(pc.product_id) DESC) AS rnk
	FROM product_category pc
	JOIN dim_category dc
	ON pc.category_id = dc.category_id
	GROUP BY dc.category_name
) t
WHERE rnk <= 5;

-- Approach 2: Using TOP 5 (recommended for exact 5 results)
SELECT TOP 5
	dc.category_name,
	COUNT(pc.product_id) AS product_cnt
FROM product_category pc
JOIN dim_category dc
ON pc.category_id = dc.category_id
GROUP BY dc.category_name
ORDER BY product_cnt DESC;


-- 3. Count of products that are Out of Stock
SELECT
	COUNT(product_id) AS out_of_stock_count
FROM fact_inventory
WHERE stock_status = 'Out of Stock';


-- 4. Average MRP for each category
SELECT
	dc.category_name,
	CAST(AVG(fi.mrp) AS DECIMAL(10,2)) AS avg_mrp
FROM fact_inventory fi
JOIN dim_category dc
ON fi.category_id = dc.category_id
GROUP BY dc.category_name;


-- 5. Top 10 most expensive products with category
SELECT TOP 10
	p.name,
	dc.category_name,
	fi.mrp
FROM fact_inventory fi
JOIN dim_category dc
ON dc.category_id = fi.category_id
JOIN products p
ON fi.product_id = p.product_id
ORDER BY fi.mrp DESC;


-- 6. Categories where average discount is greater than overall average discount
SELECT
	dc.category_name,
	AVG(fi.discounted_percent) AS avg_discount
FROM fact_inventory fi
JOIN dim_category dc
ON fi.category_id = dc.category_id
GROUP BY dc.category_name
HAVING AVG(fi.discounted_percent) > (
	SELECT AVG(discounted_percent) FROM fact_inventory
);


-- 7. Number of products where discounted price is less than 50% of MRP
SELECT
	COUNT(*) AS no_of_products
FROM fact_inventory
WHERE discounted_selling_price < 0.5 * mrp;


-- 8. Find products that belong to multiple categories
SELECT
	p.product_id,
	p.name
FROM products p
JOIN ( 
	SELECT product_id, COUNT(*) AS cnt 
	FROM product_category
	GROUP BY product_id
	HAVING COUNT(*) > 1
) AS t
ON p.product_id = t.product_id;


-- 9. Find category with highest total inventory (available_quantity)
SELECT 
	dc.category_id, 
	dc.category_name, 
	t.total_category_inventory 
FROM dim_category dc
JOIN (
	SELECT
		category_id,
		SUM(available_quantity) AS total_category_inventory,
		DENSE_RANK() OVER(ORDER BY SUM(available_quantity) DESC) AS rnk
	FROM fact_inventory
	GROUP BY category_id
) t
ON dc.category_id = t.category_id
WHERE t.rnk = 1;


-- 10. Rank products based on MRP within each category
SELECT
	dc.category_id,
	dc.category_name,
	p.name,
	fi.mrp,
	RANK() OVER(
		PARTITION BY dc.category_id
		ORDER BY fi.mrp DESC
	) AS product_rank
FROM fact_inventory fi
JOIN products p
	ON fi.product_id = p.product_id
JOIN dim_category dc
	ON fi.category_id = dc.category_id;