-- ============================================
-- E-COMMERCE DATABASE ASSIGNMENT
-- ============================================

-- Create database
CREATE DATABASE IF NOT EXISTS ecommerce;
USE ecommerce;

-- ============================================
-- TABLE CREATION
-- ============================================

-- Create customers table
CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    address VARCHAR(255)
);

-- Create orders table
CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

-- Create products table
CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    description TEXT
);

-- ============================================
-- INSERT SAMPLE DATA
-- ============================================

-- Insert customers
INSERT INTO customers (name, email, address) VALUES
('John Doe', 'john@example.com', '123 Main St, New York'),
('Jane Smith', 'jane@example.com', '456 Oak Ave, Los Angeles'),
('Bob Johnson', 'bob@example.com', '789 Pine Rd, Chicago'),
('Alice Brown', 'alice@example.com', '321 Elm St, Houston'),
('Charlie Wilson', 'charlie@example.com', '654 Maple Dr, Phoenix');

-- Insert products
INSERT INTO products (name, price, description) VALUES
('Product A', 29.99, 'High-quality product A'),
('Product B', 49.99, 'Premium product B'),
('Product C', 39.99, 'Standard product C'),
('Product D', 19.99, 'Budget-friendly product D'),
('Product E', 89.99, 'Luxury product E');

-- Insert orders
INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2024-12-15', 129.98),
(2, '2024-12-20', 199.95),
(1, '2024-12-25', 89.99),
(3, '2024-11-10', 49.99),
(4, '2024-12-28', 159.97),
(2, '2024-12-30', 79.98),
(5, '2024-12-29', 29.99);

-- ============================================
-- QUERIES
-- ============================================

-- Query 1: Retrieve all customers who have placed an order in the last 30 days
SELECT DISTINCT c.id, c.name, c.email, c.address
FROM customers c
JOIN orders o ON c.id = o.customer_id
WHERE o.order_date >= DATE_SUB(CURDATE(), INTERVAL 30 DAY);

-- Query 2: Get the total amount of all orders placed by each customer
SELECT c.id, c.name, SUM(o.total_amount) AS total_spent
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
GROUP BY c.id, c.name
ORDER BY total_spent DESC;

-- Query 3: Update the price of Product C to 45.00
UPDATE products
SET price = 45.00
WHERE name = 'Product C';

-- Query 4: Add a new column discount to the products table
ALTER TABLE products
ADD COLUMN discount DECIMAL(5, 2) DEFAULT 0.00;

-- Query 5: Retrieve the top 3 products with the highest price
SELECT id, name, price, description
FROM products
ORDER BY price DESC
LIMIT 3;

-- Query 6: Get the names of customers who have ordered Product A
-- Note: This requires an order_items table which will be created in Query 9
-- For now, this is a placeholder query that will work after normalization

-- Query 7: Join the orders and customers tables to retrieve customer's name and order date for each order
SELECT c.name AS customer_name, o.order_date, o.total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.id
ORDER BY o.order_date DESC;

-- Query 8: Retrieve the orders with a total amount greater than 150.00
SELECT o.id, o.customer_id, c.name AS customer_name, o.order_date, o.total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.id
WHERE o.total_amount > 150.00
ORDER BY o.total_amount DESC;

-- Query 9: Normalize the database by creating order_items table
CREATE TABLE order_items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Insert sample order items data
INSERT INTO order_items (order_id, product_id, quantity, price) VALUES
(1, 1, 2, 29.99),
(1, 3, 1, 39.99),
(2, 2, 2, 49.99),
(2, 5, 1, 89.99),
(3, 5, 1, 89.99),
(4, 2, 1, 49.99),
(5, 1, 1, 29.99),
(5, 3, 2, 39.99),
(5, 2, 1, 49.99),
(6, 1, 1, 29.99),
(6, 2, 1, 49.99),
(7, 1, 1, 29.99);

-- Query 6 (Updated): Get the names of customers who have ordered Product A
SELECT DISTINCT c.name
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
WHERE p.name = 'Product A';

-- Query 10: Retrieve the average total of all orders
SELECT AVG(total_amount) AS average_order_total
FROM orders;

-- ============================================
-- ADDITIONAL VERIFICATION QUERIES
-- ============================================

-- View all customers
SELECT * FROM customers;

-- View all products
SELECT * FROM products;

-- View all orders
SELECT * FROM orders;

-- View all order items
SELECT * FROM order_items;

-- View complete order details with customer and product information
SELECT 
    o.id AS order_id,
    c.name AS customer_name,
    o.order_date,
    p.name AS product_name,
    oi.quantity,
    oi.price,
    (oi.quantity * oi.price) AS item_total
FROM orders o
JOIN customers c ON o.customer_id = c.id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
ORDER BY o.id, p.name;
