-- =============================================================
-- Query        : Employee Shift Coverage
-- Business Use : Reports total staff hours covered per day
--                across all shifts. Used by management to audit
--                scheduling efficiency and flag understaffed
--                days before they become operational issues.
-- Tables Used  : employee_schedules
-- Techniques   : SUM, TIMESTAMPDIFF, DATE, GROUP BY
-- Author       : Dhir Patel
-- =============================================================

SELECT
    DATE(start_time)                                    AS shift_date,
    SUM(TIMESTAMPDIFF(HOUR, start_time, end_time))      AS total_hours_covered
FROM employee_schedules
GROUP BY shift_date;

-- =============================================================
-- Sample Output:
--
-- shift_date  | total_hours_covered
-- ------------|--------------------
-- 2024-03-25  | 37
-- 2024-03-26  | 44
-- 2024-03-27  | 47
-- =============================================================
