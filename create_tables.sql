-- =============================================================
-- Project  : Curry Heaven Restaurant Operations Database
-- File     : create_tables.sql
-- Author   : Dhir Patel
-- Database : MySQL
-- Description:
--   Full schema for a restaurant operations database covering
--   customers, reservations, orders, menu items, inventory,
--   suppliers, employee scheduling, and customer feedback.
--   12 tables, fully normalized to 3NF with FK constraints.
-- =============================================================

CREATE DATABASE IF NOT EXISTS curry_heaven;
USE curry_heaven;

-- -------------------------------------------------------------
-- persons
-- Central identity table shared by customers, employees,
-- and suppliers to avoid data duplication.
-- -------------------------------------------------------------
CREATE TABLE persons (
    id                INT           NOT NULL AUTO_INCREMENT,
    first_name        VARCHAR(45)   NOT NULL,
    last_name         VARCHAR(45)   NOT NULL,
    organisation_name VARCHAR(45)   DEFAULT NULL,
    PRIMARY KEY (id)
);

-- -------------------------------------------------------------
-- customers
-- Customers linked to the persons table.
-- -------------------------------------------------------------
CREATE TABLE customers (
    id           INT           NOT NULL AUTO_INCREMENT,
    persons_id   INT           NOT NULL,
    phone_number VARCHAR(10)   DEFAULT NULL,
    email        VARCHAR(45)   DEFAULT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (persons_id) REFERENCES persons (id)
);

-- -------------------------------------------------------------
-- employees
-- Staff records linked to persons.
-- -------------------------------------------------------------
CREATE TABLE employees (
    id                INT           NOT NULL AUTO_INCREMENT,
    persons_id        INT           NOT NULL,
    postion           VARCHAR(45)   DEFAULT NULL,
    hire_date         DATE          DEFAULT NULL,
    birth_date        DATE          DEFAULT NULL,
    employes_address  VARCHAR(45)   DEFAULT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (persons_id) REFERENCES persons (id)
);

-- -------------------------------------------------------------
-- suppliers
-- Vendor records linked to persons.
-- -------------------------------------------------------------
CREATE TABLE suppliers (
    id                 INT           NOT NULL AUTO_INCREMENT,
    persons_id         INT           NOT NULL,
    contact_number     VARCHAR(10)   DEFAULT NULL,
    email              VARCHAR(45)   DEFAULT NULL,
    suppliers_address  VARCHAR(45)   DEFAULT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (persons_id) REFERENCES persons (id)
);

-- -------------------------------------------------------------
-- tables
-- Physical dining tables in the restaurant.
-- -------------------------------------------------------------
CREATE TABLE tables (
    id           INT  NOT NULL AUTO_INCREMENT,
    table_number INT  DEFAULT NULL,
    capacity     INT  DEFAULT NULL,
    PRIMARY KEY (id)
);

-- -------------------------------------------------------------
-- reservations
-- Booking records linking customers to dining tables.
-- -------------------------------------------------------------
CREATE TABLE reservations (
    id                    INT       NOT NULL AUTO_INCREMENT,
    tables_id             INT       NOT NULL,
    customers_id          INT       NOT NULL,
    customers_persons_id  INT       NOT NULL,
    date_time             DATETIME  DEFAULT NULL,
    number_of_guests      INT       DEFAULT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (tables_id)            REFERENCES tables    (id),
    FOREIGN KEY (customers_id)         REFERENCES customers (id),
    FOREIGN KEY (customers_persons_id) REFERENCES persons   (id)
);

-- -------------------------------------------------------------
-- orders
-- Order headers — one row per customer visit/order.
-- -------------------------------------------------------------
CREATE TABLE orders (
    id                    INT            NOT NULL AUTO_INCREMENT,
    customers_id          INT            NOT NULL,
    customers_persons_id  INT            NOT NULL,
    order_date            DATETIME       DEFAULT NULL,
    bill_amount           DECIMAL(10,2)  DEFAULT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (customers_id)         REFERENCES customers (id),
    FOREIGN KEY (customers_persons_id) REFERENCES persons   (id)
);

-- -------------------------------------------------------------
-- menu_items
-- Menu catalogue with pricing and category.
-- -------------------------------------------------------------
CREATE TABLE menu_items (
    id          INT            NOT NULL AUTO_INCREMENT,
    price       DECIMAL(10,2)  DEFAULT NULL,
    description VARCHAR(200)   DEFAULT NULL,
    category    VARCHAR(45)    DEFAULT NULL,
    PRIMARY KEY (id)
);

-- -------------------------------------------------------------
-- orders_details
-- Line items per order — links orders to menu items.
-- -------------------------------------------------------------
CREATE TABLE orders_details (
    orders_id                  INT         NOT NULL,
    orders_customers_id        INT         NOT NULL,
    orders_customers_persons_id INT        NOT NULL,
    quantity                   VARCHAR(4)  DEFAULT NULL,
    menu_items_id              INT         NOT NULL,
    FOREIGN KEY (orders_id)                   REFERENCES orders     (id),
    FOREIGN KEY (orders_customers_id)         REFERENCES customers  (id),
    FOREIGN KEY (orders_customers_persons_id) REFERENCES persons    (id),
    FOREIGN KEY (menu_items_id)               REFERENCES menu_items (id)
);

-- -------------------------------------------------------------
-- products
-- Raw ingredients and inventory products.
-- -------------------------------------------------------------
CREATE TABLE products (
    id           INT          NOT NULL AUTO_INCREMENT,
    product_name VARCHAR(45)  DEFAULT NULL,
    description  VARCHAR(45)  DEFAULT NULL,
    PRIMARY KEY (id)
);

-- -------------------------------------------------------------
-- inventory_items
-- Stock levels per product linked to a supplier.
-- -------------------------------------------------------------
CREATE TABLE inventory_items (
    suppliers_id          INT          NOT NULL,
    suppliers_persons_id  INT          NOT NULL,
    products_id           INT          NOT NULL,
    quantity              VARCHAR(45)  DEFAULT NULL,
    FOREIGN KEY (suppliers_id)         REFERENCES suppliers (id),
    FOREIGN KEY (suppliers_persons_id) REFERENCES persons   (id),
    FOREIGN KEY (products_id)          REFERENCES products  (id)
);

-- -------------------------------------------------------------
-- reviews
-- Customer feedback and ratings per order.
-- -------------------------------------------------------------
CREATE TABLE reviews (
    customers_id          INT           NOT NULL,
    customers_persons_id  INT           NOT NULL,
    comments              VARCHAR(100)  DEFAULT NULL,
    rating                INT           DEFAULT NULL,
    FOREIGN KEY (customers_id)         REFERENCES customers (id),
    FOREIGN KEY (customers_persons_id) REFERENCES persons   (id)
);

-- -------------------------------------------------------------
-- employee_schedules
-- Shift records for each employee.
-- -------------------------------------------------------------
CREATE TABLE employee_schedules (
    employees_id          INT       NOT NULL,
    employees_persons_id  INT       NOT NULL,
    start_time            DATETIME  DEFAULT NULL,
    end_time              DATETIME  DEFAULT NULL,
    FOREIGN KEY (employees_id)         REFERENCES employees (id),
    FOREIGN KEY (employees_persons_id) REFERENCES persons   (id)
);
