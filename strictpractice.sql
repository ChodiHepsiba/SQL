-- 1. CUSTOMERS TABLE
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    age INT,
    signup_date DATE
);

-- 2. PRODUCTS TABLE
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price INT
);

-- 3. ORDERS TABLE
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- 4. ORDER_ITEMS TABLE
CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- INSERT CUSTOMERS
INSERT INTO customers VALUES
(1, 'Hepsi', 'Nellore', 21, '2024-01-10'),
(2, 'Priya', 'Tirupati', 22, '2024-02-15'),
(3, 'Rahul', 'Chennai', 25, '2024-01-20'),
(4, 'Sai', 'Nellore', 23, '2024-03-05'),
(5, 'Anitha', 'Vijayawada', 24, '2024-02-28'),
(6, 'Kiran', 'Hyderabad', 26, '2024-03-12'),
(7, 'Divya', 'Nellore', 21, '2024-04-01'),
(8, 'Arjun', 'Chennai', 27, '2024-04-10'),
(9, 'Lakshmi', 'Tirupati', 28, '2024-05-02'),
(10, 'Vamsi', 'Hyderabad', 24, '2024-05-15');

-- INSERT PRODUCTS
INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 50000),
(102, 'Mobile', 'Electronics', 20000),
(103, 'Headphones', 'Electronics', 2000),
(104, 'T-Shirt', 'Fashion', 800),
(105, 'Shoes', 'Fashion', 2500),
(106, 'Book', 'Education', 500),
(107, 'Watch', 'Fashion', 5000),
(108, 'Tablet', 'Electronics', 30000);

-- INSERT ORDERS
INSERT INTO orders VALUES
(1001, 1, '2024-06-01', 52000),
(1002, 2, '2024-06-02', 20000),
(1003, 3, '2024-06-03', 3300),
(1004, 1, '2024-06-05', 2500),
(1005, 4, '2024-06-06', 50000),
(1006, 5, '2024-06-07', 800),
(1007, 6, '2024-06-08', 30000),
(1008, 7, '2024-06-10', 2000),
(1009, 8, '2024-06-11', 5500),
(1010, 2, '2024-06-12', 500);

-- INSERT ORDER ITEMS
INSERT INTO order_items VALUES
(1, 1001, 101, 1),
(2, 1001, 103, 1),
(3, 1002, 102, 1),
(4, 1003, 103, 1),
(5, 1003, 106, 2),
(6, 1004, 105, 1),
(7, 1005, 101, 1),
(8, 1006, 104, 1),
(9, 1007, 108, 1),
(10, 1008, 103, 1),
(11, 1009, 107, 1),
(12, 1010, 106, 1);

SELECT *
FROM customers;

SELECT * 
FROM orders;

SELECT *
FROM products;

SELECT *
FROM order_items;

SELECT * 
FROM products
ORDER BY price DESC;

SELECT *
FROM customers
WHERE city='Nellore';

SELECT *
FROM products
WHERE price > 5000;

SELECT customer_name,age
FROM customers 
WHERE age > 25;

SELECT *
FROM customers 
WHERE city='Chennai' AND age > 25;

SELECT *
FROM products
WHERE price BETWEEN 10000 AND 40000;


SELECT * FROM customers
where customer_name LIKE 'P%';

SELECT * FROM orders
WHERE total_amount > 20000;

SELECT *
FROM orders
WHERE order_date > '2024-06-05';

SELECT city, 
COUNT(*) AS total_customers
FROM customers
GROUP BY city;

SELECT category , 
COUNT(*) AS total_products,SUM(price) AS total_price
FROM products 
GROUP BY category;

SELECT COUNT(*) AS total_customers
FROM customers;

SELECT COUNT(*) as total_products
FROM products;

SELECT COUNT(*) as total_orders
FROM orders;

SELECT SUM(price) AS total_price
FROM products;

SELECT SUM (total_amount) as total_sales
from orders;

SELECT avg(price) as avg_price
from products;

select avg(total_amount) as avg_order_amount
from orders;

SELECT max(price) as highest_product_price
FROM products;

SELECT min(price) as lowest_price_product
from products;

select max(total_amount) as highest_total_amount
from orders;

select min(total_amount) as lowest_tottal_amount
from orders;

select price
from products
where price > 1000;


select city,
count(*) as total_customers 
from customers
group by city;

select category ,
count(*) as total_products
from products
group by category;

select category ,sum(price) as total_price
from products
group by category;

select category, avg(price) as avg_product_price
from products
group by category;

select customer_id, 
count(*) as total_orders
from orders
group by customer_id
order by customer_id asc;

select customer_id ,
sum(total_amount)
from orders 
group by customer_id;


select customer_id,
avg(total_amount) as avg_order_amount
from orders
Group by customer_id;


select category ,
count(*) as total_products,sum(price) as total_price
from products
group by category;

select category,count(*) as total_products,avg(price) as avg_price
from products
group by category;



select city,count(*) as customer_count
from customers
group by city
order by customer_count desc;


select customer_id ,sum(total_amount) as total_Spent
from orders
group by customer_id
order by total_spent desc;


select customer_id , count(*) as total_orders
from orders
group by customer_id
order by total_orders desc;

select category ,sum(price) as total_price
from products
group by category
order by total_price asc;


select city, count(*) as total_customers
from customers
group by city
order by total_customers desc
limit 1;


select category, count(*) as total_products
from products
group by category
order by total_products desc
limit 1;


select category, sum(price) as highest_price
from products
group by category
order by highest_price desc
limit 1;

select customer_id, count(*) as total_orders
from orders
group by customer_id
order by total_orders desc;


select category,round(avg(price),1) as avg_price
from products
group by category
order by avg_price desc
limit 3;


