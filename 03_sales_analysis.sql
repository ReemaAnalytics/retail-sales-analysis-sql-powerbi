
-- ==========================================
-- Project: Retail Sales Analysis
-- File: Sales Analysis
-- Database: retail_sales_project
-- ==========================================


-- 1. Product-wise Sales, Cost and Profit

SELECT
    p.product_name,

    SUM(oi.quantity) AS total_quantity,

    SUM(oi.quantity * oi.unit_price) AS total_sales,

    SUM(oi.quantity * p.cost) AS total_cost,

    SUM(
        oi.quantity * (oi.unit_price - p.cost)
    ) AS total_profit

FROM products AS p

INNER JOIN order_items AS oi
    ON p.product_id = oi.product_id

GROUP BY
    p.product_id,
    p.product_name

ORDER BY total_sales DESC;


-- 2. Top Selling Product

SELECT
    p.product_name,

    SUM(oi.quantity * oi.unit_price) AS total_sales

FROM products AS p

INNER JOIN order_items AS oi
    ON p.product_id = oi.product_id

GROUP BY
    p.product_id,
    p.product_name

ORDER BY total_sales DESC

LIMIT 1;


-- 3. Overall Business Performance

SELECT
    SUM(oi.quantity * oi.unit_price) AS total_sales,

    SUM(oi.quantity * p.cost) AS total_cost,

    SUM(
        oi.quantity * (oi.unit_price - p.cost)
    ) AS total_profit

FROM products AS p

INNER JOIN order_items AS oi
    ON p.product_id = oi.product_id;
