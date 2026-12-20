CREATE DATABASE ecommerce_analytics;

USE ecommerce_analytics;

-- 1.OVERALL PERFORMANCE
SELECT 
	ROUND(SUM(sales)) AS total_sales,
	ROUND(SUM(profit)) AS total_profit,
	COUNT(DISTINCT order_id) AS total_orders,
	SUM(quantity) AS unit_sold,
	AVG(`profit_margin(%)`) AS profit_margin
FROM sales;

-- 2.PERFORMANCE BY MONTH
SELECT
	DATE_FORMAT(order_date, '%Y-%m') AS month,
    SUM(sales) AS total_sales,
	SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM sales
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month;

-- 3.PERFORMANCE BY CATEGORY
SELECT
	category,
    SUM(sales) AS total_sales,
	SUM(profit) AS total_profit,
    AVG(`profit_margin(%)`) AS profit_margin,
    COUNT(DISTINCT order_id) AS total_orders
FROM sales
GROUP BY category
ORDER BY total_sales DESC;

-- 4.PERFORMANCE BY CATEGORY AND SUB-CATEGORY
SELECT
	category,
    `sub-category`,
    SUM(sales) AS total_sales,
	SUM(profit) AS total_profit,
    AVG(`profit_margin(%)`) AS profit_margin,
    COUNT(DISTINCT order_id) AS total_orders
FROM sales
GROUP BY category, `sub-category`
ORDER BY total_sales DESC;

-- 5.PERFORMANCE BY REGION
SELECT
	region,
    SUM(sales) AS total_sales,
	SUM(profit) AS total_profit,
    AVG(`profit_margin(%)`) AS profit_margin,
    COUNT(DISTINCT order_id) AS total_orders
FROM sales
GROUP BY region
ORDER BY total_sales DESC;

-- 6.TOP 10 PRODUCTS BY SALES
SELECT
	product_id,
    product_name,
    SUM(sales) AS total_sales,
    SUM(quantity) AS units_sold,
    COUNT(DISTINCT order_id) AS total_orders
FROM sales
GROUP BY product_id, product_name
ORDER BY total_sales DESC
LIMIT 10;

-- 7.LEAST 10 PROFITABLE PRODUCT
SELECT
	product_id,
    product_name,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    SUM(quantity) AS units_sold
FROM sales
GROUP BY product_id, product_name
ORDER BY total_profit ASC
LIMIT 10;

-- 8.PERFORMANCE BY SEGMENT
SELECT
	segment,
    SUM(sales) AS total_sales,
	SUM(profit) AS total_profit,
    AVG(`profit_margin(%)`) AS profit_margin,
    COUNT(DISTINCT order_id) AS total_orders
FROM sales
GROUP BY segment
ORDER BY total_sales DESC;

-- 9.DISCOUNT BY PROFITIBILITY
SELECT
	discount,
    SUM(sales) AS total_sales,
	SUM(profit) AS total_profit,
    AVG(profit) AS avg_profit,
    AVG(`profit_margin(%)`) AS profit_margin
FROM sales
GROUP BY discount
ORDER BY discount;

-- 10.AVG SHIPPING DAY BY SHIPPING MODE
SELECT
	ship_mode,
	AVG(shipping_days) as avg_shipping_day,
    SUM(quantity) AS units_sold,
    COUNT(DISTINCT order_id) AS total_orders
FROM sales
GROUP BY ship_mode
ORDER BY avg_shipping_day;