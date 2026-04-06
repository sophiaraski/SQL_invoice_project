# E-Commerce Invoice Database Creation — SQL Project

A relational database project built in MySQL that models a fully operational e-commerce system, covering customers, products, suppliers, orders, payments, deliveries, and reviews. The project includes schema design, sample data population, trigger automation, business queries, and an invoice generation system.

---

## Table of Contents

- [Project Overview](#project-overview)
- [Database Schema](#database-schema)
- [Triggers](#triggers)
- [Sample Queries](#sample-queries)
- [Invoice System](#invoice-system)
- [How to Run](#how-to-run)
- [Requirements](#requirements)

---

## Project Overview

This project implements a normalized relational database for an e-commerce platform. It covers the full order lifecycle — from product sourcing through suppliers, to customer purchases, payments, delivery, and post-purchase reviews.

Key features include:
- Relational schema with primary/foreign keys and CHECK constraints
- Automated stock management and order total recalculation via triggers
- A product change audit log via a dedicated log table and triggers
- Five analytical business queries
- A two-view invoice generation system (header + line items)

---

## Database Schema

The database (`project`) consists of the following tables:

### `CUSTOMER`
Stores customer identity information.

| Column | Type | Constraints |
|---|---|---|
| `customer_id` | INT | PRIMARY KEY |
| `first_name` | VARCHAR(50) | |
| `last_name` | VARCHAR(50) | |
| `email` | VARCHAR(100) | UNIQUE |

---

### `SUPPLIER`
Stores supplier identity and contact details.

| Column | Type | Constraints |
|---|---|---|
| `supplier_id` | INT | PRIMARY KEY |
| `supplier_name` | VARCHAR(50) | |
| `contact_info` | VARCHAR(250) | UNIQUE |

---

### `PRODUCT`
Catalogue of available products with pricing and stock levels.

| Column | Type | Constraints |
|---|---|---|
| `product_id` | INT | PRIMARY KEY |
| `product_name` | VARCHAR(100) | |
| `market_price` | DECIMAL(10,2) | |
| `category` | VARCHAR(100) | |
| `subcategory` | VARCHAR(100) | |
| `stock_available` | INT | CHECK >= 0 |

---

### `PRODUCT_LOG`
Audit log that records all INSERT and UPDATE operations on the `PRODUCT` table. Populated automatically by triggers — never written to manually.

| Column | Type | Notes |
|---|---|---|
| `action_type` | VARCHAR(100) | `'INSERT'` or `'UPDATE'` |
| `action_date` | VARCHAR(50) | Timestamp of the action |
| `product_id` | INT | FK → PRODUCT |
| `product_name_before` / `product_name_now` | VARCHAR(100) | Name before and after |
| `old_price` / `new_price` | DECIMAL(10,2) | Price before and after |
| `old_category` / `new_category` | VARCHAR(100) | Category before and after |
| `old_subcategory` / `new_subcategory` | VARCHAR(100) | Subcategory before and after |
| `stock_availble_before` / `stock_available_at_the_time` | INT | Stock before and after |

---

### `SUPPLIES`
Junction table linking suppliers to the products they supply, with pricing and logistics details.

| Column | Type | Constraints |
|---|---|---|
| `supplier_id` | INT | FK → SUPPLIER |
| `product_id` | INT | FK → PRODUCT |
| `supply_price` | DECIMAL(10,2) | |
| `delivery_period` | INT | Days |
| `supply_quantity` | INT | CHECK >= 0 |

---

### `PAYMENT`
Records payment transactions linked to customers.

| Column | Type | Constraints |
|---|---|---|
| `payment_id` | INT | PRIMARY KEY |
| `method_name` | VARCHAR(100) | e.g. Credit Card, PayPal |
| `account_details` | VARCHAR(250) | Masked account info |
| `payment_date` | DATE | |
| `customer_id` | INT | FK → CUSTOMER (ON DELETE SET NULL) |

---

### `DELIVERY`
Stores delivery destination records.

| Column | Type |
|---|---|
| `delivery_id` | INT (PK) |
| `delivery_date` | DATE |
| `address` | VARCHAR(350) |
| `city` | VARCHAR(100) |
| `country` | VARCHAR(100) |

---

### `ORDERS`
Central order table linking customers, payments, and deliveries.

| Column | Type | Constraints |
|---|---|---|
| `order_id` | INT | PRIMARY KEY |
| `customer_id` | INT | FK → CUSTOMER (ON DELETE SET NULL) |
| `order_date` | DATE | |
| `total_amount` | DECIMAL(10,2) | Auto-updated by trigger |
| `payment_id` | INT | FK → PAYMENT |
| `delivery_id` | INT | FK → DELIVERY |

---

### `ORDER_ITEM`
Line items within each order (many-to-many between orders and products).

| Column | Type | Constraints |
|---|---|---|
| `order_id` | INT | FK → ORDERS (ON DELETE CASCADE) |
| `product_id` | INT | FK → PRODUCT |
| `quantity` | INT | CHECK > 0 |

---

### `REVIEW`
Customer product reviews with ratings.

| Column | Type | Constraints |
|---|---|---|
| `customer_id` | INT | FK → CUSTOMER (ON DELETE SET NULL) |
| `product_id` | INT | FK → PRODUCT |
| `review_number` | INT | UNIQUE |
| `rating` | INT | CHECK 0–5 |
| `review_comment` | TEXT | |

---

## Triggers

Three triggers automate data integrity and auditing:

### `update_total_amount`
**Event:** AFTER INSERT on `ORDER_ITEM`

Recalculates the `total_amount` in the `ORDERS` table by summing `quantity × market_price` across all items in the affected order. Ensures the order total stays accurate whenever a new line item is added.

---

### `after_order_item_insert`
**Event:** AFTER INSERT on `ORDER_ITEM`

Decrements `stock_available` in the `PRODUCT` table by the quantity of the newly inserted order item, keeping inventory levels current in real time.

---

### `after_product_insert`
**Event:** AFTER INSERT on `PRODUCT`

Writes a new row to `PRODUCT_LOG` capturing the full state of the inserted product (`action_type = 'INSERT'`). Before-state fields are recorded as NULL.

---

### `after_product_update`
**Event:** AFTER UPDATE on `PRODUCT`

Writes a new row to `PRODUCT_LOG` capturing both the before and after state of any updated product fields (`action_type = 'UPDATE'`). This enables full change history tracking.

---

## Sample Queries

Five analytical queries are included to demonstrate common business reporting needs:

**Query 1 — Orders Within a Date Range**
Returns customer names, order dates, and product names for all orders placed between two specified dates.

**Query 2 — Top 3 Products by Quantity Ordered**
Returns the three most ordered products, along with their total quantity sold and average customer rating. Useful for identifying best-sellers.

**Query 3 — Sales Summary for a Given Period**
Returns total revenue, average yearly revenue, and average monthly revenue for orders placed within a specified date range.

**Query 4 — Sales and Deliveries by Country and City**
Returns the number of orders, total sales, and number of deliveries grouped by delivery destination. Sorted alphabetically by country and city.

**Query 5 — Delivery Addresses for Reviewed Products**
Returns distinct delivery addresses (country, city, street) for all products that have at least one customer review.

---

## Invoice System

Two views together generate a complete invoice for any order.

### `INVOICE_HEAD_VIEW`
Produces the invoice header, one row per order:

| Field | Description |
|---|---|
| `invoice_number` | Order ID |
| `date_of_issue` | Order date |
| `billed_to` | Full customer name |
| `delivery_address` | Full delivery address |
| `company_details` | Seller's fixed company address |
| `subtotal` | Order total before tax |
| `discount` | Discount applied (currently 0%) |
| `tax` | VAT at 23% |
| `grand_total` | Final amount including tax |

### `INVOICE_DETAILS_VIEW`
Produces the line-item breakdown, one row per product per order:

| Field | Description |
|---|---|
| `invoice_number` | Order ID |
| `item_name` | Product name |
| `unit_cost` | Market price per unit |
| `quantity` | Units ordered |
| `total_amount_per_item` | `quantity × unit_cost` |

To retrieve a full invoice, query both views filtered by `invoice_number`:

```sql
SELECT * FROM INVOICE_HEAD_VIEW WHERE invoice_number = 5;
SELECT * FROM INVOICE_DETAILS_VIEW WHERE invoice_number = 5;
```

---

## How to Run

1. Open your MySQL client (MySQL Workbench, DBeaver, or CLI).
2. Run the full script:
   ```sql
   SOURCE SQL_good_code_invoice.sql;
   ```
   Or paste and execute the file contents directly.
3. The script will, in order:
   - Create the `project` schema and all tables
   - Insert sample data (36 customers, 30 suppliers, 31 products, 30 orders, etc.)
   - Create all triggers
   - Run validation `SELECT` statements
   - Create the invoice views

> **Note:** Triggers must be created before inserting into `ORDER_ITEM`, as the stock-decrement and order total triggers fire on insert. The script is already ordered correctly.

---

## Requirements

- MySQL 8.0+
- A MySQL client (Workbench, DBeaver, CLI, or compatible tool)
- No external dependencies
