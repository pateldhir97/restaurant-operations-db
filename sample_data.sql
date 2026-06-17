-- =============================================================
-- Project  : Curry Heaven Restaurant Operations Database
-- File     : sample_data.sql
-- Author   : Dhir Patel
-- Description:
--   Sample INSERT statements for all 12 tables.
--   Data matches the original database records used during
--   development and query testing.
-- =============================================================

USE curry_heaven;

-- -------------------------------------------------------------
-- persons
-- -------------------------------------------------------------
INSERT INTO persons (id, first_name, last_name, organisation_name) VALUES
(1,  'arvinder', 'shahi',    NULL),
(2,  'dhir',     'patel',    'Dp suppliers ltd'),
(3,  'anotoine', 'mahirwe',  NULL),
(4,  'harsh',    'patel',    NULL),
(5,  'simran',   'kaur',     NULL),
(6,  'abhi',     'rajput',   NULL),
(7,  'jimmy',    'rogers',   'Costco wholesale'),
(8,  'dhruv',    'patel',    NULL),
(9,  'james',    'robinson', NULL),
(10, 'alex',     'wilson',   NULL),
(11, 'ryan',     'andrew',   'Food Basics'),
(12, 'kelly',    'g16',      'Freshco'),
(13, 'jessica',  NULL,       NULL),
(14, 'carlo',    'bradman',  NULL),
(15, 'john',     'snow',     'GOT ltd');

-- -------------------------------------------------------------
-- customers
-- -------------------------------------------------------------
INSERT INTO customers (id, persons_id, phone_number, email) VALUES
(1, 1,  '4392352356', 'arvinder.shahi@gmail.com'),
(2, 5,  '8764587436', 'simran.kaur@gmail.com'),
(3, 6,  '3765468920', 'abhi.rajput57@gmail.com'),
(4, 10, '4569382394', 'alex_wilson54@yahoo.com'),
(5, 13, '7887836482', NULL);

-- -------------------------------------------------------------
-- employees
-- -------------------------------------------------------------
INSERT INTO employees (id, persons_id, postion, hire_date, birth_date, employes_address) VALUES
(1, 3,  'Manager',        '2024-05-01', '1992-04-04', '123 Portsmouth Ave., Kingston'),
(2, 4,  'Server',         '2024-05-01', '2002-11-10', '420 Elliot Ave, Kingston'),
(3, 8,  'Chef',           '2024-05-01', '1998-12-24', '288 Division st, Kingston'),
(4, 9,  'Server',         '2024-05-10', '2000-07-14', '224 Johnson st, Kingston'),
(5, 14, 'Assistant chef', '2024-05-15', '2000-08-08', '3362 Mc even drive, Kingston');

-- -------------------------------------------------------------
-- suppliers
-- -------------------------------------------------------------
INSERT INTO suppliers (id, persons_id, contact_number, email, suppliers_address) VALUES
(1, 2,  '4376626802', 'dhir.patel@dpsupplt.ca',   '297 Helen st, Kingston'),
(2, 7,  '7685738954', 'jimmy.rogers@costco.ca',   '1015 Centennial Dr, Kingston'),
(3, 11, '2374837473', 'ryan.andrew@foodbasics.ca', '1225 Princess St, Kingston'),
(4, 12, '7437643767', 'kelly_g16@freshco.ca',     '2327 Princess St, Kingston'),
(5, 15, '4736764387', 'john.snow@gotltd.ca',      '2365 Bath rd, Kingston');

-- -------------------------------------------------------------
-- tables
-- -------------------------------------------------------------
INSERT INTO tables (id, table_number, capacity) VALUES
(1, 1, 4),
(2, 2, 4),
(3, 3, 6),
(4, 4, 12),
(5, 5, 8),
(6, 6, 8),
(7, 7, 12),
(8, 8, 6);

-- -------------------------------------------------------------
-- reservations
-- -------------------------------------------------------------
INSERT INTO reservations (id, tables_id, customers_id, customers_persons_id, date_time, number_of_guests) VALUES
(1, 3, 1, 1,  '2024-03-25 14:00:00', 6),
(2, 2, 2, 5,  '2024-03-25 20:00:00', 2),
(3, 1, 3, 6,  '2024-03-26 12:40:00', 1),
(4, 6, 4, 10, '2024-03-26 21:30:00', 7),
(5, 7, 5, 13, '2024-03-27 15:25:00', 12);

-- -------------------------------------------------------------
-- menu_items
-- -------------------------------------------------------------
INSERT INTO menu_items (id, price, description, category) VALUES
(1, 14.99, 'Butter Chicken',    'Main course'),
(2, 14.99, 'Paneer Tikka Masala','Main course'),
(3,  2.00, 'Butter Naan',       'Bread'),
(4,  7.00, 'Rice',              'Rice'),
(5, 10.00, 'Dal',               'Main course'),
(6,  2.00, 'Water Bottle',      'Beverages'),
(7,  5.00, 'Cold Drinks',       'Beverages');

