-- =====================================================
-- STEP 3: ADVANCED DATA ANALYTICS QUERIES
-- =====================================================

USE ADA_Database;

-- =====================================================
-- SECTION 1: DATA EXPLORATION
-- =====================================================
SELECT '--- CUSTOMERS OVERVIEW ---' as section;
SELECT * FROM customers LIMIT 5;

SELECT '--- PRODUCTS OVERVIEW ---' as section;
SELECT * FROM products LIMIT 5;

SELECT '--- ORDERS OVERVIEW ---' as section;
SELECT * FROM orders LIMIT 5;

-- =====================================================
-- SECTION 2: BASIC AGGREGATION
-- =====================================================
SELECT '--- TOTAL SALES BY PRODUCT ---' as section;
SELECT 
    p.product_id,
    p.product_name,
    p.category,
    p.price,
    COUNT(o.order_id) as number_of_orders,
    SUM(o.quantity) as total_quantity,
    SUM(o.total_amount) as total_revenue
FROM products p
LEFT JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name, p.category, p.price
ORDER BY total_revenue DESC;

-- =====================================================
-- SECTION 3: CUSTOMER ANALYSIS
-- =====================================================
SELECT '--- CUSTOMER PURCHASE SUMMARY ---' as section;
SELECT 
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) as purchase_count,
    SUM(o.total_amount) as total_spent,
    AVG(o.total_amount) as avg_order_value,
    MIN(o.order_date) as first_purchase,
    MAX(o.order_date) as last_purchase
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC;

-- =====================================================
-- SECTION 4: RFM ANALYSIS
-- RFM = Recency, Frequency, Monetary
-- =====================================================
SELECT '--- RFM ANALYSIS ---' as section;

WITH rfm_calculation AS (
    SELECT 
        c.customer_id,
        c.customer_name,
        -- RECENCY: Days since last purchase
        DATEDIFF(CURDATE(), MAX(o.order_date)) as recency_days,
        -- FREQUENCY: Number of purchases
        COUNT(o.order_id) as frequency,
        -- MONETARY: Total spending
        SUM(o.total_amount) as monetary_value
    FROM customers c
    LEFT JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name
),
rfm_ranked AS (
    SELECT 
        customer_id,
        customer_name,
        recency_days,
        frequency,
        monetary_value,
        -- Assign scores 1-3 for each metric
        CASE 
            WHEN recency_days IS NULL OR MAX(o.order_date) IS NULL THEN 1
            WHEN recency_days <= 60 THEN 3
            WHEN recency_days <= 180 THEN 2
            ELSE 1
        END as R_score,
        CASE 
            WHEN frequency >= 5 THEN 3
            WHEN frequency >= 3 THEN 2
            ELSE 1
        END as F_score,
        CASE 
            WHEN monetary_value >= 500 THEN 3
            WHEN monetary_value >= 200 THEN 2
            ELSE 1
        END as M_score
    FROM rfm_calculation
)
SELECT 
    customer_id,
    customer_name,
    recency_days,
    frequency,
    ROUND(monetary_value, 2) as monetary_value,
    R_score,
    F_score,
    M_score,
    CONCAT(R_score, F_score, M_score) as RFM_Segment,
    CASE 
        WHEN R_score = 3 AND F_score = 3 AND M_score = 3 THEN 'Champions'
        WHEN R_score = 3 AND F_score >= 2 AND M_score >= 2 THEN 'Loyal Customers'
        WHEN R_score >= 2 AND F_score >= 2 THEN 'At Risk'
        WHEN R_score = 1 THEN 'Lost'
        ELSE 'Potential'
    END as customer_segment
FROM rfm_ranked
ORDER BY R_score DESC, F_score DESC, M_score DESC;

-- =====================================================
-- SECTION 5: CUSTOMER LIFETIME VALUE (CLV)
-- =====================================================
SELECT '--- CUSTOMER LIFETIME VALUE (CLV) ---' as section;

