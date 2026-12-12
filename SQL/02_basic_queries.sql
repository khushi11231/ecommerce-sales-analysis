	USE ecommerce_analytics;
    
    -- BASIC SQL --

 -- 1. How many customers are there in total?
 SELECT COUNT(*) AS total_customers
 FROM customers;          -- 500--
 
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

