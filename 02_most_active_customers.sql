-- =============================================================
-- Query        : Most Active Customers
-- Business Use : Ranks customers by total number of orders
--                placed. Used to identify high-value customers
--                for loyalty programs and targeted promotions.
-- Tables Used  : orders, customers, persons
-- Techniques   : COUNT, JOIN, GROUP BY, ORDER BY DESC
-- Author       : Dhir Patel
-- =============================================================

SELECT
    p.first_name,
    COUNT(o.id) AS order_count
FROM orders o
JOIN customers c ON o.customers_id = c.id
JOIN persons p   ON c.persons_id   = p.id
GROUP BY p.first_name
ORDER BY order_count DESC;

-- =============================================================
-- Sample Output:
--
-- first_name | order_count
-- -----------|------------
-- arvinder   | 1
-- simran     | 1
-- abhi       | 1
-- alex       | 1
-- jessica    | 1
-- =============================================================
