# Day 4 – Expected Output

**Status:** pre-checked on a SQLite copy of the Day 1 dataset (same rows). Still to confirm on MySQL 8.0+ by running `solution.sql`.

Order value = `SUM(quantity * unit_price)` per order, completed orders only (same rule as Day 2). Money is in USD.

Result sets in file order: main query, check 1–4, alternative.

## Main query: top 10 completed orders

| order_id | customer_name | city | order_date | order_value_usd |
|---:|---|---|---|---:|
| 1428 | Amara Khan | Denver | 2026-11-17 | 410.99 |
| 1003 | Lucas Silva | Seattle | 2026-08-29 | 386.48 |
| 1127 | Mei Haddad | Austin | 2026-09-23 | 367.50 |
| 907 | Sofia Okafor | Denver | 2026-08-07 | 361.49 |
| 452 | Diego Okafor | Denver | 2026-03-17 | 358.00 |
| 188 | Priya Rahman | Chicago | 2025-10-25 | 351.00 |
| 658 | Omar Silva | Seattle | 2026-05-29 | 341.00 |
| 1022 | Daniel Chen | Denver | 2026-09-01 | 296.50 |
| 760 | Ananya Okafor | Austin | 2026-06-29 | 288.98 |
| 19 | Fatima Das | Denver | 2025-03-14 | 280.00 |

## Checks

- Check 1 (no status filter, the trap): cancelled order **#1288 ($360.97)** ranks 5th and pushes #19 out of the top 10.
- Check 2 (inside order #1428): Portable SSD 1TB 2 × 109.00 = 218.00 · Canvas Backpack 3 × 42.00 = 126.00 · Bluetooth Earbuds 1 × 49.99 · Laptop Sleeve 1 × 17.00.
- Check 3: 1,311 completed orders, average **$58.69**, max $410.99, top order ≈ **7.0×** the average.
- Check 4: top 10 by city: Denver 5, Austin 2, Seattle 2, Chicago 1.
- Alternative (`RANK()`): same 10 orders in the same order; no ties.

## Facts used in the reel

- #1 order: #1428, $410.99 (2 portable SSDs, 3 backpacks, earbuds, a laptop sleeve).
- Average completed order: $58.69, so the top order is about 7 times a normal order.
- Forgetting `WHERE o.status = 'completed'` lets cancelled order #1288 in at number 5.
- 5 of the top 10 orders came from Denver.
