# Database Schema

## Database Name

ecommerce_analytics

## Tables

### 1. Customers

Stores customer information.

| Column | Data Type | Key |
|---|---|---|
| customer_id | INT | Primary Key |
| first_name | VARCHAR(50) | |
| last_name | VARCHAR(50) | |
| email | VARCHAR(100) | |
| city | VARCHAR(50) | |
| state | VARCHAR(50) | |
| signup_date | DATE | |

### 2. Products

Stores product information.

| Column | Data Type | Key |
|---|---|---|
| product_id | INT | Primary Key |
| product_name | VARCHAR(100) | |
| category_id | INT | Foreign Key |
| price | DECIMAL(10,2) | |
| cost | DECIMAL(10,2) | |
| stock_quantity | INT | |

### 3. Categories

Stores product categories.

| Column | Data Type | Key |
|---|---|---|
| category_id | INT | Primary Key |
| category_name | VARCHAR(50) | |


### 4. Orders

Stores customer order information.

| Column | Data Type | Key |
|---|---|---|
| order_id | INT | Primary Key |
| customer_id | INT | Foreign Key |
| order_date | DATE | |
| order_status | VARCHAR(30) | |


### 5. Order Items

Stores the products included in each order.

| Column | Data Type | Key |
|---|---|---|
| order_item_id | INT | Primary Key |
| order_id | INT | Foreign Key |
| product_id | INT | Foreign Key |
| quantity | INT | |
| unit_price | DECIMAL(10,2) | |



# Table Relationships

## Customers → Orders

One customer can place multiple orders.

`customers.customer_id` → `orders.customer_id`

## Categories → Products

One category can contain multiple products.

`categories.category_id` → `products.category_id`

## Orders → Order Items

One order can contain multiple order items.

`orders.order_id` → `order_items.order_id`

## Products → Order Items

One product can appear in multiple order items.

`products.product_id` → `order_items.product_id`

## Overall Relationship

Customers
↓
Orders
↓
Order Items
↓
Products
↓
Categories
