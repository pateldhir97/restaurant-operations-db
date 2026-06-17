-- =============================================================
-- Query        : Customer Reach Analysis
-- Business Use : Calculates the minimum, maximum, and average
--                number of orders per customer. Profiles the
--                spread of customer engagement — useful for
--                segmenting occasional vs. repeat visitors and
--                setting loyalty program thresholds.
-- Tables Used  : orders
-- Techniques   : MIN, MAX, AVG, COUNT, Subquery, GROUP BY
-- Author       : Dhir Patel
-- =============================================================

SELECT
    customers_id,
    MIN(orders_count) AS min_orders,
    MAX(orders_count) AS max_orders,
    AVG(orders_count) AS avg_orders
FROM (
    SELECT
        customers_id,
        COUNT(*) AS orders_count
    FROM orders
    GROUP BY customers_id
) AS order_counts
GROUP BY customers_id;

-- =============================================================
-- Sample Output:
--
-- customers_id | min_orders | max_orders | avg_orders
-- -------------|------------|------------|------------
-- 1            | 1          | 1          | 1.0000
-- 2            | 1          | 1          | 1.0000
-- 3            | 1          | 1          | 1.0000
-- 4            | 1          | 1          | 1.0000
-- 5            | 1          | 1          | 1.0000
-- =============================================================
