-- =====================================================
-- STEP 2: INSERT SAMPLE DATA
-- =====================================================

USE ADA_Database;

-- Clear existing data (optional - for fresh start)
-- Disable foreign key checks to allow truncation
SET FOREIGN_KEY_CHECKS=0;
TRUNCATE TABLE orders;
TRUNCATE TABLE customers;
TRUNCATE TABLE products;
SET FOREIGN_KEY_CHECKS=1;

-- =====================================================
-- INSERT CUSTOMERS
-- =====================================================
INSERT INTO customers (customer_name, signup_date, city, country) VALUES
('John Smith', '2023-01-15', 'New York', 'USA'),
('Sarah Johnson', '2023-02-20', 'Los Angeles', 'USA'),
('Mike Brown', '2023-03-10', 'Chicago', 'USA'),
('Emma Wilson', '2023-04-05', 'Houston', 'USA'),
('David Lee', '2023-05-12', 'Phoenix', 'USA'),
('Lisa Anderson', '2023-06-18', 'Philadelphia', 'USA'),
('Robert Martinez', '2023-07-22', 'San Antonio', 'USA'),
('Jennifer Taylor', '2023-08-30', 'San Diego', 'USA'),
('James Thomas', '2023-09-14', 'Dallas', 'USA'),
('Mary Jackson', '2023-10-25', 'San Jose', 'USA'),
('Charles White', '2023-11-05', 'Austin', 'USA'),
('Patricia Harris', '2023-12-10', 'Jacksonville', 'USA'),
('Michael Martin', '2024-01-20', 'Fort Worth', 'USA'),
('Linda Thompson', '2024-02-15', 'Columbus', 'USA'),
('Daniel Garcia', '2024-03-18', 'Charlotte', 'USA'),
('Barbara Moore', '2024-04-22', 'San Francisco', 'USA'),
('Matthew Davis', '2024-05-30', 'Indianapolis', 'USA'),
('Susan Rodriguez', '2024-06-12', 'Austin', 'USA'),
('Jeffrey Lewis', '2024-07-25', 'Boston', 'USA'),
('Jessica Lee', '2024-08-08', 'Nashville', 'USA');

-- =====================================================
-- INSERT PRODUCTS
-- =====================================================
INSERT INTO products (product_name, category, price) VALUES
('Laptop Pro', 'Electronics', 1299.99),
('Wireless Mouse', 'Electronics', 29.99),
('USB-C Cable', 'Electronics', 9.99),
('Monitor 27"', 'Electronics', 299.99),
('Keyboard Mechanical', 'Electronics', 79.99),
('Running Shoes', 'Sports', 89.99),
('Yoga Mat', 'Sports', 24.99),
('Basketball', 'Sports', 34.99),
('Dumbbells Set', 'Sports', 49.99),
('Coffee Maker', 'Home', 59.99),
('Blender', 'Home', 44.99),
('Microwave', 'Home', 129.99),
('Toaster', 'Home', 39.99),
('Coffee Beans 1kg', 'Grocery', 12.99),
('Protein Powder', 'Grocery', 34.99),
('Multivitamins', 'Health', 19.99),
('Yoga Pants', 'Sports', 54.99),
('Headphones', 'Electronics', 149.99),
('Phone Case', 'Electronics', 19.99),
('Power Bank', 'Electronics', 34.99);

-- =====================================================
-- INSERT ORDERS (12 months of transaction data)
-- =====================================================
INSERT INTO orders (customer_id, product_id, order_date, quantity, total_amount) VALUES
-- Customer 1 (2024 orders)
(1, 1, '2024-01-10', 1, 1299.99),
(1, 2, '2024-02-15', 2, 59.98),
(1, 3, '2024-04-20', 3, 29.97),
(1, 5, '2024-06-10', 1, 79.99),
(1, 10, '2024-08-25', 1, 59.99),
(1, 18, '2024-10-15', 1, 149.99),

-- Customer 2 (2024 orders)
(2, 2, '2024-01-05', 1, 29.99),
(2, 6, '2024-02-12', 2, 179.98),
(2, 7, '2024-03-18', 1, 24.99),
(2, 10, '2024-05-20', 1, 59.99),
(2, 14, '2024-07-08', 2, 25.98),

