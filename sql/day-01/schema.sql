-- Day 1: e-commerce tables (reused by later e-commerce days)
-- Money is in USD. Re-running this file rebuilds these five tables from empty.
CREATE DATABASE IF NOT EXISTS sql100_ecommerce
  CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE sql100_ecommerce;

DROP TABLE IF EXISTS order_items, orders, products, categories, customers;

CREATE TABLE categories (
  category_id   INT PRIMARY KEY,
  category_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE products (
  product_id   INT PRIMARY KEY,
  product_name VARCHAR(100) NOT NULL,
  category_id  INT NOT NULL,
  list_price   DECIMAL(10,2) NOT NULL CHECK (list_price > 0),
  FOREIGN KEY (category_id) REFERENCES categories (category_id)
);

CREATE TABLE customers (
  customer_id   INT PRIMARY KEY,
  customer_name VARCHAR(100) NOT NULL,
  city          VARCHAR(50) NOT NULL,
  signup_date   DATE NOT NULL
);

-- One row per order
CREATE TABLE orders (
  order_id    INT PRIMARY KEY,
  customer_id INT NOT NULL,
  order_date  DATE NOT NULL,
  status      ENUM('completed','cancelled','returned') NOT NULL,
  FOREIGN KEY (customer_id) REFERENCES customers (customer_id)
);

-- One row per product within an order
CREATE TABLE order_items (
  order_item_id INT PRIMARY KEY,
  order_id      INT NOT NULL,
  product_id    INT NOT NULL,
  quantity      INT NOT NULL CHECK (quantity > 0),
  unit_price    DECIMAL(10,2) NOT NULL CHECK (unit_price > 0),
  UNIQUE (order_id, product_id),
  FOREIGN KEY (order_id) REFERENCES orders (order_id),
  FOREIGN KEY (product_id) REFERENCES products (product_id)
);
