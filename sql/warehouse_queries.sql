-- =========================================
-- DATA WAREHOUSE ANALYTICAL QUERIES
-- Database: fleximart_dw
-- =========================================

-- Query 1: Monthly Sales Report (2024)
-- Shows total orders and revenue per month

SELECT 
    d.month_name,
    d.month,
    COUNT(f.sale_key) AS total_orders,
    SUM(f.total_amount) AS total_revenue
FROM fact_sales f
JOIN dim_date d ON f.date_key = d.date_key
WHERE d.year = 2024
GROUP BY d.month_name, d.month
ORDER BY d.month;


-- Query 2: Top 5 Products by Revenue

SELECT 
    p.product_name,
    p.category,
    SUM(f.total_amount) AS total_revenue
FROM fact_sales f
JOIN dim_product p ON f.product_key = p.product_key
GROUP BY p.product_name, p.category
ORDER BY total_revenue DESC
LIMIT 5;


-- Query 3: City-wise Sales Revenue

SELECT 
    c.city,
    SUM(f.total_amount) AS total_revenue
FROM fact_sales f
JOIN dim_customer c ON f.customer_key = c.customer_key
GROUP BY c.city
ORDER BY total_revenue DESC;


-- Query 4: Weekend vs Weekday Sales Comparison

SELECT 
    d.is_weekend,
    COUNT(f.sale_key) AS total_orders,
    SUM(f.total_amount) AS total_revenue
FROM fact_sales f
JOIN dim_date d ON f.date_key = d.date_key
GROUP BY d.is_weekend;


-- Query 5: Category-wise Revenue Analysis

SELECT 
    p.category,
    COUNT(DISTINCT p.product_key) AS total_products,
    SUM(f.total_amount) AS total_revenue
FROM fact_sales f
JOIN dim_product p ON f.product_key = p.product_key
GROUP BY p.category
ORDER BY total_revenue DESC;