WITH customer_metrics AS (
    SELECT 
        c.customer_id,
        c.customer_name,
        c.signup_date,
        COUNT(o.order_id) as total_purchases,
        SUM(o.total_amount) as total_revenue,
        AVG(o.total_amount) as avg_order_value,
        DATEDIFF(MAX(o.order_date), c.signup_date) as customer_lifetime_days
    FROM customers c
    LEFT JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name, c.signup_date
)
SELECT 
    customer_id,
    customer_name,
    total_purchases,
    ROUND(total_revenue, 2) as CLV_total_revenue,
    ROUND(avg_order_value, 2) as avg_order_value,
    ROUND(customer_lifetime_days / 365.0, 2) as customer_lifetime_years,
    CASE 
        WHEN total_revenue >= 1000 THEN 'High Value'
        WHEN total_revenue >= 300 THEN 'Medium Value'
        ELSE 'Low Value'
    END as CLV_segment
FROM customer_metrics
WHERE total_purchases > 0
ORDER BY CLV_total_revenue DESC;

-- =====================================================
-- SECTION 6: WINDOW FUNCTIONS - ROW_NUMBER
-- =====================================================
SELECT '--- ROW_NUMBER: Rank Customers by Spending ---' as section;

SELECT 
    ROW_NUMBER() OVER (ORDER BY SUM(o.total_amount) DESC) as rank,
    c.customer_id,
    c.customer_name,
    SUM(o.total_amount) as total_spent
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC;

-- =====================================================
-- SECTION 7: WINDOW FUNCTIONS - RANK & DENSE_RANK
-- =====================================================
SELECT '--- RANK: Products by Sales (with ties) ---' as section;

SELECT 
    RANK() OVER (ORDER BY SUM(o.total_amount) DESC) as rank,
    DENSE_RANK() OVER (ORDER BY SUM(o.total_amount) DESC) as dense_rank,
    p.product_name,
    p.category,
    SUM(o.total_amount) as total_revenue
FROM products p
LEFT JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY total_revenue DESC;

-- =====================================================
-- SECTION 8: WINDOW FUNCTIONS - LAG & LEAD
-- =====================================================
SELECT '--- LAG/LEAD: Monthly Order Trends ---' as section;

WITH monthly_orders AS (
    SELECT 
        DATE_FORMAT(order_date, '%Y-%m') as month,
        SUM(total_amount) as monthly_revenue
    FROM orders
    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
)
SELECT 
    month,
    ROUND(monthly_revenue, 2) as current_month_revenue,
    ROUND(LAG(monthly_revenue) OVER (ORDER BY month), 2) as previous_month_revenue,
    ROUND(LEAD(monthly_revenue) OVER (ORDER BY month), 2) as next_month_revenue,
    ROUND(monthly_revenue - LAG(monthly_revenue) OVER (ORDER BY month), 2) as month_over_month_change
FROM monthly_orders
ORDER BY month;

-- =====================================================
-- SECTION 9: WINDOW FUNCTIONS - RUNNING TOTAL
-- =====================================================
SELECT '--- RUNNING TOTAL: Cumulative Revenue ---' as section;

WITH daily_revenue AS (
    SELECT 
        order_date,
        SUM(total_amount) as daily_revenue
    FROM orders
    GROUP BY order_date
)
SELECT 
    order_date,
    ROUND(daily_revenue, 2) as daily_revenue,
    ROUND(SUM(daily_revenue) OVER (ORDER BY order_date), 2) as cumulative_revenue
FROM daily_revenue
ORDER BY order_date;

-- =====================================================
-- SECTION 10: MOVING AVERAGE - 30-DAY
-- =====================================================
SELECT '--- MOVING AVERAGE: 30-Day Revenue Trend ---' as section;

WITH daily_revenue AS (
    SELECT 
        order_date,
        SUM(total_amount) as daily_revenue
    FROM orders
    GROUP BY order_date
)
SELECT 
    order_date,
    ROUND(daily_revenue, 2) as daily_revenue,
    ROUND(
        AVG(daily_revenue) OVER (
            ORDER BY order_date 
            ROWS BETWEEN 29 PRECEDING AND CURRENT ROW
        ), 2
    ) as moving_avg_30day
