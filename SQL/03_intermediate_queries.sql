USE ecommerce_analytics;
    
-- INTERMEDIATE SQL QUERIES --

    -- Customer Analysis -- 
 
 -- 1. How many customers have placed at least one order
  SELECT COUNT(DISTINCT c.customer_id) AS total_customers
  FROM customers c
  INNER JOIN orders o
  ON c.customer_id = o.customer_id;                      -- 370 customers placed at lest one order
  
  -- 2. How many customers have never placed an order?
  SELECT COUNT(*) AS customer_without_order
  FROM customers c
  LEFT JOIN orders o
    ON c.customer_id = o.customer_id
  WHERE o.customer_id IS NULL;                         -- 130 customer have never placed an order.
  
  -- 3. How many orders has each customer placed?
  SELECT c.customer_id, COUNT(o.order_id) AS total_orders
  FROM customers c
  LEFT JOIN orders o
   ON c.customer_id = o.customer_id
  GROUP BY c.customer_id;
  
  -- 4. Find the top 10 customers based on total spending
  SELECT c.customer_id,
    SUM(oi.unit_price * oi.quantity) AS total_spending
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_id
ORDER BY total_spending DESC
LIMIT 10;

-- 5. Find the average amount spent by each customer
SELECT c.customer_id, AVG(oi.quantity*oi.unit_price) AS avg_spending
FROM customers c
JOIN orders o
  ON c.customer_id = o.customer_id
JOIN order_items oi
  ON o.order_id = oi.order_id
GROUP BY c.customer_id;

-- 6. Find customers who have placed more than 3 orders
SELECT c.customer_id, COUNT(o.order_id) AS total_orders
FROM customers c
INNER JOIN orders o
  ON c.customer_id = o.customer_id
GROUP BY c.customer_id
HAVING COUNT(o.order_id) > 3;

-- 7. Find customers who places only one order
SELECT c.customer_id, COUNT(o.order_id) total_order
FROM customers c
INNER JOIN orders o
  ON c.customer_id = o.customer_id
GROUP BY c.customer_id
HAVING COUNT(o.order_id) = 1;

-- 8. Find the city with the highest number of active customers
SELECT c.city, COUNT(DISTINCT c.customer_id) AS highest_active_customers
FROM customers c
INNER JOIN orders o
  ON c.customer_id = o.customer_id
GROUP BY city
ORDER BY highest_active_customers DESC
LIMIT 1;

-- 9. Find the city that generates the highest total revenue
SELECT c.city, SUM(oi.unit_price * oi.quantity) AS total_spending
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.city
ORDER BY total_spending DESC
LIMIT 1;


	-- Sales & customers JOIN Analysis --
    

-- 1.Display each order with the customers first name, last name, and order date.
SELECT c.first_name, c.last_name, o.order_date
FROM customers c
INNER JOIN orders o
  ON c.customer_id = o.customer_id;

-- 2.Display each order with the product name, quantity, and price.
SELECT o.order_id, p.product_name, oi.quantity, p.price
FROM orders o
INNER JOIN order_items oi
  ON o.order_id = oi.order_id
INNER JOIN products p
  ON oi.product_id = p.product_id;
  
  -- 3.Display each customers name along with city and the orders they have placed
  SELECT concat(c.first_name,'',c.last_name) AS customer_name,
  c.city, o.order_id
  FROM customers c
  INNER JOIN orders o
    ON c.customer_id = o.customer_id;
  
  -- 4.Find the total quantity of products purchased by each customer
  SELECT c.customer_id, SUM(oi.quantity) AS total_quantity_purchased
  FROM customers c
  INNER JOIN orders o
    ON c.customer_id = o.customer_id
 INNER JOIN order_items oi
    ON o.order_id = oi.order_id
    GROUP BY c.customer_id;
   
-- 5.Find the average order amount for each customer
SELECT customer_id, AVG(order_amount) AS avg_order_amount
FROM (
    SELECT o.customer_id, o.order_id,
        SUM(oi.quantity * oi.unit_price) AS order_amount
    FROM orders o
    INNER JOIN order_items oi
    ON o.order_id = oi.order_id
    GROUP BY o.customer_id, o.order_id
) t
GROUP BY customer_id;

-- 6.Find the number of orders for each product
SELECT p.product_name, COUNT(oi.order_id) AS total_orders
FROM products p
INNER JOIN order_items oi
 ON p.product_id = oi.product_id
GROUP BY p.product_id , p.product_name;

-- 7.Find the number of different products purchased by each customer
SELECT c.customer_id, COUNT(DISTINCT oi.product_id) AS total_purchased
FROM customers c
INNER JOIN orders o
 ON c.customer_id = o.customer_id
INNER JOIN order_items oi
 ON o.order_id = oi.order_id
GROUP BY c.customer_id;

-- 8.Total quantity of products sold in each category
SELECT c.category_name, SUM(oi.quantity) AS total_quantity_sold
FROM categories c
JOIN products p
 ON c.category_id = p.category_id
JOIN order_items oi
 ON p.product_id = oi.product_id
GROUP BY c.category_name;
 
 -- 9. Average product price for each category
 SELECT c.category_name, avg(p.price) AS avg_price
 FROM categories c
 JOIN products p
 ON c.category_id = p.category_id
 GROUP BY c.category_name;
 
 -- 10.customers who purchased an electronics products
 SELECT c.customer_id, cat.category_name
 FROM customers c
 JOIN orders o
  ON c.customer_id = o.customer_id
JOIN order_items oi
 ON o.order_id = oi.order_id
JOIN products p
 ON oi.product_id = p.product_id
JOIN categories cat
 ON p.category_id = cat.category_id
WHERE cat.category_name = "Electronics";
  