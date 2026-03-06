# ADA PROJECT - GETTING STARTED GUIDE

## 🚀 Quick Start (5 minutes)

### 1. View Your Results
```bash
# Open the analysis results
notepad results.txt
```

### 2. Connect to Database
```bash
# From PowerShell or Command Prompt
mysql -h localhost -u root -p -e "USE ADA_Database; SHOW TABLES;"

# When prompted for password, enter: admin
```

### 3. Run Individual Queries
```sql
-- Connect to database
mysql -h localhost -u root -padmin ADA_Database

-- View all customers
SELECT * FROM customers;

-- View all products
SELECT * FROM products LIMIT 5;

-- View sample orders
SELECT * FROM orders LIMIT 5;
```

---

## 📚 Project Files Explained

| File | Size | Purpose |
|------|------|---------|
| **01_setup.sql** | 1.7 KB | Creates database and 3 normalized tables with indexes |
| **02_sample_data.sql** | 5.9 KB | Inserts 20 customers, 20 products, and 67 orders |
| **03_analysis.sql** | 11.9 KB | 14 different analytics queries covering all SQL patterns |
| **README.md** | 7.1 KB | Comprehensive documentation of all analytics |
| **SQL_QUICK_REFERENCE.md** | 6.8 KB | Copy-paste SQL patterns for your own projects |
| **results.txt** | 6.3 KB | Output from all analytics queries |

---

## 🎯 Try These Queries Now

### Query 1: Top 5 Customers by Spending
Copy and run this in MySQL:
```sql
USE ADA_Database;

SELECT 
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) as purchase_count,
    ROUND(SUM(o.total_amount), 2) as total_spent
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC
LIMIT 5;
```

### Query 2: RFM Segmentation (Key Business Insight!)
```sql
USE ADA_Database;

WITH rfm AS (
    SELECT 
        c.customer_id,
        c.customer_name,
        DATEDIFF(CURDATE(), MAX(o.order_date)) as days_since_purchase,
        COUNT(o.order_id) as purchase_frequency,
        ROUND(SUM(o.total_amount), 2) as total_spent
    FROM customers c
    LEFT JOIN orders o ON c.customer_id = o.customer_id
    WHERE o.order_id IS NOT NULL
    GROUP BY c.customer_id, c.customer_name
)
SELECT 
    customer_id,
    customer_name,
    days_since_purchase,
    purchase_frequency,
    total_spent,
    CASE 
        WHEN days_since_purchase <= 60 AND purchase_frequency >= 5 THEN 'Champion'
        WHEN days_since_purchase <= 180 AND purchase_frequency >= 2 THEN 'Loyal'
        WHEN days_since_purchase > 180 THEN 'At Risk'
        ELSE 'Potential'
    END as customer_segment
FROM rfm
ORDER BY total_spent DESC;
```

### Query 3: Monthly Revenue Trend (LAG/LEAD Window Function)
```sql
USE ADA_Database;

WITH monthly_sales AS (
    SELECT 
        DATE_FORMAT(order_date, '%Y-%m') as month,
        ROUND(SUM(total_amount), 2) as monthly_revenue
    FROM orders
    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
)
SELECT 
    month,
    monthly_revenue,
    ROUND(LAG(monthly_revenue) OVER (ORDER BY month), 2) as previous_month,
    ROUND(LEAD(monthly_revenue) OVER (ORDER BY month), 2) as next_month,
    ROUND(
        monthly_revenue - LAG(monthly_revenue) OVER (ORDER BY month), 
        2
    ) as month_over_month_change
FROM monthly_sales
ORDER BY month;
```

### Query 4: Running Total (Cumulative Revenue)
```sql
USE ADA_Database;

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
        SUM(daily_revenue) OVER (ORDER BY order_date), 
        2
    ) as cumulative_revenue
FROM daily_revenue
ORDER BY order_date;
```

### Query 5: Customer Lifetime Value
```sql
USE ADA_Database;

SELECT 
    c.customer_id,
    c.customer_name,
    c.city,
    COUNT(o.order_id) as total_orders,
    ROUND(SUM(o.total_amount), 2) as lifetime_value,
    ROUND(AVG(o.total_amount), 2) as avg_order_value,
    CASE 
        WHEN SUM(o.total_amount) >= 1000 THEN 'High Value'
        WHEN SUM(o.total_amount) >= 300 THEN 'Medium Value'
        ELSE 'Low Value'
    END as value_tier
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NOT NULL
GROUP BY c.customer_id, c.customer_name, c.city
ORDER BY lifetime_value DESC;
```

---

## 🛠️ Database Structure

```
ADA_Database/
├── customers (20 records)
│   ├── customer_id (PK)
│   ├── customer_name
│   ├── signup_date
│   ├── city
│   └── country
│
├── products (20 records)
│   ├── product_id (PK)
│   ├── product_name
│   ├── category
│   └── price
│
└── orders (67 records)
    ├── order_id (PK)
    ├── customer_id (FK → customers)
    ├── product_id (FK → products)
    ├── order_date
    ├── quantity
    └── total_amount
```

