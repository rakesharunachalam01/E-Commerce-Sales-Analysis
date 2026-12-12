SHOW DATABASES;
USE ecommerce_db;
SHOW TABLES;
SELECT * FROM ecommerce;

-- Total Revenue
SELECT SUM(revenue) AS total_revenue
FROM ecommerce
WHERE order_status = 'Completed';

-- Total Profit
SELECT SUM(profit) AS total_profit
FROM ecommerce
WHERE order_status = 'Completed';

-- Total Orders
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM ecommerce;

-- Total Customers
SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM ecommerce;

-- Highest Revenue Generating Products
SELECT product_name,
SUM(revenue) AS total_revenue
FROM ecommerce
WHERE order_status = 'Completed'
GROUP BY product_name
ORDER BY total_revenue DESC
LIMIT 1;

-- Highest Revenue Generating category
SELECT category,
SUM(revenue) AS total_revenue
FROM ecommerce
WHERE order_status = 'Completed'
GROUP BY category
ORDER BY total_revenue DESC
LIMIT 1;

-- Top 10 Products By Revenue
SELECT product_name,
SUM(revenue) AS total_revenue
FROM ecommerce
WHERE order_status = 'Completed'
GROUP BY product_name
ORDER BY total_revenue DESC
LIMIT 10;

-- Region Wise Revenue and Profit
SELECT region,
SUM(revenue) AS total_revenue,
SUM(profit) AS total_profit
FROM ecommerce
WHERE order_status = 'Completed'
GROUP BY region
ORDER BY total_revenue DESC;

-- Monthly Salkes Analysis
SELECT
DATE_FORMAT(STR_TO_DATE(order_date, '%d-%m-%Y'), '%Y-%m') AS month,
SUM(revenue) AS total_revenue
FROM ecommerce
WHERE order_status = 'Completed'
GROUP BY month
ORDER BY month;

-- Order Status Analysis
SELECT order_status,
COUNT(DISTINCT order_id) AS total_orders
FROM ecommerce
GROUP BY order_status
ORDER BY total_orders DESC;