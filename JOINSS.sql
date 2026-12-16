CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name TEXT
);

SELECT *
FROM customers;

SELECT * 
FROM orders;



CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product TEXT
);








INSERT INTO customers (customer_id, name)
VALUES
(1, 'Amit'),
(2, 'Priya'),
(3, 'Rahul'),
(4, 'Sneha'),
(5, 'Vikram');





INSERT INTO orders (order_id, customer_id, product)
VALUES
(201, 1, 'Mobile Phone'),
(202, 1, 'Earphones'),
(203, 2, 'Backpack'),
(204, 4, 'Smart Watch');

SELECT name
FROM customers;
--INNER JOIN
SELECT c.customer_id,name,order_id,product
FROM customers as c
INNER JOIN orders as o
ON c.customer_id=o.customer_id;
--LEFT JOIN--
SELECT c.customer_id,c.name,o.order_id,o.product
FROM customers as c
LEFT JOIN orders as o
ON c.customer_id=o.customer_id
ORDER BY customer_id;
--RIGHT JOIN 
SELECT c.customer_id,o.order_id,o.product,c.name
FROM customers as c
RIGHT JOIN orders as o
ON c.customer_id=o.customer_id;


