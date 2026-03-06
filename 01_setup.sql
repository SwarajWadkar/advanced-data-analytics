-- =====================================================
-- STEP 1: CREATE DATABASE AND TABLES
-- Advanced Data Analytics (ADA) Project
-- =====================================================

-- Create Database
CREATE DATABASE IF NOT EXISTS ADA_Database;
USE ADA_Database;

-- =====================================================
-- TABLE 1: CUSTOMERS
-- =====================================================
CREATE TABLE IF NOT EXISTS customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    signup_date DATE NOT NULL,
    city VARCHAR(50),
    country VARCHAR(50),
    INDEX idx_signup_date (signup_date)
);

-- =====================================================
-- TABLE 2: PRODUCTS
-- =====================================================
CREATE TABLE IF NOT EXISTS products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10, 2) NOT NULL,
    INDEX idx_category (category)
);

-- =====================================================
-- TABLE 3: ORDERS
-- =====================================================
CREATE TABLE IF NOT EXISTS orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    order_date DATE NOT NULL,
    quantity INT NOT NULL,
    total_amount DECIMAL(12, 2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    INDEX idx_customer_id (customer_id),
    INDEX idx_order_date (order_date),
    INDEX idx_product_id (product_id)
);

-- Verify tables created
SHOW TABLES;
