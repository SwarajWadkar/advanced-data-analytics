# SQL Quick Reference - Window Functions & Analytics

## 🎯 RFM Analysis Pattern

```sql
-- Calculate RFM scores for customer segmentation
WITH rfm_calculation AS (
    SELECT 
        c.customer_id,
        c.customer_name,
        DATEDIFF(CURDATE(), MAX(o.order_date)) as recency_days,  -- Days since last purchase
        COUNT(o.order_id) as frequency,                           -- Number of purchases
        SUM(o.total_amount) as monetary_value                     -- Total spending
    FROM customers c
    LEFT JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name
)
SELECT 
    customer_id,
    customer_name,
    recency_days,
    frequency,
    monetary_value,
    CASE WHEN recency_days <= 60 THEN 3 ELSE 1 END as R_score,
    CASE WHEN frequency >= 5 THEN 3 ELSE 1 END as F_score,
    CASE WHEN monetary_value >= 500 THEN 3 ELSE 1 END as M_score
FROM rfm_calculation;
```

## 📊 Running Total (Cumulative Sum)

```sql
-- Calculate cumulative revenue over time
WITH daily_revenue AS (
    SELECT order_date, SUM(total_amount) as daily_revenue
    FROM orders
    GROUP BY order_date
)
SELECT 
    order_date,
    daily_revenue,
    SUM(daily_revenue) OVER (ORDER BY order_date) as cumulative_revenue
FROM daily_revenue
ORDER BY order_date;
```

## 📈 Moving Average

```sql
-- 30-day moving average
SELECT 
    order_date,
    total_amount,
    AVG(total_amount) OVER (
        ORDER BY order_date 
        ROWS BETWEEN 29 PRECEDING AND CURRENT ROW
    ) as moving_avg_30day
FROM orders
ORDER BY order_date;
```

## 🏆 Ranking - ROW_NUMBER vs RANK vs DENSE_RANK

```sql
-- ROW_NUMBER: Sequential position (1,2,3,4...)
-- RANK: With gaps on ties (1,1,3,4...)
-- DENSE_RANK: Without gaps on ties (1,1,2,3)

SELECT 
    customer_name,
    total_spent,
    ROW_NUMBER() OVER (ORDER BY total_spent DESC) as row_num,
    RANK() OVER (ORDER BY total_spent DESC) as rank,
    DENSE_RANK() OVER (ORDER BY total_spent DESC) as dense_rank
FROM customer_totals;
```

## ⏪ LAG & LEAD - Access Previous/Next Row

```sql
-- Compare with previous and next months
SELECT 
    month,
    revenue,
    LAG(revenue) OVER (ORDER BY month) as previous_month,
    LEAD(revenue) OVER (ORDER BY month) as next_month,
    revenue - LAG(revenue) OVER (ORDER BY month) as month_over_month
FROM monthly_revenue;
```

## 👥 Partition By - Group Window Functions

```sql
-- Rank products within each category
SELECT 
    category,
    product_name,
    revenue,
    RANK() OVER (PARTITION BY category ORDER BY revenue DESC) as rank_in_category
FROM products_revenue;
```

## 💰 Customer Lifetime Value (CLV)

```sql
-- Calculate total value each customer generates
SELECT 
    customer_id,
    customer_name,
    COUNT(DISTINCT order_id) as total_orders,
    SUM(total_amount) as lifetime_value,
    AVG(total_amount) as avg_order_value,
    DATEDIFF(MAX(order_date), signup_date) as days_as_customer
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY customer_id, customer_name, signup_date;
```

## 🔄 Window Frame Syntax

```sql
-- Different window frame definitions
ROWS BETWEEN 29 PRECEDING AND CURRENT ROW        -- Last 30 rows including current
ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW -- All rows from start to current
ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING -- Current row to end
RANGE BETWEEN INTERVAL 30 DAY PRECEDING AND CURRENT ROW -- 30-day range
```

## 📊 Common Aggregates with OVER

```sql
SELECT 
    customer_id,
    order_amount,
    SUM(order_amount) OVER (PARTITION BY customer_id) as customer_total,
    SUM(order_amount) OVER (ORDER BY order_date) as running_total,
    COUNT(*) OVER (PARTITION BY customer_id) as customer_order_count,
    AVG(order_amount) OVER (PARTITION BY customer_id) as customer_avg,
    MAX(order_amount) OVER () as max_order_overall
FROM orders;
```

## 🎯 Customer Segmentation Pattern

```sql
-- Comprehensive customer segmentation
WITH metrics AS (
    SELECT 
        c.customer_id,
        COUNT(DISTINCT o.order_id) as purchase_count,
        SUM(o.total_amount) as total_spent,
        MAX(o.order_date) as last_purchase,
        DATEDIFF(CURDATE(), MAX(o.order_date)) as days_since_purchase
    FROM customers c
    LEFT JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.customer_id
)
SELECT 
    customer_id,
    purchase_count,
    total_spent,
    CASE 
        WHEN days_since_purchase <= 60 AND purchase_count >= 5 THEN 'Active VIP'
        WHEN days_since_purchase <= 180 AND purchase_count >= 2 THEN 'Active Regular'
        WHEN days_since_purchase > 180 THEN 'Inactive'
        ELSE 'New'
    END as segment
FROM metrics;
```

## 📅 Date Calculations

```sql
-- Useful date operations
SELECT 
    DATEDIFF(date1, date2) as days_between,                    -- Days difference
    DATE_FORMAT(order_date, '%Y-%m') as year_month,           -- Format date
    DATE_FORMAT(order_date, '%Y-%U') as year_week,            -- Week number
    YEAR(order_date) as year,
    MONTH(order_date) as month,
    DAY(order_date) as day,
    QUARTER(order_date) as quarter,
    DAYNAME(order_date) as day_name,
    DATE_ADD(order_date, INTERVAL 30 DAY) as date_plus_30    -- Add days
FROM orders;
```

## 💡 Performance Tips

1. **Use WHERE before GROUP BY** - Filters reduce data early
2. **Index on join columns** - Makes joins faster
3. **Index on PARTITION BY columns** - Speeds window functions
4. **Use LIMIT in testing** - Verify results before full run
5. **Window functions are fast** - Don't need separate passes

---

## 🚀 Try These Exercises

### Exercise 1: Find top 5 products by revenue
```sql
-- Your solution here
SELECT 
    product_id,
    product_name,
    SUM(total_amount) as total_revenue
FROM products p
LEFT JOIN orders o ON p.product_id = o.product_id
GROUP BY product_id, product_name
ORDER BY total_revenue DESC
LIMIT 5;
```

### Exercise 2: Calculate month-by-month revenue growth
```sql
-- Your solution here
-- Create monthly revenue using DATE_FORMAT
-- Use LAG to get previous month
-- Calculate percentage change
```

### Exercise 3: Find customers who spent more than average
```sql
-- Your solution here
-- Calculate average spending
-- Compare each customer to average
```

### Exercise 4: Create a customer tier (Top/Middle/Bottom 3 segments)
```sql
-- Your solution here
-- Use NTILE(3) window function
-- Assign tiers based on total spending
```

---

**Remember:** Window functions process data efficiently without reducing rows. Use them for analytics!