FROM daily_revenue
ORDER BY order_date;

-- =====================================================
-- SECTION 11: CATEGORY PERFORMANCE
-- =====================================================
SELECT '--- CATEGORY PERFORMANCE WITH WINDOW FUNCTIONS ---' as section;

SELECT 
    p.category,
    p.product_name,
    SUM(o.total_amount) as product_revenue,
    SUM(SUM(o.total_amount)) OVER (PARTITION BY p.category) as category_total,
    ROUND(
        (SUM(o.total_amount) / SUM(SUM(o.total_amount)) OVER (PARTITION BY p.category)) * 100, 
        2
    ) as pct_of_category,
    ROW_NUMBER() OVER (PARTITION BY p.category ORDER BY SUM(o.total_amount) DESC) as rank_in_category
FROM products p
LEFT JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY category_total DESC, product_revenue DESC;

-- =====================================================
-- SECTION 12: EXECUTIVE DASHBOARD - COMPREHENSIVE VIEW
-- =====================================================
SELECT '--- EXECUTIVE DASHBOARD ---' as section;

SELECT 
    (SELECT COUNT(DISTINCT customer_id) FROM customers) as total_customers,
    (SELECT COUNT(DISTINCT product_id) FROM products) as total_products,
    (SELECT COUNT(*) FROM orders) as total_orders,
    (SELECT SUM(total_amount) FROM orders) as total_revenue,
    ROUND((SELECT AVG(total_amount) FROM orders), 2) as avg_order_value,
    (SELECT MIN(order_date) FROM orders) as first_order_date,
    (SELECT MAX(order_date) FROM orders) as last_order_date;

-- =====================================================
-- SECTION 13: CUSTOMER SEGMENT DISTRIBUTION
-- =====================================================
SELECT '--- CUSTOMER SEGMENT DISTRIBUTION ---' as section;

WITH rfm_data AS (
    SELECT 
        c.customer_id,
        c.customer_name,
        MAX(o.order_date) as last_purchase,
        COUNT(o.order_id) as purchase_count,
        SUM(o.total_amount) as total_spent,
        CASE 
            WHEN DATEDIFF(CURDATE(), MAX(o.order_date)) <= 60
                 AND COUNT(o.order_id) >= 5
                 AND SUM(o.total_amount) >= 500 THEN 'Champions'
            WHEN DATEDIFF(CURDATE(), MAX(o.order_date)) <= 180 
                 AND COUNT(o.order_id) >= 3 THEN 'Loyal'
            WHEN DATEDIFF(CURDATE(), MAX(o.order_date)) > 180 THEN 'At Risk'
            ELSE 'Potential'
        END as segment
    FROM customers c
    LEFT JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name
)
SELECT 
    segment,
    COUNT(*) as customer_count,
    ROUND(SUM(total_spent), 2) as segment_revenue,
    ROUND(AVG(total_spent), 2) as avg_segment_value
FROM rfm_data
GROUP BY segment
ORDER BY segment_revenue DESC;

-- =====================================================
-- SECTION 14: TOP CUSTOMERS DETAILED REPORT
-- =====================================================
SELECT '--- TOP 10 CUSTOMERS (DETAILED REPORT) ---' as section;

SELECT 
    ROW_NUMBER() OVER (ORDER BY SUM(o.total_amount) DESC) as customer_rank,
    c.customer_id,
    c.customer_name,
    c.city,
    c.country,
    COUNT(DISTINCT o.order_id) as purchase_count,
    MAX(o.order_date) as last_order_date,
    ROUND(SUM(o.total_amount), 2) as total_lifetime_value,
    ROUND(AVG(o.total_amount), 2) as avg_order_value
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name, c.city, c.country
ORDER BY total_lifetime_value DESC
LIMIT 10;

-- =====================================================
-- END OF ANALYTICS
-- =====================================================
