
-- ==========================================
-- Project: Retail Sales Analysis
-- File: Payment Analysis
-- Database: retail_sales_project
-- ==========================================

-- 1. Payment Status Analysis
SELECT
    payment_status,
    COUNT(*) AS total_transactions,
    SUM(payment_amount) AS total_amount
FROM payments
GROUP BY payment_status
ORDER BY total_amount DESC;


-- 2. Payment Method Analysis
SELECT
    payment_method,
    COUNT(*) AS total_transactions,
    SUM(payment_amount) AS total_amount
FROM payments
GROUP BY payment_method
ORDER BY total_amount DESC;


-- 3. Payment Success Rate
SELECT
    COUNT(*) AS total_payments,

    COUNT(*) FILTER (
        WHERE payment_status = 'Paid'
    ) AS successful_payments,

    ROUND(
        COUNT(*) FILTER (
            WHERE payment_status = 'Paid'
        ) * 100.0
        / NULLIF(COUNT(*), 0),
        2
    ) AS success_rate
FROM payments;
