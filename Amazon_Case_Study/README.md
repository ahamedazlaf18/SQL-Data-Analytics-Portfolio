# Amazon USA Sales Analysis (SQL Project)

Analysis of 20,000+ sales records from an Amazon-like e-commerce platform using **PostgreSQL**.

## Objective
Solve real-world business problems using SQL: customer behavior, sales trends, inventory, payments and shipping.

## Database Schema
9 tables: `category`, `customers`, `sellers`, `products`, `orders`, `order_items`, `payments`, `shippings`, `inventory`

## Data Cleaning
- Removed duplicate records in customers and orders
- Missing customer addresses set to a placeholder value
- Null payment status set to "Pending"
- Null return dates left as is (not every order is returned)

## Business Problems Solved
1. Top 10 selling products
2. Revenue by category (with % contribution)
3. Average order value per customer
4. Monthly sales trend (current vs last month)
5. Customers with no purchases
6. Least-selling category by state
7. Customer lifetime value (CLTV) ranking
8. Low inventory stock alerts
9. Shipping delays (more than 3 days)
10. Payment success rate
11. Top 5 sellers with success percentage
12. Product profit margin
13. Most returned products
14. Inactive sellers (last 6 months)
15. New vs returning customers
16. Top 5 customers per state
17. Revenue by shipping provider
18. Products with decreasing revenue (2022 vs 2023)
19. Stored procedure to add a sale and update inventory

## SQL Concepts Used
- Joins and subqueries
- CTEs
- Window functions (`RANK`, `DENSE_RANK`, `LAG`)
- Aggregations and `CASE` statements
- Stored procedures (PL/pgSQL)

## Key Business Problems Found
- Low product availability due to inconsistent restocking
- High return rates in some categories
- Shipping delays
- Low customer retention

## How to Run
1. Create the tables using the schema script
2. Load the data into the tables
3. Run the queries one by one in PostgreSQL

## Conclusion
This project shows how SQL can be used to find insights and support business decisions in e-commerce.