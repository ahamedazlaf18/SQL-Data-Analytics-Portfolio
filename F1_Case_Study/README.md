# 🏎️ Formula 1 World Championship: SQL Data Analysis

> **30 business questions solved with PostgreSQL on a large dataset of 14 tables, including 5 lakh+ lap time records.**

## 📌 Overview

Formula 1 generates a huge amount of data: every race, lap, pit stop and qualifying session since the championship began. This project turns that raw data into answers using SQL.

I built a PostgreSQL database from a Kaggle F1 dataset of 14 related tables and solved 30 questions on it. The questions cover drivers, constructors, circuits, races, qualifying, sprints and pit stops. They start with simple aggregations and move up to season-level reports that combine up to 9 tables in a single query.

## 📦 Dataset

I took the dataset from Kaggle and inserted it into the database tables.

| Table | Description | Rows |
|---|---|---|
| **lap_times** | Lap-by-lap timing data | 538,121 |
| **driver_standings** | Driver position after each race | 33,902 |
| **results** | Race results for every driver | 25,840 |
| **constructor_standings** | Constructor position after each race | 12,941 |
| **constructor_results** | Points scored by constructors in each race | 12,170 |
| **pit_stops** | Pit stop details | 9,634 |
| **qualifying** | Qualifying session results | 9,575 |
| **drivers** | Driver name, date of birth, nationality | 857 |
| **constructors** | Teams and their nationality | 211 |
| **status** | Race finish status (Finished, Accident, etc.) | 139 |
| **circuits** | Circuit name, location, country | 77 |
| **seasons** | Every F1 season | 74 |
| **sprint_results** | Sprint race results | 120 |
| **races** | Race name, year, round, date, circuit | - |

> Note: Some circuits have missing lap time data, and some races have missing qualifying data.

## ❓ Questions Solved

### 🟢 Basic: Aggregations and Grouping
1. Country with the most F1 drivers
2. Country with the most F1 circuits
3. Countries that have produced exactly 5 constructors
4. Number of races held each year
11. Number of races hosted by India

### 🟡 Intermediate: Joins and Subqueries
5. Youngest and oldest F1 driver
6. Races per year with the first and last race of each season
7. Circuit that hosted the most races
13. Top 10 drivers with the most wins
14. Top 3 constructors of all time
15. Drivers who won races with multiple teams
16. Drivers who never won a race
17. Constructors who never scored a point
18. Drivers with more than 50 wins
19. Podium finishers of each race in 2022
20. Points structure for each position in 2022
21. Number of drivers who participated in 2022
23. Winners of every sprint race
25. Drivers who did not finish the last race of 2022, with the reason
26. Average lap time for each circuit (on 5 lakh+ lap records)

### 🔴 Advanced: CTEs and Window Functions
8. Complete 2022 season report: driver, constructor, race status, fastest lap flag, pit stops (9 table join)
9. All F1 champions and how many titles they have won
10. Constructor with the most championships
12. Champion and runner-up of each season with their team
22. Race wins of each of the top 5 constructors in the last 10 years
24. Driver with the most "Did not qualify" entries
27. Drivers champion when India first hosted F1
28. Driver with the most total lap time in F1 history (aggregation over 5 lakh+ rows)
29. Top 3 drivers with the most podium finishes
30. Driver with the most pole positions

## 🛠️ Skills Demonstrated

- **Joins:** Multi-table INNER and LEFT joins (up to 9 tables)
- **CTEs:** Chained CTEs for step-by-step logic
- **Window Functions:** RANK, ROW_NUMBER, FIRST_VALUE, LAST_VALUE, COUNT OVER
- **Aggregations:** GROUP BY, HAVING, SUM, AVG, COUNT
- **Subqueries:** Correlated and nested subqueries
- **Conditional Logic:** CASE statements and flags
- **String and Date Functions:** CONCAT, STRING_AGG, EXTRACT
- **Large Data Handling:** Aggregations on a 538K row table

## ✅ Conclusion

This project took me from raw Formula 1 data to clear answers on drivers, teams, circuits and seasons. Across 30 questions and 14 tables, I practised the full SQL workflow: understanding the schema, joining tables correctly, ranking with window functions, structuring logic with CTEs and handling missing data.

## 📝 Notice

The data used in this project is taken from Kaggle and is used solely for learning and educational purposes.
