
-- ==========================================
-- Project: Retail Sales Analysis
-- File: Data Quality Checks
-- Database: retail_sales_project
-- ==========================================


-- 1. Check total rows in all tables

SELECT
    'customers' AS table_name,
    COUNT(*) AS total_rows
FROM customers

UNION ALL

SELECT 'products', COUNT(*) FROM products

UNION ALL

SELECT 'orders', COUNT(*) FROM orders

UNION ALL

SELECT 'order_items', COUNT(*) FROM order_items

UNION ALL

SELECT 'payments', COUNT(*) FROM payments;


-- 2. Check order amount mismatches

SELECT
    o.order_id,
    o.total_amount AS order_amount,
    SUM(oi.quantity * oi.unit_price) AS calculated_amount

FROM orders AS o

INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id

GROUP BY
    o.order_id,
    o.total_amount

HAVING
    o.total_amount <> SUM(oi.quantity * oi.unit_price);
