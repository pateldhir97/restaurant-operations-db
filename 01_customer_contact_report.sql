-- =============================================================
-- Query        : Customer Contact Report
-- Business Use : Generates a full contact list of all customers
--                with their names, phone numbers, and emails.
--                Used for marketing outreach and reservation
--                follow-ups.
-- Tables Used  : customers, persons
-- Techniques   : JOIN
-- Author       : Dhir Patel
-- =============================================================

SELECT
    p.first_name,
    c.phone_number,
    c.email
FROM customers c
JOIN persons p ON c.persons_id = p.id;

-- =============================================================
-- Sample Output:
--
-- first_name | phone_number | email
-- -----------|--------------|----------------------------
-- arvinder   | 4392352356   | arvinder.shahi@gmail.com
-- simran     | 8764587436   | simran.kaur@gmail.com
-- abhi       | 3765468920   | abhi.rajput57@gmail.com
-- alex       | 4569382394   | alex_wilson54@yahoo.com
-- jessica    | 7887836482   | NULL
-- =============================================================
