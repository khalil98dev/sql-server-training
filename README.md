# SQL Server Training

46 SQL exercises, from a simple `SELECT` to recursive CTEs and cohort analysis, on a realistic database for **Microsoft SQL Server**.

The database models a fictional food distribution company in Algeria: sales reps visit shops, shops place orders, and orders are paid in full, in parts, or not at all. All people, shops and numbers are invented.

## Getting started

You need SQL Server 2017 or newer and SSMS (SQL Server Management Studio).

1. Open `01_setup.sql` in SSMS and run it. It creates a database called `SqlTraining` and fills it with data.
2. Look at the last result: `row_count` and `expected` must be equal on every line.
3. Open `02_exercises.sql` and write your query under each question.

With `sqlcmd`, use UTF-8 so that names like "Sétif" load correctly:

```
sqlcmd -S localhost -E -f 65001 -i 01_setup.sql
```

Run `01_setup.sql` again at any time to reset the data. It drops and recreates its own tables in `SqlTraining`.

## Files

| File | Content |
|---|---|
| `01_setup.sql` | Creates the database, the tables and the data |
| `02_exercises.sql` | The 46 questions |
| `03_solutions.sql` | One solution per exercise, with notes on common mistakes (spoilers!) |

## Exercises

| Level | Exercises | Topics |
|---|---|---|
| 1 | 1–6 | `SELECT`, `WHERE`, `ORDER BY`, `NULL`, dates |
| 2 | 7–12 | `GROUP BY`, `HAVING`, conditional counts |
| 3 | 13–20 | Inner, left and self joins, `NOT EXISTS` |
| 4 | 21–28 | Subqueries, CTEs, pivot |
| 5 | 29–35 | Window functions: ranking, running totals, `LAG`, moving average |
| 6 | 36–42 | Recursive CTEs, `CROSS APPLY`, gaps and islands, cohorts |
| 7 | 43–46 | Indexes, upsert, transactions, views |

Exercises 1–42 show the expected number of rows and the first row, so you can check your answer without opening the solutions:

```sql
-- 17. Show the revenue per wilaya (2 decimals), biggest first.
--    Check: 13 rows. First row: Alger | 154995055.62
```

A matching check is a good sign, not a proof. Read the question again before you move on.

## Database

```mermaid
erDiagram
    wilayas    ||--o{ customers   : "located in"
    wilayas    ||--o{ employees   : "based in"
    employees  |o--o{ employees   : manages
    customers  ||--o{ orders      : places
    employees  ||--o{ orders      : takes
    orders     ||--|{ order_items : contains
    products   ||--o{ order_items : "sold in"
    orders     ||--o{ payments    : "paid by"
    categories |o--o{ categories  : "parent of"
    categories ||--o{ products    : groups
    products   ||--o{ stock       : "stored as"
    employees  ||--o{ visits      : makes
    customers  ||--o{ visits      : receives
```

| Table | Rows |
|---|---|
| `customers` | 500 |
| `employees` | 33 |
| `products` | 55 |
| `orders` | 20,000 |
| `order_items` | 64,406 |
| `payments` | 17,626 |
| `visits` | 8,471 |

Orders cover 2024 and 2025, and prices are in Algerian dinars (DZD). A *wilaya* is an Algerian province.

The data has deliberate problems to find: missing phone numbers, customers entered twice, unpaid orders, products that never sell and customers who stopped ordering.
