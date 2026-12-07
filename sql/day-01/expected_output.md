# Day 1 – Expected Output

Captured by running `solution.sql` on MySQL 8.4.13 after loading `schema.sql` and `insert_data.sql`.
Database: `sql100_ecommerce`. Orders run from 2025-01-08 to 2026-11-30.

## Main query: top 10 products by units sold (completed orders only)

| # | product_name       | units_sold | revenue_usd |
|---|--------------------|-----------:|------------:|
| 1 | USB-C Charger      | 206 | 5047.00 |
| 2 | Steel Water Bottle | 203 | 3042.97 |
| 3 | Wireless Mouse     | 181 | 3437.19 |
| 4 | Bluetooth Earbuds  | 178 | 8898.22 |
| 5 | Gel Pen Pack       | 177 | 1237.23 |
| 6 | Resistance Bands   | 172 | 2150.00 |
| 7 | A5 Notebook        | 166 |  913.00 |
| 8 | Phone Stand        | 164 | 1638.36 |
| 9 | Yoga Mat           | 147 | 3087.00 |
| 10 | Laptop Sleeve     | 144 | 2448.00 |

## Alternative query (RANK, keeps ties)

Same 10 rows, ranks 1–10. No tie at 10th place: #10 Laptop Sleeve has 144 units, #11 Sticky Notes has 142.

## Validation checks

**Check 1 – units by order status**

| status    | orders | units |
|-----------|-------:|------:|
| completed | 1311 | 3232 |
| cancelled |  121 |  316 |
| returned  |   68 |  154 |

**Check 2 – orders with no items:** 0

**Check 3 – top 3 by revenue**

| product_name        | revenue_usd |
|---------------------|------------:|
| Bluetooth Earbuds   | 8898.22 |
| Mechanical Keyboard | 6624.00 |
| USB-C Charger       | 5047.00 |

## Other verified facts used in the reel

- The top 10 sold 1,738 of 3,232 completed units = **53.8%**.
- 28 of the 30 products have completed sales. The other 2 never sold (that's Day 9).
- Mechanical Keyboard is **#17 by units** but **#2 by revenue**.
- If cancelled and returned orders are wrongly counted, the same 10 products appear, but the order changes: Gel Pen Pack moves from #5 to #3, and Yoga Mat and Laptop Sleeve tie at 163.
