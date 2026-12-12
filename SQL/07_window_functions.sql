Use ecommerce_analytics;

-- WINDOW FUNCTIONS -- 

-- Window functions perform calculations across related rows without combining those rows into a single row.

-- Unlike GROUP BY, they preserve individual records.

-- SYNTAX

-- SELECT
   -- column_name,
   -- FUNCTION() OVER (
     --   PARTITION BY column_name
       -- ORDER BY column_name
--    )
-- FROM table_name;

-- Q1. Display each order along with the total number of orders placed by that customer.

SELECT
    order_id,
    customer_id,
    order_date,
    COUNT(*) OVER(
        PARTITION BY customer_id
    ) AS total_orders
FROM orders;

-- Q2. Calculate the running total of revenue.

SELECT
    order_id,
    order_date,
    revenue,
    SUM(revenue) OVER(
        ORDER BY order_date
    ) AS running_revenue
FROM (
    SELECT
        o.order_id,
        o.order_date,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY o.order_id, o.order_date
) AS order_revenue;

-- Q3. Find the average product price in each category.

SELECT
    product_name,
    category_id,
    price,
    AVG(price) OVER(
        PARTITION BY category_id
    ) AS category_avg_price
FROM products;

-- Q4. Find the difference between each product price and its category average.

SELECT
    product_name,
    category_id,
    price,
    price - AVG(price) OVER(
        PARTITION BY category_id
    ) AS price_difference
FROM products;

-- Q5. Calculate cumulative quantity sold for each product.

SELECT
    product_id,
    order_id,
    quantity,
    SUM(quantity) OVER(
        PARTITION BY product_id
        ORDER BY order_id
    ) AS cumulative_quantity
FROM order_items;

-- Q6. Find each customer's previous order date.

SELECT
    customer_id,
    order_id,
    order_date,
    LAG(order_date) OVER(
        PARTITION BY customer_id
        ORDER BY order_date
    ) AS previous_order_date
FROM orders;

-- Q7. Find each customer's next order date.

SELECT
    customer_id,
    order_id,
    order_date,
    LEAD(order_date) OVER(
        PARTITION BY customer_id
        ORDER BY order_date
    ) AS next_order_date
FROM orders;

-- Q8. Calculate the number of orders placed by each customer and assign a sequence number to their orders.

SELECT
    customer_id,
    order_id,
    order_date,
    ROW_NUMBER() OVER(
        PARTITION BY customer_id
        ORDER BY order_date
    ) AS order_number
FROM orders;

-- Q9. Rank products according to their prices.

SELECT
    product_name,
    price,
    RANK() OVER(
        ORDER BY price DESC
    ) AS product_rank
FROM products;

-- Q10. Find the top 3 most expensive products in each category.

WITH ranked_products AS (
    SELECT
        product_name,
        category_id,
        price,
        ROW_NUMBER() OVER(
            PARTITION BY category_id
            ORDER BY price DESC
        ) AS product_rank
    FROM products
)
SELECT *
FROM ranked_products
WHERE product_rank <= 3;