-- -------------------------------------------------------------
-- orders
-- -------------------------------------------------------------
INSERT INTO orders (id, customers_id, customers_persons_id, order_date, bill_amount) VALUES
(1, 1, 1,  '2024-03-25 14:15:00', 78.97),
(2, 2, 5,  '2024-03-25 20:12:00', 35.98),
(3, 3, 6,  '2024-03-26 12:45:00', 23.99),
(4, 4, 10, '2024-03-26 21:45:00', 148.96),
(5, 5, 13, '2024-03-27 15:34:00', 248.92);

-- -------------------------------------------------------------
-- orders_details
-- -------------------------------------------------------------
INSERT INTO orders_details (orders_id, orders_customers_id, orders_customers_persons_id, quantity, menu_items_id) VALUES
(1, 1, 1, '1', 1),
(1, 1, 1, '2', 2),
(1, 1, 1, '5', 3),
(1, 1, 1, '2', 4),
(1, 1, 1, '1', 5),
(2, 2, 5, '2', 2),
(2, 2, 5, '2', 3),
(2, 2, 5, '1', 6),
(3, 3, 6, '1', 1),
(3, 3, 6, '2', 3),
(3, 3, 6, '1', 7),
(4, 4, 10, '2', 1),
(4, 4, 10, '2', 2),
(4, 4, 10, '10', 3),
(4, 4, 10, '2', 4);

-- -------------------------------------------------------------
-- products
-- -------------------------------------------------------------
INSERT INTO products (id, product_name, description) VALUES
(1,  'Tomatoes',        'Roma'),
(2,  'Onions',          'Red'),
(3,  'Milk',            NULL),
(4,  'Cream',           NULL),
(5,  'Cilantro',        NULL),
(6,  'Chilly powder',   NULL),
(7,  'Turmeric powder', NULL),
(8,  'Garlic',          'White'),
(9,  'Ginger',          NULL),
(10, 'Cinnamon',        NULL);

-- -------------------------------------------------------------
-- inventory_items
-- -------------------------------------------------------------
INSERT INTO inventory_items (suppliers_id, suppliers_persons_id, products_id, quantity) VALUES
(1, 2, 1, '4'),
(1, 2, 2, '8'),
(1, 2, 8, '6'),
(1, 2, 9, '10'),
(2, 7, 6, '15'),
(2, 7, 7, '5'),
(2, 7, 10, '3'),
(3, 11, 3, '7'),
(3, 11, 4, '18'),
(3, 11, 5, '17'),
(4, 12, 2, '24'),
(4, 12, 8, '6'),
(5, 15, 1, '5'),
(5, 15, 7, '7'),
(5, 15, 10, '8');

-- -------------------------------------------------------------
-- reviews
-- -------------------------------------------------------------
INSERT INTO reviews (customers_id, customers_persons_id, comments, rating) VALUES
(1, 1,  'Awesome food', 5),
(2, 5,  'Loved it',     5),
(3, 6,  'Good',         3),
(4, 10, 'excellent',    4),
(5, 13, 'fine',         2);

-- -------------------------------------------------------------
-- employee_schedules
-- -------------------------------------------------------------
INSERT INTO employee_schedules (employees_id, employees_persons_id, start_time, end_time) VALUES
(1, 3,  '2024-03-25 11:00:00', '2024-03-25 20:00:00'),
(2, 4,  '2024-03-25 09:00:00', '2024-03-25 17:00:00'),
(3, 8,  '2024-03-25 11:00:00', '2024-03-25 23:00:00'),
(5, 14, '2024-03-25 09:00:00', '2024-03-25 17:00:00'),
(1, 3,  '2024-03-26 11:00:00', '2024-03-26 23:00:00'),
(2, 4,  '2024-03-26 09:00:00', '2024-03-26 17:00:00'),
(3, 8,  '2024-03-26 11:00:00', '2024-03-26 17:00:00'),
(4, 9,  '2024-03-26 17:00:00', '2024-03-26 23:00:00'),
(5, 14, '2024-03-26 09:00:00', '2024-03-26 21:00:00'),
(1, 3,  '2024-03-27 11:00:00', '2024-03-27 23:00:00'),
(3, 8,  '2024-03-27 11:00:00', '2024-03-27 23:00:00'),
(4, 9,  '2024-03-27 12:00:00', '2024-03-27 23:00:00'),
(5, 14, '2024-03-27 09:00:00', '2024-03-27 21:00:00');
