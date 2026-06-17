-- =============================================================
-- Query        : Monthly Sales View
-- Business Use : Aggregates revenue by month — shows total
--                sales, number of orders, and average order
--                value. Core report for tracking revenue trends
--                and month-over-month performance.
-- Tables Used  : orders
-- Techniques   : SUM, COUNT, AVG, YEAR, MONTH, GROUP BY
-- Author       : Dhir Patel
-- =============================================================

SELECT
    YEAR(order_date)         AS year,
    MONTH(order_date)        AS month,
    SUM(bill_amount)         AS total_sales,
    COUNT(*)                 AS num_orders,
    AVG(bill_amount)         AS avg_order_value
FROM orders
GROUP BY year, month;

-- =============================================================
-- Sample Output:
--
-- year | month | total_sales | num_orders | avg_order_value
-- -----|-------|-------------|------------|----------------
-- 2024 | 3     | 536.82      | 5          | 107.364000
-- =============================================================
