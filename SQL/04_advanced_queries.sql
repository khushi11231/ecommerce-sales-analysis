 USE ecommerce_analytics;
    
    -- Advanced SQL--
 
 -- 1. Find the products with the second highest price.
 SELECT *FROM products
 WHERE price =(
	SELECT MAX(price) FROM products
    WHERE price < ( SELECT MAX(price) FROM products)
    );
    
    -- another way to solve query--
    SELECT product_name, price AS highest_price
    FROM products
    ORDER BY highest_price DESC
    LIMIT 1 OFFSET 1;
    
-- 2. Find the customer who spent the most money
SELECT c.customer_id, concat(c.first_name,' ',c.last_name) AS customer_name, 
SUM(oi.quantity*oi.unit_price) AS total_spending
FROM customers c
JOIN orders o
 ON c.customer_id = o.customer_id
JOIN order_items oi
 ON o.order_id = oi.order_id
GROUP BY c.customer_id
ORDER BY total_spending DESC
LIMIT 1;
 
 -- 3.Find products whose price is higher than the average products price
 SELECT product_name, price FROM products
 WHERE price > (
    SELECT AVG(price) FROM products );
    
-- 4. Customers whose spending is higher than average customer spending
SELECT o.customer_id, SUM(oi.quantity*oi.unit_price) AS total_spending
FROM orders o
JOIN order_items oi
  ON o.order_id = oi.order_id
GROUP BY o.customer_id
HAVING SUM(oi.quantity*oi.unit_price) > 
  (
    SELECT AVG(customer_spending)
    FROM (
       SELECT SUM(oi.quantity*oi.unit_price) AS customer_spending
       FROM orders o
       JOIN order_items oi
         ON o.order_id = oi.order_id
       GROUP BY o.customer_id) AS avg_spending
       );
       
-- 5.Find the category with the highest total revenue
SELECT c.category_name, SUM(oi.quantity*p.price) AS total_revenue
FROM categories c
JOIN products p
 ON c.category_id = p.category_id
JOIN order_items oi
 ON oi.product_id = p.product_id
GROUP BY c.category_name
ORDER BY total_revenue DESC 
LIMIT 1;

-- 6.Find the most expensive product in each category
SELECT c.category_name,p.product_name, p.price
FROM products p
JOIN categories c
  ON p.category_id = c.category_id
WHERE p.price = (
     SELECT MAX(p2.price) FROM products p2
     WHERE p2.category_id = p.category_id         -- p=current row, p2=comparison rows
     );
     
-- 7.Customers who placed more orders than the average
SELECT c.customer_id, COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
  ON c.customer_id = o.customer_id
GROUP BY c.customer_id
HAVING COUNT(o.order_id) > (
   SELECT AVG(total_orders) FROM (
   SELECT customer_id, COUNT(order_id) AS total_orders
   FROM orders
   GROUP BY customer_id) AS customer_orders );
       
-- 8. Find the product ordered the most
SELECT p.product_name, SUM(oi.quantity) Total_quantity
FROM products p
JOIN order_items oi
  ON p.product_id = oi.product_id
GROUP BY p.product_name
ORDER BY Total_quantity DESC
LIMIT 1;

-- 9. Find the month with the highest total revenue
SELECT DATE_FORMAT(o.order_date, '%y-%m') AS month,
SUM(oi.quantity*oi.unit_price) AS total_revenue
FROM orders o
JOIN order_items oi
   ON o.order_id = oi.order_id
GROUP BY DATE_FORMAT(o.order_date, '%y-%m')
ORDER BY total_revenue DESC 
LIMIT 1;
 
 -- 10.Find products that have never been orderes
SELECT p.product_id, p.product_name
FROM products p
LEFT JOIN order_items oi
   ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL;


  
  
  