# Day 2 – Expected Output

Captured by running `solution.sql` on MySQL 8.4.13 with the Day 1 dataset (`sql100_ecommerce`).
Orders run from 2025-01-08 to 2026-11-30. Money is in USD.

Result sets in file order: main query, check 1, check 2, check 3, alternative.

```
+--------+-------+-------------+
| orders | units | revenue_usd |
+--------+-------+-------------+
|   1311 |  3232 |    76940.81 |
+--------+-------+-------------+
+-----------+--------+------------+
| status    | orders | amount_usd |
+-----------+--------+------------+
| completed |   1311 |   76940.81 |
| cancelled |    121 |    7247.93 |
| returned  |     68 |    3421.33 |
+-----------+--------+------------+
+----------------+
| all_orders_usd |
+----------------+
|       87610.07 |
+----------------+
+----------------------+
| without_quantity_usd |
+----------------------+
|             60438.28 |
+----------------------+
+------------+-------------+
| order_year | revenue_usd |
+------------+-------------+
|       2025 |    13574.38 |
|       2026 |    63366.43 |
+------------+-------------+
```

## Facts used in the reel

- Revenue (completed orders): **76,940.81** from 1,311 orders and 3,232 units.
- All orders with no filter: 87,610.07. That is 10,669.26 too much (**13.9%** above the real figure).
- The gap is cancelled orders (7,247.93) plus returned orders (3,421.33).
- Forgetting `quantity` gives 60,438.28, which is 16,502.53 too little.
- No tax, shipping or discounts exist in this data.
