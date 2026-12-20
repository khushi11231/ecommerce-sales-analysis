USE ecommerce_analytics;

-- BUSSINESS ANALYSIS
-- E-COMMERCE ANALYTICS PROJECT

-- 1. OVERALL BUSINESS KPIs

  -- 1. Total customers
  SELECT COUNT(*) AS total_customers
  FROM customers;
  
  -- 2. Total orders
  SELECT COUNT(*) AS total_orders
  FROM orders;
  
  -- 3. Total products
  SELECT COUNT(*) AS total_products
  FROM products;
  
  -- 4. Total revenue
 SELECT SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM order_items oi
JOIN payments p ON oi.order_id = p.order_id
WHERE p.payment_status = 'Paid';
  
  -- 5. Average order value
  SELECT AVG(order_total) AS average_order_value
  FROM (
    SELECT o.order_id,
    SUM(oi.quantity * unit_price) AS order_total
    FROM orders o
    JOIN order_items oi
      ON o.order_id = oi.order_id
	GROUP BY o.order_id
    ) AS order_totals;
    
    
-- 2. Sales performance

  -- 1. Monthly Revenue
  SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS month,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
  FROM orders o
  JOIN order_items oi
   ON o.order_id = oi.order_id
  GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
  ORDER BY month;
  
  -- 2. Revenue by order status
  SELECT o.order_status, SUM(oi.quantity * oi.unit_price) AS total_revenue
  FROM orders o
  JOIN order_items oi
   ON o.order_id = oi.order_id
  GROUP BY o.order_status
  ORDER BY total_revenue DESC;
  
  -- 3.Average order value by month
  SELECT DATE_FORMAT(order_date,'%Y-%m') AS month,
    AVG(order_total) AS average_order_value
    FROM (
      SELECT o.order_id, o.order_date,
        SUM(oi.quantity * oi.unit_price) AS order_total
	  FROM orders o
      JOIN order_items oi
       ON o.order_id = oi.order_id
	  GROUP BY o.order_id,o.order_date
	) AS monthly_orders
    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
    ORDER BY month;
    
    -- 3. CUSTOMER PERFORMAMCE
    
    -- 1. Top 10 customers by revenue
    SELECT c.customer_id, CONCAT(c.first_name, ' ',c.last_name) AS customer_name,
      SUM(oi.quantity * oi.unit_price) AS total_revenue
	FROM customers c
    JOIN orders o
     ON c.customer_id = o.customer_id
	JOIN order_items oi
     ON o.order_id = oi.order_id
	GROUP BY c.customer_id,c.first_name,c.last_name
    ORDER BY total_revenue DESC
    LIMIT 10;
  
  -- 2. Top 10 customers by number of orders
  SELECT c.customer_id, CONCAT(c.first_name, '',c.last_name) AS customer_name,
    COUNT(o.order_id) AS total_orders
  FROM customers c
  JOIN orders o
   ON c.customer_id = o.customer_id
  JOIN order_items oi
   ON o.order_id = oi.order_id
  GROUP BY c.customer_id ,c.first_name,c.last_name
  ORDER BY total_orders DESC
  LIMIT 10;
 
 -- 3. Customers who never placed an order
 SELECT c.customer_id, CONCAT(c.first_name, '',c.last_name) AS customer_name
 FROM customers c
 JOIN orders o
  ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- 4. Revenue by city
SELECT c.city, SUM(oi.quantity * oi.unit_price) AS total_revenue
 FROM customers c
 JOIN orders o
  ON c.customer_id = o.customer_id
JOIN order_items oi
  ON o.order_id = oi.order_id
GROUP BY c.city
ORDER BY total_revenue DESC;

-- 4. PRODUCT PERFORMANCE
 
-- 1. Top 10 products by revenue 
SELECT p.product_id, p.product_name,
  SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM products p
JOIN order_items oi
 ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC 
LIMIT 10;

-- 2. Top 10 products by quantity sold
SELECT p.product_id, p.product_name,
 SUM(oi.quantity) AS total_quantity_sold
FROM products p
JOIN order_items oi
 ON p.product_id = oi.product_id
GROUP BY p.product_id,p.product_name
ORDER BY total_quantity_sold DESC
LIMIT 10;

-- 3. products that have never been ordered
SELECT p.product_id, p.product_name, p.stock_quantity 
FROM products p
LEFT JOIN order_items oi
 ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL;

-- 4. Product profit
SELECT p.product_id, p.product_name, SUM(oi.quantity * oi.unit_price - p.cost) AS total_profit
FROM products p
JOIN order_items oi
 ON p.product_id = oi.product_id
GROUP BY p.product_id,p.product_name
ORDER BY total_profit DESC;
  
-- 5. CATEGORY PERFORMANCE

-- 1. Revenue by category
SELECT c.category_id, c.category_name, 
  SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM categories c
JOIN products p
 ON c.category_id = p.category_id
JOIN order_items oi
 ON p.product_id = oi.product_id
GROUP BY c.category_id, c.category_name
ORDER BY total_revenue DESC;

-- 2. Quantity sold by category 
SELECT c.category_id, c.category_name,
 SUM(oi.quantity) AS total_quantity_sold
FROM categories c
JOIN products p
 ON c.category_id= p.category_id
JOIN order_items oi
 ON p.product_id = oi.product_id 
GROUP BY c.category_id , c.category_name
ORDER BY total_quantity_sold DESC;

-- 3. Average products price by category
SELECT c.category_id, c.category_name,
AVG(p.price) AS avg_price
FROM categories c
JOIN products p
 ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name
ORDER BY avg_price DESC;

-- 4. profit by category
SELECT c.category_id,c.category_name, 
SUM(oi.quantity*(oi.unit_price - p.cost)) AS total_profit
FROM categories c
JOIN products p
 ON c.category_id = p.category_id
JOIN order_items oi
 ON p.product_id = oi.product_id
GROUP BY c.category_id, c.category_name
ORDER BY total_profit DESC;
