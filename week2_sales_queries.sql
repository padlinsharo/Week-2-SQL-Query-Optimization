-- Week 2: SQL Query Development and Optimization
-- Database: Week2_SalesDB
-- MySQL 8.x

CREATE DATABASE IF NOT EXISTS Week2_SalesDB;
USE Week2_SalesDB;

-- 1. Create tables
CREATE TABLE IF NOT EXISTS Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    email VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE IF NOT EXISTS Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE IF NOT EXISTS OrderDetails (
    detail_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    subtotal DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- 2. Sample data
INSERT INTO Customers VALUES
(1, 'Arun', 'Chennai', 'arun@gmail.com'),
(2, 'Priya', 'Coimbatore', 'priya@gmail.com'),
(3, 'Rahul', 'Madurai', 'rahul@gmail.com'),
(4, 'Divya', 'Chennai', 'divya@gmail.com'),
(5, 'Kumar', 'Salem', 'kumar@gmail.com');

INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 50000),
(102, 'Mobile', 'Electronics', 20000),
(103, 'Keyboard', 'Accessories', 1500),
(104, 'Mouse', 'Accessories', 800),
(105, 'Monitor', 'Electronics', 12000);

INSERT INTO Orders VALUES
(1001, 1, '2026-11-01', 51500),
(1002, 2, '2026-11-03', 20000),
(1003, 3, '2026-11-05', 12800),
(1004, 1, '2026-11-08', 20800),
(1005, 4, '2026-11-10', 50000),
(1006, 5, '2026-11-12', 23000);

INSERT INTO OrderDetails VALUES
(1, 1001, 101, 1, 50000),
(2, 1001, 103, 1, 1500),
(3, 1002, 102, 1, 20000),
(4, 1003, 105, 1, 12000),
(5, 1003, 104, 1, 800),
(6, 1004, 102, 1, 20000),
(7, 1004, 104, 1, 800),
(8, 1005, 101, 1, 50000),
(9, 1006, 102, 1, 20000),
(10, 1006, 103, 2, 3000);

-- 3. Retrieval queries
SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM OrderDetails;

-- 4. Multi-table JOIN
SELECT o.order_id, c.customer_name, o.order_date,
       p.product_name, od.quantity, od.subtotal
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
JOIN OrderDetails od ON o.order_id = od.order_id
JOIN Products p ON od.product_id = p.product_id;

-- 5. Aggregation: customer spending
SELECT c.customer_name, SUM(o.total_amount) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name;

-- 6. Product-wise sales
SELECT p.product_name,
       SUM(od.quantity) AS total_quantity_sold,
       SUM(od.subtotal) AS total_sales
FROM Products p
JOIN OrderDetails od ON p.product_id = od.product_id
GROUP BY p.product_name;

-- 7. HAVING and ORDER BY
SELECT c.customer_name, SUM(o.total_amount) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name
HAVING SUM(o.total_amount) > 30000
ORDER BY total_spent DESC;

-- 8. Query plan before adding the composite index.
-- Run this before the CREATE INDEX statement below if you want a fresh
-- before-index EXPLAIN screenshot on your own database.
EXPLAIN
SELECT order_id, customer_id, order_date, total_amount
FROM Orders
WHERE customer_id = 1
  AND order_date >= '2026-11-01';

-- 9. Composite index for customer + date filtering
CREATE INDEX idx_orders_customer_date
ON Orders(customer_id, order_date);

SHOW INDEX FROM Orders;

-- 10. Query plan after adding the composite index
EXPLAIN
SELECT order_id, customer_id, order_date, total_amount
FROM Orders
WHERE customer_id = 1
  AND order_date >= '2026-11-01';

-- 11. Safe data modification example
-- This is the updated city value used in the completed practice.
UPDATE Customers
SET city = 'Salem'
WHERE customer_id = 5;

SELECT * FROM Customers;
