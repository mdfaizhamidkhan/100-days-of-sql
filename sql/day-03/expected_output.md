# Day 3 – Expected Output

**Status:** pre-checked on a SQLite copy of the Day 1 dataset (same rows). Still to confirm on MySQL 8.0+ by running `solution.sql`.

Result sets in file order: main query, check 1–5.

## Main query: 20 rows (oldest signup first)

| customer_id | customer_name | city | signup_date |
|---:|---|---|---|
| 192 | Zara Khan | Chicago | 2025-01-27 |
| 189 | Amara Okafor | Chicago | 2025-02-20 |
| 185 | Lucas Das | Austin | 2025-03-20 |
| 190 | Daniel Miller | Austin | 2025-04-05 |
| 186 | Isha Das | Denver | 2025-05-06 |
| 182 | Rohan Garcia | Denver | 2025-05-22 |
| 200 | Sofia Das | Austin | 2025-06-10 |
| 188 | Sofia Sharma | Boston | 2025-06-15 |
| 181 | Mei Silva | Denver | 2025-09-18 |
| 199 | Zara Das | Chicago | 2025-09-29 |
| 197 | Omar Rahman | Seattle | 2025-10-21 |
| 184 | Priya Silva | Chicago | 2025-10-26 |
| 198 | Zara Okafor | Chicago | 2025-11-25 |
| 194 | Samuel Das | Boston | 2025-12-06 |
| 187 | Daniel Khan | Seattle | 2026-02-13 |
| 191 | Kenji Haddad | Seattle | 2026-04-07 |
| 196 | Samuel Khan | Chicago | 2026-06-15 |
| 195 | Ethan Khan | Boston | 2026-08-12 |
| 193 | Noah Haddad | Chicago | 2026-08-28 |
| 183 | Rohan Miller | Denver | 2026-09-01 |

## Checks

- Check 1: 200 customers in total; a normal JOIN keeps 180.
- Check 2: NOT EXISTS also finds 20.
- Check 3: by signup year: 2025 → 14, 2026 → 6.
- Check 4: by city: Chicago 7, Denver 4, Austin 3, Boston 3, Seattle 3.
- Check 5: average completed spend per buying customer $427.45 (180 customers).

## Facts used in the reel

- 20 of 200 customers (10%) never ordered: IDs 181–200.
- 14 of them signed up in 2025.
- What-if (labelled as an estimate): 20 × $427.45 = $8,549.
