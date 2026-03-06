# Advanced Data Analytics (ADA) Project - SQL Edition
## Complete Analysis Database Setup

---

## ✅ PROJECT SETUP COMPLETE!

### Database Information
- **Database Name:** `ADA_Database`
- **Database Host:** localhost
- **Created Date:** {{ current_date }}

### Data Loaded
- **Customers:** 20 records
- **Products:** 20 records  
- **Orders:** 67 transactions (2024 data)

---

## 📁 Project Files

### SQL Scripts
1. **`01_setup.sql`** - Database & table creation
   - Creates ADA_Database
   - Creates 3 normalized tables with proper indexes
   - Enables foreign key relationships

2. **`02_sample_data.sql`** - Sample data insertion
   - 20 customers with realistic data
   - 20 products across 5 categories
   - 67 orders spanning throughout 2024
   - Properly handles foreign key constraints

3. **`03_analysis.sql`** - Comprehensive analytics
   - 14 different SQL analysis sections
   - All SQL patterns for beginners to advanced

### Output Files
- **`results.txt`** - Complete analysis results
- **`README.md`** - This documentation file

---

## 🎯 Analytics Sections Included

### Section 1: Data Exploration
- Overview of all three tables
- Sample data verification

### Section 2: Basic Aggregation
- Total sales by product
- Product performance metrics

### Section 3: Customer Analysis
- Customer purchase summary
- Purchase frequency and patterns

### Section 4: RFM Segmentation (⭐ Key Analysis)
- **Recency:** Days since last purchase
- **Frequency:** Number of purchases
- **Monetary:** Total customer spending
- Customer segmentation into 5 categories:
  - **Champions:** Best customers (High R, F, M)
  - **Loyal Customers:** Regular buyers
  - **At Risk:** Inactive but previously good
  - **Lost:** No recent activity
  - **Potential:** New or low-value

### Section 5: Customer Lifetime Value (CLV)
- Total revenue per customer
- Average order value trends
- Customer value segments (High/Medium/Low)
- Years as customer calculated

### Section 6: ROW_NUMBER Window Function
- Ranking customers by total spending
- Understanding row numbering techniques

### Section 7: RANK & DENSE_RANK Window Functions
- Product ranking with tied handling
- Difference between RANK and DENSE_RANK

### Section 8: LAG & LEAD Window Functions
- Monthly revenue trends
- Month-over-month change calculation
- Time series analysis

### Section 9: Running Total Window Function
- Cumulative revenue over time
- Understanding window frame definitions

### Section 10: Moving Average Analysis
- 30-day moving average of revenue
- Trend smoothing and analysis

### Section 11: Category Performance
- Revenue by category and product
- Product percentage share within category
- Ranking products within each category

### Section 12: Executive Dashboard
- High-level KPIs at a glance
- Total customers, products, orders, revenue

### Section 13: Customer Segment Distribution
- Distribution of customers across segments
- Revenue by segment
- Average value per segment

### Section 14: Top 10 Customers Report
- Detailed report of best customers
- Purchase history and lifetime value

---

## 📊 SQL Techniques Covered

### Window Functions (Advanced)
- `ROW_NUMBER()` - Sequential numbering
- `RANK()` - Ranking with gaps
- `DENSE_RANK()` - Ranking without gaps
- `LAG()` - Access previous row data
- `LEAD()` - Access next row data
- `SUM() OVER (... ROWS BETWEEN ...)` - Running totals
- `AVG() OVER (ORDER BY ... ROWS BETWEEN ...)` - Moving averages
- `PARTITION BY` - Group window functions
- `ORDER BY` - Window frame ordering

### Aggregate Functions
- `COUNT()`, `SUM()`, `AVG()`, `MIN()`, `MAX()`
- `GROUP BY` with aggregates
- `HAVING` clauses

### Date Functions
- `DATEDIFF()` - Days between dates
- `DATE_FORMAT()` - Format dates
- `MAX()`, `MIN()` on dates
- `CURDATE()` - Current date

### String Functions
- `CONCAT()` - Concatenate strings
- `CASE WHEN` - Conditional logic

### JOINs
- `LEFT JOIN` - Include unmatched records
- Multiple joins in complex queries

---

## 🔍 How to Use

### View Results
```bash
# Open results file
notepad results.txt
```

### Run Individual Queries
```sql
-- Login to MySQL
mysql -h localhost -u root -p

-- Use database
USE ADA_Database;

-- Run any query from 03_analysis.sql
SELECT * FROM customers LIMIT 5;
```

### Modify & Experiment
1. Edit any .sql file
2. Run through MySQL:
   ```bash
   mysql -u root -p ADA_Database < your_file.sql
   ```

---

## 📈 Business Insights from RFM Analysis

The RFM analysis automatically segments customers into strategic groups:

| Segment | Description | Action |
|---------|-------------|--------|
| Champions | Best customers, buy recently & often | Reward loyalty, premium service |
| Loyal | Regular customers with good history | Engagement programs |
| At Risk | Previously good but now inactive | Re-engagement campaigns |
| Lost | No purchases in long time | Win-back offers |
| Potential | New or low engagement | Nurture & convert |

---

## 🎓 Learning Resources

### Key Concepts to Understand
1. **Window Functions** - Process data in groups without collapsing rows
2. **CTEs (WITH clause)** - Reusable query blocks
3. **Aggregation** - Roll up data for summaries
4. **Date Math** - Calculate days, months, years
5. **Business Metrics** - RFM, CLV for real-world analysis

### Next Steps to Extend
- Add date filtering to analyze specific periods
- Create monthly cohort analysis
- Calculate customer acquisition cost (CAC)
- Build churn prediction models
- Analyze product cross-selling patterns

---

## 🛠️ Technical Details

### Database Schema

**Customers Table**
```
- customer_id (INT PRIMARY KEY)
- customer_name (VARCHAR)
- signup_date (DATE)
- city (VARCHAR)
- country (VARCHAR)
```

**Products Table**
```
- product_id (INT PRIMARY KEY)
- product_name (VARCHAR)
- category (VARCHAR)
- price (DECIMAL)
```

**Orders Table**
```
- order_id (INT PRIMARY KEY)
- customer_id (INT, FOREIGN KEY)
- product_id (INT, FOREIGN KEY)
- order_date (DATE)
- quantity (INT)
- total_amount (DECIMAL)
```

### Index Strategy
- Indexed on frequently queried columns
- Supports fast lookups and joins
- Improves window function performance

---

## 📝 Notes

- All data is sample/mock data for learning
- Dates are from 2023-2024 for realistic analysis
- Window functions work on the entire result set efficiently
- RFM thresholds can be adjusted for your business
- Queries are optimized for MySQL 8.4

---

## ✨ Congratulations!

You've successfully set up a complete data analytics project including:
- ✅ Database design with proper relationships
- ✅ Sample data generation (20 customers, 20 products)
- ✅ Advanced SQL analytics with 14 different sections
- ✅ Real-world business metrics (RFM, CLV)
- ✅ Window function mastery
- ✅ Actionable business intelligence

Happy analyzing! 🚀

---

*Generated: March 7, 2026*