---

## 📊 Sample Results

### Top Customers
```
customer_id | customer_name     | orders | total_spent
1           | John Smith        | 6      | $1,679.91
4           | Emma Wilson       | 4      | $1,484.95
8           | Jennifer Taylor   | 4      | $1,449.93
```

### Customer Segments
- **Champions**: Recent, frequent, high-value buyers
- **Loyal**: Good repeat customers
- **At Risk**: Used to buy but haven't recently
- **Lost**: No purchases in a long time
- **Potential**: New or low engagement

### Key Metrics
- Total Revenue: **$11,602.99**
- Number of Customers: **20**
- Average Order Value: **~$173**
- Orders Per Customer: **3.35**

---

## 🎓 Learning Objectives Covered

### SQL Fundamentals
- ✅ SELECT statements and filtering
- ✅ JOIN operations (INNER, LEFT, multiple)
- ✅ GROUP BY and aggregations
- ✅ HAVING clauses for group filtering
- ✅ ORDER BY and LIMIT

### Intermediate SQL
- ✅ Common Table Expressions (CTEs with WITH)
- ✅ Subqueries and nested queries
- ✅ CASE WHEN conditional logic
- ✅ Date functions and calculations
- ✅ String functions and formatting

### Advanced SQL (Window Functions)
- ✅ `ROW_NUMBER()` - Sequential numbering
- ✅ `RANK()` - Ranking with gaps
- ✅ `DENSE_RANK()` - Ranking without gaps
- ✅ `LAG()` - Previous row access
- ✅ `LEAD()` - Next row access
- ✅ `SUM() OVER (ORDER BY ... ROWS BETWEEN ...)` - Running totals
- ✅ `AVG() OVER (... ROWS BETWEEN ...)` - Moving averages
- ✅ `PARTITION BY` - Grouping windows
- ✅ Window frame definitions

### Business Analytics
- ✅ RFM Analysis (Recency, Frequency, Monetary)
- ✅ Customer Lifetime Value (CLV) calculation
- ✅ Customer segmentation
- ✅ Revenue trend analysis
- ✅ Performance metrics and KPIs

---

## 🔧 Customization Ideas

### Modify the RFM Thresholds
In the RFM query, change these values:
```sql
WHEN days_since_purchase <= 60 AND purchase_frequency >= 5 THEN 'Champion'
                                    ^ Adjust these thresholds
```

### Add More Customers/Orders
Edit `02_sample_data.sql` and add more INSERT statements

### Analyze Specific Time Periods
Add date filtering:
```sql
WHERE order_date BETWEEN '2024-01-01' AND '2024-06-30'
```

### Create Category Analysis
```sql
SELECT 
    p.category,
    COUNT(o.order_id) as total_orders,
    SUM(o.total_amount) as category_revenue
FROM products p
LEFT JOIN orders o ON p.product_id = o.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;
```

---

## 💡 Tips & Tricks

1. **Always specify table names in multi-table queries** to avoid ambiguity
2. **Use ROUND()** to format currency values
3. **Test with LIMIT** before running large queries
4. **Create indexes** on columns used in WHERE and JOIN clauses
5. **Window functions** are very efficient - use them!
6. **CTEs (WITH)** make complex queries more readable
7. **Comment your queries** for future reference

---

## 🐛 Troubleshooting

### Query returns no results?
- Check that you're using `LEFT JOIN` if you want unmatched rows
- Verify table names are spelled correctly
- Use `LIMIT 5` to see some sample data

### "Ambiguous column name" error?
- Specify table name: `c.customer_id` instead of `customer_id`

### "Column not found" error?
- Check spelling and exact column names
- Use `DESCRIBE customers;` to see available columns

### Results seem incomplete?
- Check if you need to `WHERE ... IS NOT NULL`
- Remember that `COUNT()` on NULL values returns 0

---

## 📞 Next Steps

1. **Run all 5 queries above** - Get comfortable with the syntax
2. **Modify the queries** - Change thresholds, add filters
3. **Create your own queries** - Use SQL_QUICK_REFERENCE.md as a guide
4. **Export results** - `mysql -u root -padmin ADA_Database < your_query.sql > output.txt`
5. **Build dashboards** - Use tools like Tableau, Power BI, or Excel with these queries

---

## 📖 Resources

- **SQL Patterns**: See `SQL_QUICK_REFERENCE.md`
- **Full Documentation**: See `README.md`
- **All Results**: See `results.txt`
- **Web Tutorial**: https://www.w3schools.com/sql/
- **Window Functions**: https://dev.mysql.com/doc/refman/8.0/en/window-functions.html

---

## 🎉 Congratulations!

You now have a complete, production-ready data analytics project with:
- ✅ Professional database design
- ✅ Real-world business metrics (RFM, CLV)
- ✅ Advanced SQL techniques
- ✅ Comprehensive documentation
- ✅ Sample data to practice with

**Happy analyzing! 🚀**

---

*Generated: March 7, 2026 | MySQL 8.4 | ADA Project v1.0*
