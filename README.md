# Restaurant Operations Database

Relational database system for a restaurant business — 12-table normalized schema covering customers, reservations, orders, menu items, inventory, suppliers, and employee scheduling, with analytical SQL queries for operational reporting.

![MySQL](https://img.shields.io/badge/MySQL-8.0-blue?logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-Analytical%20Queries-orange)
![License](https://img.shields.io/badge/license-MIT-green)

---

## Business Context

Curry Heaven is a restaurant specializing in curry dishes. As the business grew, managing customer data, reservations, staff schedules, and inventory across spreadsheets became unsustainable. This database consolidates all operational data into a single normalized relational schema — enabling consistent reporting on sales performance, customer behaviour, and staffing coverage.

---

## Entity Relationship Diagram

![ERD](assets/erd.png)

---

## Schema Overview

12 tables, normalized to 3NF. A central `persons` table acts as the identity layer shared across customers, employees, and suppliers — eliminating redundant name/contact storage.

| Table               | Purpose                                                  |
|---------------------|----------------------------------------------------------|
| `persons`           | Central identity table — shared by customers, employees, and suppliers |
| `customers`         | Customer profiles with phone and email                   |
| `employees`         | Staff records with role, hire date, and address          |
| `suppliers`         | Vendor contact and address information                   |
| `tables`            | Physical dining tables with capacity                     |
| `reservations`      | Booking records linking customers to tables              |
| `orders`            | Order headers with timestamp and bill amount             |
| `orders_details`    | Line items per order — links orders to menu items        |
| `menu_items`        | Menu catalogue with price and category                   |
| `products`          | Raw ingredients used in inventory tracking               |
| `inventory_items`   | Stock levels per product linked to supplier              |
| `reviews`           | Customer ratings and comments                            |
| `employee_schedules`| Shift records with start and end times per employee      |

---

## Analytical Queries

Five business-facing reports covering customer behaviour, sales trends, and operational staffing.

| File | Business Question |
|------|-------------------|
| `01_customer_contact_report.sql` | Which customers can we reach, and how? Generates a contact list for marketing and reservation follow-ups |
| `02_most_active_customers.sql` | Who are our most frequent customers? Ranks by order count to identify loyalty program candidates |
| `03_employee_shift_coverage.sql` | How many total staff hours were logged each day? Flags scheduling gaps before they become operational issues |
| `04_customer_reach_analysis.sql` | What is the spread of order frequency across customers? MIN/MAX/AVG orders per customer to profile engagement |
| `05_monthly_sales_view.sql` | How is revenue trending month over month? Total sales, order count, and average order value by month |

---

## Sample Query Output

**Customer Contact Report**
```
first_name | phone_number | email
-----------|--------------|----------------------------
arvinder   | 4392352356   | arvinder.shahi@gmail.com
simran     | 8764587436   | simran.kaur@gmail.com
abhi       | 3765468920   | abhi.rajput57@gmail.com
alex       | 4569382394   | alex_wilson54@yahoo.com
jessica    | 7887836482   | NULL
```

**Employee Shift Coverage**
```
shift_date  | total_hours_covered
------------|--------------------
2024-03-25  | 37
2024-03-26  | 44
2024-03-27  | 47
```

**Monthly Sales View**
```
year | month | total_sales | num_orders | avg_order_value
-----|-------|-------------|------------|----------------
2024 | 3     | 536.82      | 5          | 107.364000
```

---

## Project Structure

```
├── schema/
│   ├── create_tables.sql   # Full schema — all 12 CREATE TABLE statements with FK constraints
│   └── sample_data.sql     # INSERT statements with realistic data for all tables
├── queries/
│   ├── 01_customer_contact_report.sql
│   ├── 02_most_active_customers.sql
│   ├── 03_employee_shift_coverage.sql
│   ├── 04_customer_reach_analysis.sql
│   └── 05_monthly_sales_view.sql
├── assets/
│   └── erd.png             # Entity Relationship Diagram
└── README.md
```

---

## How to Run

### Prerequisites
- MySQL 8.0+ (or compatible — MariaDB works)
- MySQL Workbench or any SQL client

### Setup

```sql
-- Step 1: Create and populate the database
SOURCE schema/create_tables.sql;
SOURCE schema/sample_data.sql;

-- Step 2: Run any query
SOURCE queries/01_customer_contact_report.sql;
```

Or open individual `.sql` files directly in MySQL Workbench and execute.

---

## Tools Used

- **MySQL 8.0** — database engine
- **MySQL Workbench** — schema design and query development
- **dbdiagram.io** — ERD design

---

## Author

**Dhir Patel** — Data Analyst  
[LinkedIn](https://www.linkedin.com/in/dhir-patel14/) · [GitHub](https://github.com/pateldhir97/)
