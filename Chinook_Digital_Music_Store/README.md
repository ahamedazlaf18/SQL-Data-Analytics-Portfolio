# 🎵 Chinook Digital Music Store: SQL Data Analysis

## Overview

This project analyses the Chinook Digital Music Store database using **PostgreSQL** to answer **19 business questions** about customers, sales, artists, albums, and music genres. The goal is to understand what customers buy, where revenue comes from, and where the store can grow.

## Dataset

| Detail | Value |
|---|---|
| Source | Kaggle: Chinook Database |
| File | `Chinook_PostgreSQL.txt` |
| Database | PostgreSQL |
| Tables | 11 |
| Records | About 15,600 |

## Database Schema

The ERD shows how the 11 tables connect.


## Tools

PostgreSQL · pgAdmin 4 · SQL · Git & GitHub

## Key Findings

| Area | Insight |
|---|---|
| Artists | **Iron Maiden** leads with the most albums (21) and tracks (213). |
| Genres | **Rock** is the most popular genre (835 purchases), ahead of Latin (386) and Metal (264). |
| Customers | **Helena Holý** is the top customer ($49.62). |
| Cities | **Prague** has the highest customer spending ($90.24). |
| Countries | The **USA** has the most invoices (91). |
| Rock market | **São Paulo** leads in Rock purchases (40). |
| Team | **Jane Peacock** supports the most customers (21). |
| Catalogue | **43%** of tracks (1,519 of 3,503) have never been purchased. |

## Business Recommendations

- **Focus on Rock, Latin and Metal.** They drive most purchases.
- **Host a rock event in São Paulo.** It has the most Rock buyers, followed by Berlin and Paris. Led Zeppelin, U2, Deep Purple, Iron Maiden and Pearl Jam are potential artists to invite.
- **Promote the unsold catalogue.** Nearly half of all tracks have never been bought, so bundles, playlists or discounts could help increase sales.

## SQL Concepts

Joins · Aggregations · GROUP BY · HAVING · CTEs · Subqueries · Window Functions (RANK) · CASE · EXISTS / NOT EXISTS

## Project Files

```text
Chinook_Case_Study/
├── README.md
├── Erd.png
├── Chinook_PostgreSQL.txt
└── Chinook.sql
```

## How to Run

1. Create a database named `chinook` in PostgreSQL.
2. Open and execute `Chinook_PostgreSQL.txt` to create and populate the database tables.
3. Open and execute `Chinook.sql` to run the 19 business queries.

## Conclusion

This project provided practical experience in analysing a relational database using PostgreSQL. By solving 19 business questions, I explored customer purchasing behaviour, sales trends, popular music genres, and artist performance. The analysis also revealed opportunities to improve sales by promoting less-purchased tracks and focusing on popular genres. Overall, this project strengthened my SQL skills and demonstrated how data analysis can support meaningful business decisions.
