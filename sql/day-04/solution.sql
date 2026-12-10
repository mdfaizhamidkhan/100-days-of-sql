-- Day 4: What are the 10 most expensive (highest-value) orders?
-- Rule (same as Day 2): order value = SUM(quantity * price paid), on 'completed' orders only.
USE sql100_ecommerce;

-- MAIN QUERY (shown in the reel)
SELECT o.order_id,
       c.customer_name,
       c.city,
       o.order_date,
       SUM(oi.quantity * oi.unit_price) AS order_value_usd
FROM orders AS o
JOIN order_items AS oi ON oi.order_id = o.order_id
JOIN customers   AS c  ON c.customer_id = o.customer_id
WHERE o.status = 'completed'
GROUP BY o.order_id, c.customer_name, c.city, o.order_date
ORDER BY order_value_usd DESC
LIMIT 10;

-- CHECK 1: the trap. Without the status filter, a cancelled order (#1288) ranks 5th.
SELECT o.order_id, o.status,
       SUM(oi.quantity * oi.unit_price) AS order_value_usd
FROM orders AS o
JOIN order_items AS oi ON oi.order_id = o.order_id
GROUP BY o.order_id, o.status
ORDER BY order_value_usd DESC
LIMIT 10;

-- CHECK 2: what is inside the #1 order
SELECT p.product_name, oi.quantity, oi.unit_price,
       oi.quantity * oi.unit_price AS line_total_usd
FROM order_items AS oi
JOIN products AS p ON p.product_id = oi.product_id
WHERE oi.order_id = 1428
ORDER BY line_total_usd DESC;

-- CHECK 3: how big is a normal order? (average across all completed orders)
SELECT COUNT(*)                      AS completed_orders,
       ROUND(AVG(order_value), 2)    AS avg_order_usd,
       MAX(order_value)              AS max_order_usd,
       ROUND(MAX(order_value) / AVG(order_value), 1) AS top_vs_average
FROM (
  SELECT o.order_id, SUM(oi.quantity * oi.unit_price) AS order_value
  FROM orders AS o
  JOIN order_items AS oi ON oi.order_id = o.order_id
  WHERE o.status = 'completed'
  GROUP BY o.order_id
) AS t;

-- CHECK 4: top 10 by city (the answer to the caption's "Try it")
SELECT city, COUNT(*) AS orders_in_top_10
FROM (
  SELECT o.order_id, c.city, SUM(oi.quantity * oi.unit_price) AS order_value
  FROM orders AS o
  JOIN order_items AS oi ON oi.order_id = o.order_id
  JOIN customers   AS c  ON c.customer_id = o.customer_id
  WHERE o.status = 'completed'
  GROUP BY o.order_id, c.city
  ORDER BY order_value DESC
  LIMIT 10
) AS top10
GROUP BY city
ORDER BY orders_in_top_10 DESC, city;

-- ALTERNATIVE: rank every order with a window function (useful when you also need ties)
SELECT *
FROM (
  SELECT o.order_id,
         SUM(oi.quantity * oi.unit_price) AS order_value_usd,
         RANK() OVER (ORDER BY SUM(oi.quantity * oi.unit_price) DESC) AS value_rank
  FROM orders AS o
  JOIN order_items AS oi ON oi.order_id = o.order_id
  WHERE o.status = 'completed'
  GROUP BY o.order_id
) AS ranked
WHERE value_rank <= 10
ORDER BY value_rank;
