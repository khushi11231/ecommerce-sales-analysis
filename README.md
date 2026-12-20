# E-commerce Sales Analysis (SQL + Python + Power BI)

End-to-end analysis of 18 months of e-commerce data (Jan 2025 to Jun 2026): data modelling and querying in **MySQL**, analysis in **Python**, and an interactive 4-page **Power BI** dashboard.

[Download the dashboard PDF](Dashboard/Ecommerce_Dashboard.pdf)

![Executive Summary](Images/01_executive_summary.png)

## Business questions
1. How much revenue and profit does the business make, and how is it trending?
2. Which categories and products generate the most revenue and profit?
3. Which states and cities generate the most revenue?
4. How satisfied are customers, and which products are rated lowest?
5. What share of orders is cancelled or returned, and how much value is refunded or fails at payment?
6. Which payment methods do customers prefer, and which fail most?

## Dataset
7 tables: categories (5), customers (500), products (60), orders (1,500), order_items (2,428), payments (1,500), reviews (1,000).

Data source: sample dataset created for practice.

![Entity relationship diagram](Documentation/ecommerce_erd.png)

Schema details: [database_schema.md](Documentation/database_schema.md)

## Project structure
```
Data/            7 source CSV files
SQL/             database setup and analysis queries (MySQL)
python/          analysis script (pandas, matplotlib)
Dashboard/       Power BI report (.pbix) and PDF export
Documentation/   schema notes and ERD
Images/          dashboard screenshots
```

## 1. SQL
Database: **MySQL** (database `ecommerce_analytics`)

| File | Purpose |
|---|---|
| `01_database_setup.sql` | Creates the database and tables |
| `02_basic_queries.sql` | Basic selects, filters and sorting |
| `03_intermediate_queries.sql` | Joins, grouping and aggregation |
| `04_advanced_queries.sql` | Advanced queries and subqueries |
| `05_business_analysis.sql` | Queries that answer the business questions |
| `06_cte.sql` | Common table expressions |
| `07_window_functions.sql` | Ranking and running totals with window functions |
| `08_advanced_business_analysis.sql` | Deeper business analysis |
| `sql_queries.sql` | All queries in one file |

## 2. Python
`database_connection.py` connects Python to the MySQL database and runs an analysis with pandas and matplotlib:
- Data checks: nulls, duplicates, customers by state, city and signup year
- Product, order, payment and revenue analysis
- Top 10 customers and top 10 products by revenue
- Monthly revenue trend and category-wise revenue, with charts

**Run it:** `pip install mysql-connector-python pandas matplotlib`, then `python database_connection.py`. It asks for your MySQL password (nothing is stored in the code).

**Note on revenue:** the Python analysis counts revenue from **Delivered** orders (₹31.81 L), while the Power BI dashboard counts **Paid** payments (₹38.68 L). The definitions differ, so the totals and category rankings differ too.

## 3. Power BI dashboard
**Process:** cleaned the data in Power Query (types, trimmed text, duplicates removed on key columns only), built a model with 7 relationships and no ambiguity, and wrote DAX measures. Net Revenue counts only **Paid** payments, so refunded and failed orders are excluded.

```DAX
Net Revenue =
CALCULATE ( SUM ( order_items[Line Total] ), payments[payment_status] = "Paid" )

AOV = DIVIDE ( [Net Revenue], [Paid Orders] )

Cancel + Return Rate =
DIVIDE (
    CALCULATE ( DISTINCTCOUNT ( orders[order_id] ),
        orders[order_status] IN { "Cancelled", "Returned" } ),
    DISTINCTCOUNT ( orders[order_id] )
)
```

| Page | What it shows |
|---|---|
| Executive Summary | KPI cards, top products, category share, monthly trend |
| Products & Customers | Revenue by state and city, rating by category, product table |
| Orders & Payments | Order status, cancel and return rate, payment methods, refunds |
| Insights | Six findings with recommended actions |

![Products and Customers](Images/02_products_customers.png)
![Orders and Payments](Images/03_orders_payments.png)
![Insights](Images/04_insights.png)

Power BI file: [ecommerce_analysis.pbix](Dashboard/ecommerce_analysis.pbix)

## Key results
- Net revenue **₹38.68 L**, profit **₹14.40 L** (37.2% margin), **1,333** paid orders, average order value **₹2,901**.
- Maharashtra gives **42.8%** of revenue.
- Electronics and Home & Kitchen give **52.6%** of revenue, but Beauty and Fashion have the best margins (43.4% and 41.4%).
- Vacuum Cleaner is the top product (8.5% of revenue) but has the lowest rating (**3.07**).
- **8.87%** of orders are cancelled or returned (Home & Kitchen worst at 12.6%). ₹3.59 L was refunded and ₹1.61 L of payments failed.
- UPI is the most used method but has the highest cancel and return rate (**10.4%**).

## Recommendations
1. Run campaigns in Gujarat, Tamil Nadu and Uttar Pradesh to reduce dependence on Maharashtra.
2. Bundle and promote high-margin categories.
3. Check quality and supplier for the Vacuum Cleaner.
4. Review Home & Kitchen quality and delivery.
5. Find out why UPI orders are cancelled or returned more, and add payment retry for cards.
6. Track monthly sales to plan stock for peak months.
   
## Challenges and what I learned
- **Wrong totals from a Power Query step.** My Orders table had only 370 rows instead of 1,500 because a Remove Duplicates step used `customer_id` instead of `order_id`. I found it by checking the dashboard totals against the source data. Lesson: reconcile numbers with the raw files, and remove duplicates only on the primary key.
- **Duplicate and reversed relationships** caused flat charts and blank months. I rebuilt the model with exactly one path between every pair of tables.
- **Revenue definition:** the definition changes the answer (Delivered vs Paid), so I documented which one each tool uses.

## Tools
MySQL, Python (pandas, matplotlib), Power BI Desktop, Power Query, DAX, GitHub

## Author
**Khushi Dabhade** · [LinkedIn](https://www.linkedin.com/in/khushidabhade1)
