-- Day 3: Which customers have never placed an order?
-- Idea: LEFT JOIN keeps every customer; customers with no order get NULL order columns.
USE sql100_ecommerce;

-- MAIN QUERY (shown in the reel)
SELECT c.customer_id, c.customer_name, c.city, c.signup_date
FROM customers AS c
LEFT JOIN orders AS o
  ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL
ORDER BY c.signup_date;

-- CHECK 1: the trap. A normal (inner) JOIN only keeps customers who have an order.
SELECT COUNT(*)                      AS customers_total,
       (SELECT COUNT(DISTINCT c.customer_id)
        FROM customers AS c
        JOIN orders AS o ON o.customer_id = c.customer_id) AS customers_kept_by_join
FROM customers;

-- CHECK 2: same answer with NOT EXISTS (also safe if a column could be NULL)
SELECT COUNT(*) AS never_ordered_not_exists
FROM customers AS c
WHERE NOT EXISTS (SELECT 1 FROM orders AS o WHERE o.customer_id = c.customer_id);

-- CHECK 3: how many of them signed up in each year
SELECT YEAR(c.signup_date) AS signup_year, COUNT(*) AS never_ordered
FROM customers AS c
LEFT JOIN orders AS o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL
GROUP BY signup_year
ORDER BY signup_year;

-- CHECK 4: by city (the answer to the caption's "Try it")
SELECT c.city, COUNT(*) AS never_ordered
FROM customers AS c
LEFT JOIN orders AS o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL
GROUP BY c.city
ORDER BY never_ordered DESC, c.city;

-- CHECK 5: average completed spend per customer who did buy (for the "what if" line)
SELECT ROUND(SUM(oi.quantity * oi.unit_price) / COUNT(DISTINCT o.customer_id), 2) AS avg_spend_usd,
       COUNT(DISTINCT o.customer_id) AS buying_customers
FROM orders AS o
JOIN order_items AS oi ON oi.order_id = o.order_id
WHERE o.status = 'completed';
