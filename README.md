# Sales and Customer Order Management System (MySQL)

## Overview
A SQL portfolio project that models a small retail business. It manages customers, product categories, inventory, orders, order items and payments, then answers common business questions using SQL.

## Technology
- MySQL 8.0+
- MySQL Workbench (or another MySQL client)

## Database design
- `customers` 1-to-many `orders`
- `orders` 1-to-many `order_items`
- `products` 1-to-many `order_items`
- `categories` 1-to-many `products`
- `orders` 1-to-many `payments`

Primary keys, foreign keys, unique constraints, check constraints and indexes are used to maintain data integrity and support common lookups.

## Project files
1. `01_schema.sql` — creates the database and tables.
2. `02_sample_data.sql` — inserts sample records.
3. `03_business_queries.sql` — business analysis queries (joins, aggregates, subqueries, GROUP BY and HAVING).
4. `04_advanced_sql.sql` — view, CTE, window function, stored procedure, trigger and transaction example.

## How to run
Run the files in order in MySQL Workbench:
1. `01_schema.sql`
2. `02_sample_data.sql`
3. `03_business_queries.sql`
4. `04_advanced_sql.sql`

The scripts target MySQL 8.0+. The schema script drops and recreates the project tables, so do not run it against an existing database whose data you need to keep.

## Business questions answered
- Which customers have the highest order value?
- What is monthly sales revenue?
- Which products have low inventory?
- Which products have never been ordered?
- Which customers have never placed an order?
- Which categories generate the most revenue?
- What is the average order value?
- How many orders are in each status?
- Which payment methods collect the most successful payments?

## Notes
This is a learning/portfolio dataset with fictional customer records and sample transactions. Revenue examples use order-item line totals and exclude cancelled orders where stated. Payment totals are reported separately; they are not treated as revenue automatically.

## Suggested next improvements
- Add an inventory transaction table and transactional stock deduction.
- Add automated tests for stored procedures and trigger behavior.
- Add a dashboard in Power BI or a Java/React frontend.
- Add date-range parameters to reporting procedures.
