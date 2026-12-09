
-- ==========================================
-- Project: Retail Sales Analysis
-- File: 01_database_setup.sql
-- Database: retail_sales_project
-- Description: Create tables and insert sample data
-- ==========================================

-- 1. CUSTOMERS TABLE
CREATE TABLE IF NOT EXISTS customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    signup_date DATE
);

-- 2. PRODUCTS TABLE
CREATE TABLE IF NOT EXISTS products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price NUMERIC(10,2),
    cost NUMERIC(10,2)
);

-- 3. ORDERS TABLE
CREATE TABLE IF NOT EXISTS orders (
    order_id INT PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date DATE,
    total_amount NUMERIC(10,2),
    order_status VARCHAR(30)
);

-- 4. ORDER ITEMS TABLE
CREATE TABLE IF NOT EXISTS order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT,
    unit_price NUMERIC(10,2)
);

-- 5. PAYMENTS TABLE
CREATE TABLE IF NOT EXISTS payments (
    payment_id INT PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    payment_date DATE,
    payment_method VARCHAR(50),
    payment_amount NUMERIC(10,2),
    payment_status VARCHAR(30)
);

-- INSERT CUSTOMERS
INSERT INTO customers VALUES
(1, 'Ali', 'Lahore', '2026-01-10'),
(2, 'Sara', 'Karachi', '2026-02-15'),
(3, 'Ahmed', 'Islamabad', '2026-03-20'),
(4, 'Ayesha', 'Lahore', '2026-04-05'),
(5, 'Usman', 'Karachi', '2026-05-12')
ON CONFLICT (customer_id) DO NOTHING;

-- INSERT PRODUCTS
INSERT INTO products VALUES
(1, 'Laptop', 'Electronics', 100000, 80000),
(2, 'Mobile', 'Electronics', 50000, 40000),
(3, 'Chair', 'Furniture', 10000, 7000),
(4, 'Table', 'Furniture', 20000, 15000),
(5, 'Headphones', 'Electronics', 5000, 3000)
ON CONFLICT (product_id) DO NOTHING;

-- INSERT ORDERS
INSERT INTO orders VALUES
(101, 1, '2026-06-01', 100000, 'Completed'),
(102, 2, '2026-06-02', 50000, 'Completed'),
(103, 3, '2026-06-03', 15000, 'Pending'),
(104, 4, '2026-06-04', 20000, 'Completed'),
(105, 5, '2026-06-05', 5000, 'Cancelled')
ON CONFLICT (order_id) DO NOTHING;

-- INSERT ORDER ITEMS
INSERT INTO order_items VALUES
(1, 101, 1, 1, 100000),
(2, 101, 5, 1, 5000),
(3, 102, 2, 1, 50000),
(4, 103, 3, 2, 10000),
(5, 104, 4, 1, 20000),
(6, 105, 5, 1, 5000)
ON CONFLICT (order_item_id) DO NOTHING;

-- INSERT PAYMENTS
INSERT INTO payments VALUES
(1, 101, '2026-06-01', 'Credit Card', 100000, 'Paid'),
(2, 102, '2026-06-02', 'Cash', 50000, 'Paid'),
(3, 103, '2026-06-03', 'Bank Transfer', 15000, 'Pending'),
(4, 104, '2026-06-04', 'Cash', 20000, 'Paid'),
(5, 105, '2026-06-05', 'Credit Card', 5000, 'Failed')
ON CONFLICT (payment_id) DO NOTHING;

-- END OF DATABASE SETUP
