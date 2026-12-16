CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50),
    age INT
);

INSERT INTO customers VALUES
(101, 'Ravi', 'Kadapa', 22),
(102, 'Anil', 'Hyderabad', 25),
(103, 'Priya', 'Chennai', 28),
(104, 'Sneha', 'Kadapa', 24),
(105, 'Aryan', 'Bangalore', 30),
(106, 'Kiran', 'Hyderabad', 26),
(107, 'Divya', 'Chennai', 23);

SELECT *
FROM customers;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price NUMERIC
);

INSERT INTO products VALUES
(1, 'Laptop', 'Electronics', 60000),
(2, 'Mouse', 'Electronics', 800),
(3, 'Chair', 'Furniture', 5000),
(4, 'Desk', 'Furniture', 12000),
(5, 'Mobile', 'Electronics', 30000),
(6, 'Book', 'Stationery', 500),
(7, 'Pen', 'Stationery', 50);

SELECT *
FROM products;

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    product_id INT REFERENCES products(product_id),
    order_date DATE,
    quantity INT
);

INSERT INTO orders VALUES
(1001, 101, 1, '2024-01-10', 1),
(1002, 102, 2, '2024-02-15', 2),
(1003, 103, 5, '2024-03-20', 1),
(1004, 101, 2, '2024-04-05', 3),
(1005, 104, 3, '2024-05-12', 1),
(1006, 105, 1, '2024-06-18', 1),
(1007, 107, 6, '2024-07-01', 5);

SELECT *
FROM orders;

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    payment_method VARCHAR(20),
    amount NUMERIC,
    status VARCHAR(20)
);

INSERT INTO payments VALUES
(201, 1001, 'UPI', 60000, 'Success'),
(202, 1002, 'Card', 1600, 'Success'),
(203, 1003, 'UPI', 30000, 'Failed'),
(204, 1004, 'Cash', 2400, 'Success'),
(205, 1005, 'Card', 5000, 'Success'),
(206, 1006, 'UPI', 60000, 'Pending'),
(207, 1007, 'Cash', 2500, 'Success');

SELECT *
FROM transactions;

--1.add a phone cloumn varchar(10) to customers
ALTER TABLE customers
ADD phone_number VARCHAR(10);

UPDATE customers
SET phone_number=CASE customer_id
	WHEN 101 THEN 9876543210
	WHEN 102 THEN 7364562371
	WHEN 103 THEN 9874732467
	WHEN 104 THEN 9127463467
	WHEN 105 THEN 7862381996
END;

UPDATE customers
SET phone_number='7453567867'
WHERE customer_id=106;

UPDATE customers
SET phone_number='8745598322'
WHERE customer_id=107;
--2.add column discount numreic default 0 to products
ALTER TABLE products
ADD discount NUMERIC(2,1);

UPDATE products
SET discount=CASE product_id
	WHEN 1 THEN 0.3
	WHEN 2 THEN 0.5
	WHEN 3 THEN 0.8
	WHEN 4 THEN 0.7
	WHEN 5 THEN 0.4
	WHEN 6 THEN 0.5
	WHEN 7 THEN 0.6
END;

--3.rename name to customer_name in customers table
ALTER TABLE customers
RENAME name to customer_name;

--4.rename table payments to transactions
ALTER TABLE payments 
RENAME to transactions;
--5.
SELECT * 
FROM customers;
--6.
SELECT customer_name,city
FROM customers;
--7.
SELECT * 
FROM customers
WHERE city='Kadapa';
--8.
SELECT *
FROM customers
WHERE city != 'Kadapa';
--9.
SELECT *
FROM customers
WHERE city='Hyderabad';
--10.
SELECT *
FROM customers
WHERE age<25;
--11.
SELECT *
FROM customers
WHERE age BETWEEN 22 AND 27;
--12.
SELECT *
FROM customers
WHERE city IN ('Kadapa','Chennai');