-- Customer 3 (2024 orders)
(3, 4, '2024-01-15', 1, 299.99),
(3, 5, '2024-02-20', 1, 79.99),
(3, 9, '2024-04-10', 2, 99.98),
(3, 15, '2024-06-15', 1, 34.99),

-- Customer 4 (2024 orders)
(4, 1, '2024-01-20', 1, 1299.99),
(4, 6, '2024-03-10', 1, 89.99),
(4, 16, '2024-05-25', 2, 39.98),
(4, 17, '2024-07-30', 1, 54.99),

-- Customer 5 (2024 orders)
(5, 2, '2024-02-05', 3, 89.97),
(5, 8, '2024-03-15', 1, 34.99),
(5, 11, '2024-05-10', 1, 44.99),
(5, 12, '2024-07-20', 1, 129.99),

-- Customer 6 (2024 orders)
(6, 3, '2024-01-12', 5, 49.95),
(6, 10, '2024-03-22', 2, 119.98),
(6, 14, '2024-06-05', 3, 38.97),

-- Customer 7 (2024 orders)
(7, 4, '2024-02-08', 1, 299.99),
(7, 18, '2024-04-15', 1, 149.99),
(7, 20, '2024-08-10', 2, 69.98),

-- Customer 8 (2024 orders)
(8, 1, '2024-01-25', 1, 1299.99),
(8, 7, '2024-03-30', 2, 49.98),
(8, 13, '2024-05-15', 1, 39.99),
(8, 19, '2024-09-20', 3, 59.97),

-- Customer 9 (2024 orders)
(9, 2, '2024-02-14', 2, 59.98),
(9, 9, '2024-04-22', 1, 49.99),
(9, 15, '2024-06-30', 2, 69.98),

-- Customer 10 (2024 orders)
(10, 5, '2024-01-18', 1, 79.99),
(10, 11, '2024-03-25', 1, 44.99),
(10, 14, '2024-07-10', 1, 12.99),
(10, 20, '2024-09-05', 2, 69.98),

-- Customer 11 (2024 orders)
(11, 3, '2024-02-20', 4, 39.96),
(11, 10, '2024-04-28', 1, 59.99),
(11, 16, '2024-08-15', 1, 19.99),

-- Customer 12 (2024 orders)
(12, 4, '2024-01-30', 1, 299.99),
(12, 6, '2024-05-12', 1, 89.99),
(12, 18, '2024-07-22', 1, 149.99),

-- Customer 13 (2024 orders)
(13, 1, '2024-03-05', 1, 1299.99),
(13, 2, '2024-05-15', 2, 59.98),

-- Customer 14 (2024 orders)
(14, 7, '2024-02-10', 1, 24.99),
(14, 12, '2024-06-20', 1, 129.99),
(14, 17, '2024-08-30', 2, 109.98),

-- Customer 15 (2024 orders)
(15, 5, '2024-01-22', 1, 79.99),
(15, 9, '2024-04-05', 2, 99.98),
(15, 19, '2024-09-15', 1, 19.99),

-- Customer 16 (2024 orders)
(16, 4, '2024-02-28', 1, 299.99),
(16, 14, '2024-05-30', 2, 25.98),

-- Customer 17 (2024 orders)
(17, 3, '2024-01-08', 3, 29.97),
(17, 11, '2024-04-12', 1, 44.99),
(17, 15, '2024-07-25', 1, 34.99),

-- Customer 18 (2024 orders)
(18, 2, '2024-03-15', 1, 29.99),
(18, 10, '2024-06-10', 2, 119.98),
(18, 20, '2024-08-20', 1, 34.99),

-- Customer 19 (2024 orders)
(19, 1, '2024-02-05', 1, 1299.99),
(19, 6, '2024-04-18', 1, 89.99),

-- Customer 20 (2024 orders)
(20, 7, '2024-01-15', 2, 49.98),
(20, 13, '2024-05-22', 1, 39.99),
(20, 18, '2024-09-10', 1, 149.99);

-- Verify data
SELECT COUNT(*) as total_customers FROM customers;
SELECT COUNT(*) as total_products FROM products;
SELECT COUNT(*) as total_orders FROM orders;
