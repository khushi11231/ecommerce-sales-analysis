USE ecommerce_analytics;

SHOW TABLES;

SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;

      -- BASIC SQL --

 -- 1. How many customers are there in total?
 SELECT COUNT(*) FROM customers;          -- 500--
 
 -- 2. How many products are there in total?
 SELECT COUNT(*) FROM products;           -- 60 --
 
 -- 3. How many product categories are there?
 SELECT COUNT(*) FROM categories;         -- 5 --
 
 -- 4. How many orders are there in total?
 SELECT COUNT(*) FROM orders;             -- 1500 --
 
 -- 5. Display the first name, last name, 
 -- email, and city of all customers.
 SELECT first_name, last_name, email, city FROM customers;
 
-- 6. Find all customers who live in Mumbai.
SELECT * FROM customers
WHERE city = 'Mumbai';

-- 7. Find all products with a price greater than 1000.
SELECT * FROM products
WHERE price > 1000;

-- 8. Display all products from the highest price to lowest price
SELECT * FROM products
ORDER BY price DESC;

-- 9. Display all products from the lowest price to the highest price
SELECT * FROM products
ORDER BY price ASC;

-- 10. FInd the cheapest product and its price.
SELECT  product_name, price FROM products 
ORDER BY price ASC LIMIT 1;               -- lip balm = 249


        -- FILTERING & CONDITIONS --

-- 1. Find all customers who live in pune.
SELECT * FROM customers
WHERE city = 'Pune';

-- 2. Find all customers whose first name starts with A.
SELECT * FROM customers
WHERE first_name LIKE 'A%';

-- 3. Find all customers whose last name end with n.
SELECT * FROM customers
WHERE last_name LIKE '%n';

-- 4. Find all customers whose gmail contains gmail.alter
SELECT * FROM customers
WHERE email LIKE '%gmail%';

-- 5. Find all customers who live in either Mumbai or pune.
SELECT * FROM customers
WHERE city IN('Mumbai','Pune');

-- 6. Find all customers who do not live in Mumbai.
SELECT * FROM customers
WHERE city <> 'Mumbai';

-- 7. `Find all all products whose price is between 500 and 1500.
SELECT *FROM products
WHERE price between 500 and 1500; 

-- 8. Find all customers who live in Mumbai, pune, or thane using IN operator.
SELECT *FROM customers
WHERE city IN("Mumbai","Pune","Thane");

-- 9. Find all customers whose email does not contain gmail.
SELECT *FROM customers
WHERE email NOT LIKE "%gmail%";

-- 10. FInd all products whose price is NOT between 500 and 1500.
SELECT *FROM products
WHERE price NOT BETWEEN 500 and 1500;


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


  
  
  