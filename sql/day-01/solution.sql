-- Day 1: Which 10 products have sold the most units?
-- Rule: only 'completed' orders count (cancelled and returned are left out).
USE sql100_ecommerce;

-- MAIN QUERY (shown in the reel)
SELECT
  p.product_name,
  SUM(oi.quantity)                 AS units_sold,
  SUM(oi.quantity * oi.unit_price) AS revenue_usd
FROM order_items AS oi
JOIN orders   AS o ON o.order_id   = oi.order_id
JOIN products AS p ON p.product_id = oi.product_id
WHERE o.status = 'completed'
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC, p.product_id
LIMIT 10;

-- ALTERNATIVE: keep every product tied at 10th place
WITH sales AS (
  SELECT p.product_id, p.product_name, SUM(oi.quantity) AS units_sold
  FROM order_items AS oi
  JOIN orders   AS o ON o.order_id   = oi.order_id
  JOIN products AS p ON p.product_id = oi.product_id
  WHERE o.status = 'completed'
  GROUP BY p.product_id, p.product_name
),
ranked AS (
  SELECT sales.*, RANK() OVER (ORDER BY units_sold DESC) AS sales_rank
  FROM sales
)
SELECT sales_rank, product_name, units_sold
FROM ranked
WHERE sales_rank <= 10
ORDER BY sales_rank, product_id;

-- CHECK 1: units by order status (the main query must use only 'completed')
SELECT o.status, COUNT(DISTINCT o.order_id) AS orders, SUM(oi.quantity) AS units
FROM orders AS o
JOIN order_items AS oi ON oi.order_id = o.order_id
GROUP BY o.status;

-- CHECK 2: orders with no items (expected: 0)
SELECT COUNT(*) AS orders_without_items
FROM orders AS o
LEFT JOIN order_items AS oi ON oi.order_id = o.order_id
WHERE oi.order_item_id IS NULL;

-- CHECK 3: would ranking by revenue give a different leader?
SELECT p.product_name, SUM(oi.quantity * oi.unit_price) AS revenue_usd
FROM order_items AS oi
JOIN orders   AS o ON o.order_id   = oi.order_id
JOIN products AS p ON p.product_id = oi.product_id
WHERE o.status = 'completed'
GROUP BY p.product_id, p.product_name
ORDER BY revenue_usd DESC
LIMIT 3;
