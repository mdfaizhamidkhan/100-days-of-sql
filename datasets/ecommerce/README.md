# E-commerce dataset (Days 1–45, 86–100)

Synthetic data for a small online store. No real people or records. Money is in USD.

- **Database:** `sql100_ecommerce`
- **Build:** run `sql/day-01/schema.sql`, then `sql/day-01/insert_data.sql`
- **Made by:** `generate_data.py` (fixed seed, so it is repeatable; it refuses to overwrite an existing `insert_data.sql`)

| Table | One row is | Rows | Key columns |
|---|---|---:|---|
| categories | a product category | 5 | category_id |
| products | a product in the catalog | 30 | product_id → categories |
| customers | a registered customer | 200 | customer_id, city, signup_date |
| orders | one checkout | 1,500 | order_id → customers, order_date, status |
| order_items | one product line in an order | 2,852 | order_id → orders, product_id → products, quantity, unit_price |

**Relationships:** customers → orders → order_items ← products → categories

**Planted edge cases**
- 20 customers (IDs 181–200) never ordered (Day 3).
- 2 products (Smart Notebook, Ceramic Planter) never sold (Day 9).
- Order status is `completed`, `cancelled` or `returned`. Only `completed` counts as a sale unless a day says otherwise.
- `unit_price` is the price paid, stored on the line, so later price changes don't rewrite history.

Later days will add tables (payments, sales targets and so on) to this database without changing these.
