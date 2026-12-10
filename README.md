# 100 Days of SQL

**100 Days. 100 Real-World Problems. One SQL Query at a Time.**

Datasets and MySQL queries for my Instagram Reels series ([@digitalmdfaiz](https://www.instagram.com/digitalmdfaiz/)).
Each day solves one practical business problem the way a data analyst would: a real question, a query that answers it, and the actual result.

## Try a day yourself

You need MySQL 8.0 or newer.

```bash
mysql -u root -p < sql/day-01/schema.sql
mysql -u root -p < sql/day-01/insert_data.sql
mysql -u root -p < sql/day-01/solution.sql
```

Then compare your output with `sql/day-01/expected_output.md`.

## Days

| Day | Challenge | Files |
|---|---|---|
| 01 | Find the Top 10 Best-Selling Products | [sql/day-01](sql/day-01) |
| 02 | Calculate Total Revenue | [sql/day-02](sql/day-02) |
| 03 | Find Customers Who Never Ordered | [sql/day-03](sql/day-03) |
| 04 | Find the Highest-Value Orders | [sql/day-04](sql/day-04) |

## Data

All data is synthetic (made up), so there are no real people or records.
The e-commerce dataset is described in [datasets/ecommerce/README.md](datasets/ecommerce/README.md).
