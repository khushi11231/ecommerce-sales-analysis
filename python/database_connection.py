import mysql.connector
import pandas as pd
from getpass import getpass

# Connect to MySQL
conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password=getpass("Enter MySQL password: "),
    database="ecommerce_analytics"
)

if conn.is_connected():
    print("Database connected successfully!")

    query = "SELECT * FROM customers"

df = pd.read_sql(query, conn)


print(df)

#customers by state
print("\nCustomers by State:")
print(df["state"].value_counts())

# customers by signup year
df["signup_date"] = pd.to_datetime(df["signup_date"])
df["signup_year"] = df["signup_date"].dt.year
print("\nCustomers by Year:")
print(df["signup_year"].value_counts().sort_index())

# Display basic information about the DataFrame
print(df.head())
print(df.info())
print(df.isnull().sum())

# duplicate rows
print("Duplicate rows:", df.duplicated().sum())

#customers by city
print("\nCustomers by City:")
print(df["city"].value_counts())



# PRODUCT ANALYSIS

product_query = "SELECT * FROM products"

products = pd.read_sql(product_query, conn)

print("\nProduct Data:")
print(products.head())

print("\nTotal Products:", len(products))

print("\nProducts by Category:")
print(products["category_id"].value_counts())

print("\nAverage Product Price:", products["price"].mean())

print("\nLow Stock Products:")
print(products[products["stock_quantity"] < 10])

# SALES ANALYSIS

orders_query = "SELECT * FROM orders"

orders = pd.read_sql(orders_query, conn)

print("\nOrders Data:")
print(orders.head())

print("\nTotal Orders:", len(orders))

print("\nOrders by Status:")
print(orders["order_status"].value_counts())

# REVENUE ANALYSIS

items_query = "SELECT * FROM order_items"

items = pd.read_sql(items_query, conn)

items["revenue"] = items["quantity"] * items["unit_price"]

print("\nTotal Order Items:", len(items))

print("\nTotal Revenue:", items["revenue"].sum())

# DELIVERED REVENUE ANALYSIS

delivered_query = """
SELECT 
    SUM(oi.quantity * oi.unit_price) AS delivered_revenue
FROM order_items oi
JOIN orders o
ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
"""

delivered = pd.read_sql(delivered_query, conn)

print("\nDelivered Revenue:")
print(delivered)


# PAYMENT ANALYSIS

payment_query = "SELECT * FROM payments"
payments = pd.read_sql(payment_query, conn)

print("\nPayment Methods:")
print(payments["payment_method"].value_counts())

print("\nPayment Status:")
print(payments["payment_status"].value_counts())

print("\nTotal Payment Amount:")
print(payments["amount"].sum())

# CUSTOMER SPENDING ANALYSIS

spending_query = """
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    SUM(oi.quantity * oi.unit_price) AS total_spending
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spending DESC
LIMIT 10
"""

spending = pd.read_sql(spending_query, conn)

print("\nTop 10 Customers by Spending:")
print(spending)

# TOP 10 PRODUCTS BY REVENUE

product_sales_query = """
SELECT
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
JOIN orders o
ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC
LIMIT 10
"""

product_sales = pd.read_sql(product_sales_query, conn)

print("\nTop 10 Products by Revenue:")
print(product_sales)

# MONTHLY REVENUE ANALYSIS

monthly_query = """
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS month,
    SUM(oi.quantity * oi.unit_price) AS monthly_revenue
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY month
"""

monthly = pd.read_sql(monthly_query, conn)

print("\nMonthly Revenue:")
print(monthly)

# MONTHLY REVENUE VISUALIZATION

import matplotlib.pyplot as plt

plt.figure(figsize=(12, 5))

plt.plot(
    monthly["month"],
    monthly["monthly_revenue"],
    marker="o"
)

plt.title("Monthly Revenue Trend")
plt.xlabel("Month")
plt.ylabel("Revenue (₹)")

plt.xticks(rotation=45)
plt.grid(True)

plt.tight_layout()
plt.show()

# TOP 10 PRODUCTS REVENUE CHART

plt.figure(figsize=(10, 6))

plt.barh(
    product_sales["product_name"],
    product_sales["total_revenue"]
)

plt.title("Top 10 Products by Revenue")
plt.xlabel("Revenue (₹)")
plt.ylabel("Products")

plt.gca().invert_yaxis()

plt.tight_layout()
plt.show()

# CATEGORY-WISE REVENUE ANALYSIS

category_query = """
SELECT
    c.category_name,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM categories c
JOIN products p
ON c.category_id = p.category_id
JOIN order_items oi
ON p.product_id = oi.product_id
JOIN orders o
ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY c.category_id, c.category_name
ORDER BY total_revenue DESC
"""

category_sales = pd.read_sql(category_query, conn)

print("\nCategory-wise Revenue:")
print(category_sales)

conn.close()