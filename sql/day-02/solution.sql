-- Day 2: How much revenue has the store generated?
-- Rule: revenue = quantity * price paid, on 'completed' orders only.
USE sql100_ecommerce;

-- MAIN QUERY (shown in the reel)
SELECT
  COUNT(DISTINCT o.order_id)       AS orders,
  SUM(oi.quantity)                 AS units,
  SUM(oi.quantity * oi.unit_price) AS revenue_usd
FROM orders AS o
JOIN order_items AS oi ON oi.order_id = o.order_id
WHERE o.status = 'completed';

-- CHECK 1: money by order status (shows what the filter removes)
SELECT o.status,
       COUNT(DISTINCT o.order_id)       AS orders,
       SUM(oi.quantity * oi.unit_price) AS amount_usd
FROM orders AS o
JOIN order_items AS oi ON oi.order_id = o.order_id
GROUP BY o.status
ORDER BY amount_usd DESC;

-- CHECK 2: the wrong answer (no status filter)
SELECT SUM(quantity * unit_price) AS all_orders_usd
FROM order_items;

-- CHECK 3: another wrong answer (quantity forgotten)
SELECT SUM(oi.unit_price) AS without_quantity_usd
FROM orders AS o
JOIN order_items AS oi ON oi.order_id = o.order_id
WHERE o.status = 'completed';

-- ALTERNATIVE: revenue by year
SELECT YEAR(o.order_date)               AS order_year,
       SUM(oi.quantity * oi.unit_price) AS revenue_usd
FROM orders AS o
JOIN order_items AS oi ON oi.order_id = o.order_id
WHERE o.status = 'completed'
GROUP BY order_year
ORDER BY order_year;
