# SQL Project: Data Analysis for Zomato - A Food Delivery Company

## Overview

This project demonstrates my SQL problem-solving skills through the analysis of data for Zomato, a popular food delivery company in India. The project involves setting up the database, importing data, handling null values, and solving a variety of business problems using complex SQL queries.

## Project Structure

- **Database Setup:** Creation of the `zomato_db` database and the required tables.
- **Data Import:** Inserting sample data into the tables.
- **Data Cleaning:** Handling null values and ensuring data integrity.
- **Business Problems:** Solving 20 specific business problems using SQL queries.

## Database Tables

| Table | Columns |
|---|---|
| **restaurants** | restaurant_id (PK), restaurant_name, city, opening_hours |
| **customers** | customer_id (PK), customer_name, reg_date |
| **riders** | rider_id (PK), rider_name, sign_up |
| **orders** | order_id (PK), customer_id (FK), restaurant_id (FK), order_item, order_date, order_time, order_status, total_amount |
| **deliveries** | delivery_id (PK), order_id (FK), delivery_status, delivery_time, rider_id (FK) |

## Table Relationships

```
customers ──┐
            ├──> orders ──> deliveries <── riders
restaurants ┘
```

## Data Cleaning

Null values in `total_amount` were handled using `COALESCE` to ensure data integrity before analysis.

## Business Problems Solved

1. Top 5 most frequently ordered dishes by a customer in the last 1 year
2. Popular time slots (2-hour intervals)
3. Average order value per customer with more than 750 orders
4. High-value customers (spent more than 100K)
5. Orders placed but not delivered
6. Restaurant revenue ranking within each city
7. Most popular dish by city
8. Customer churn (ordered in 2023, not in 2024)
9. Cancellation rate comparison between years
10. Rider average delivery time
11. Monthly restaurant growth ratio
12. Customer segmentation (Gold / Silver)
13. Rider monthly earnings
14. Rider ratings analysis
15. Order frequency by day of the week
16. Customer Lifetime Value (CLV)
17. Monthly sales trends
18. Rider efficiency
19. Order item popularity and seasonal demand
20. City ranking by total revenue

## Skills Used

Joins, Subqueries, CTEs, Window Functions (RANK, DENSE_RANK, LAG), Aggregations, CASE statements, Date/Time functions

## Conclusion

This project highlights my ability to handle complex SQL queries and provides solutions to real-world business problems in the context of a food delivery service like Zomato. The approach taken here demonstrates a structured problem-solving methodology, data manipulation skills, and the ability to derive actionable insights from data.
\
