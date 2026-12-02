-- Create database (already created, for reference)
CREATE DATABASE retail_db;
USE retail_db;

-- Basic check: total row count
SELECT COUNT(*) FROM sales;

-- Country-wise revenue
SELECT country, ROUND(SUM(total_price),2) AS revenue
FROM sales
GROUP BY country
ORDER BY revenue DESC;

-- Top 10 best-selling products
SELECT description, SUM(quantity) AS total_sold
FROM sales
GROUP BY description
ORDER BY total_sold DESC
LIMIT 10;

-- Monthly revenue trend
SELECT DATE_FORMAT(invoice_date, '%Y-%m') AS month, ROUND(SUM(total_price),2) AS revenue
FROM sales
GROUP BY month
ORDER BY month;

-- Unique customers count
SELECT COUNT(DISTINCT customer_id) AS unique_customers
FROM sales;