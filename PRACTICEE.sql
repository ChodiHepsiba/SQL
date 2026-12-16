CREATE TABLE cust_table (
  customer_id SERIAL PRIMARY KEY,
  first_name VARCHAR(50),
  last_name VARCHAR(50),
  email VARCHAR(100) UNIQUE,
  phone VARCHAR(10),
  city VARCHAR(50),
  state VARCHAR(50),
  country VARCHAR(50),
  age INT,
  gender VARCHAR(10),
  zip_code VARCHAR(6)
);


INSERT INTO cust_table (first_name, last_name, email, phone, city, state, country, age, gender, zip_code)
VALUES ('Aarav', 'Sharma', 'aaravsharma@ymails.com', '9551234567', 'Mumbai', 'Maharashtra', 'India', 30, 'Male', '400001'),
('Kavya', 'Patel', 'kavyapatel@ymails.com', '9552345678', 'Delhi', 'Delhi', 'India', 25, 'Female', '110001'),
('Vikram', 'Rao', 'vikramrao@ymails.com', '9553456789', 'Bengaluru', 'Karnataka', 'India', 40, 'Male', '560001'),
('Priya', 'Kumar', 'priyakumar@ymails.com', '9554567890', 'Chennai', 'Tamil Nadu', 'India', 35, 'Female', '600001'),
('Rahul', 'Singh', 'rahulsingh@ymails.com', '9555678901', 'Hyderabad', 'Telangana', 'India', 28, 'Male', '500001'),
('Neha', 'Gupta', 'nehagupta@ymails.com', '9556789012', 'New Delhi', 'Delhi', 'India', 29, 'Female', '110002'),
('Rahul', 'Shah', 'rahulshah@ymails.com', '9557890123', 'Ahmedabad', 'Gujarat', 'India', 32, 'Male', '380001');

SELECT * 
FROM cust_table;

CREATE TABLE prod_table (
 product_id SERIAL PRIMARY KEY,
 product_name VARCHAR(50),
 product_description TEXT,
 product_category VARCHAR(50),
 product_price NUMERIC(8, 2),
 product_brand VARCHAR(50)
);


INSERT INTO prod_table (product_name, product_description, product_category, product_price, product_brand)
VALUES ('Apple MacBook Pro', 'Powerful laptop for professional use', 'Electronics', 1499.99, 'Apple'),
      ('Samsung QLED Q90R', 'Premium 4K TV with excellent picture quality', 'Electronics', 1899.99, 'Samsung'),
      ('Adidas Ultraboost', 'Comfortable running shoes with great support', 'Footwear', 129.99, 'Adidas'),
      ('Barbour Ashby Jacket', 'Stylish and durable jacket for all occasions', 'Clothing', 249.99, 'Barbour'),
      ('Garmin Forerunner 945', 'Advanced smartwatch for fitness enthusiasts', 'Fitness', 549.99, 'Garmin'),
      ('Sony PlayStation 5', 'Latest gaming console with stunning graphics', 'Electronics', 499.99, 'Sony'),
      ('Nike Air Force 1', 'Iconic sneakers with timeless design', 'Footwear', 89.99, 'Nike'),
      ('Levis 501 Original Jeans', 'Classic jeans that never go out of style', 'Clothing', 79.99, 'Levis'),
      ('Fitbit Charge 5', 'Advanced fitness tracker with health insights', 'Fitness', 179.99, 'Fitbit'),
      ('LOreal Paris Revitalift Derm Intensives', 'Anti-aging skincare with pure retinol', 'Beauty', 29.99, 'LOreal'),
      ('Bose QuietComfort Earbuds', 'Wireless earbuds with noise-cancelling technology', 'Electronics', 279.99, 'Bose'),
      ('Patagonia Better Sweater Jacket', 'Sustainable and stylish fleece jacket', 'Clothing', 129.99, 'Patagonia'),
      ('Dell XPS 15', 'A powerful laptop for gaming and creative work', 'Electronics', 1799.99, 'Dell'),
      ('Sony Alpha A7 III', 'A high-performance mirrorless camera', 'Electronics', 1999.99, 'Sony'),
      ('Converse Chuck Taylor All Star', 'Classic sneakers for casual wear', 'Footwear', 59.99, 'Converse'),
      ('Levis 501 Original Fit Jeans', 'Iconic jeans with a straight leg', 'Clothing', 79.99, 'Levis'),
      ('Fitbit Versa 3', 'A smartwatch for tracking fitness and health', 'Fitness', 229.99, 'Fitbit'),
      ('Google Nest Hub Max', 'A smart display with Google Assistant', 'Electronics', 229.99, 'Google'),
      ('Nike Air Max 270', 'Fashionable and comfortable sneakers for running', 'Footwear', 119.99, 'Nike'),
      ('Peloton Bike+', 'A high-end stationary bike for indoor cycling', 'Fitness', 2495.00, 'Peloton'),
      ('Bose QuietComfort 35 II', 'Wireless headphones with noise-cancellation', 'Electronics', 299.99, 'Bose');


CREATE TABLE orders_table (
  order_id SERIAL PRIMARY KEY,
  customer_id INT REFERENCES cust_table(customer_id),
  product_id INT REFERENCES prod_table(product_id),
  order_date DATE,
  order_quantity INT,
  order_total NUMERIC(8, 2)
);


INSERT INTO orders_table (customer_id, product_id, order_date, order_quantity, order_total)
VALUES (1, 1, '2022-03-01', 1, 999.99),
       (2, 2, '2022-03-02', 2, 1599.98),
       (3, 3, '2022-03-03', 1, 149.99),
       (4, 4, '2022-03-04', 3, 389.97),
       (5, 5, '2022-03-05', 1, 179.99),
       (1, 6, '2022-03-06', 2, 459.98),
        (2, 7, '2022-03-07', 1, 119.99),
        (3, 8, '2022-03-08', 1, 69.99),
        (4, 9, '2022-03-09', 2, 279.98),
        (5, 10, '2022-03-10', 1, 1999.00),
        (1, 8, '2022-03-11', 1, 69.99),
        (2, 6, '2022-03-12', 1, 2299.98),
        (3, 9, '2022-03-13', 3, 419.97),
        (4, 10, '2022-03-14', 1, 299.99),
        (5, 7, '2022-03-15', 2, 239.98);

SELECT *
FROM orders_table;
SELECT *
FROM prod_table;

--SELECT ONE COLUMN
SELECT product_id
FROM prod_table;
--AT A TIME ALL COLUMNS
SELECT *
FROM prod_table;
--MORE THAN ONE COLUMN
SELECT product_id,product_name
FROM prod_table;
--FEW ROWS--LIMIT
SELECT * 
FROM prod_table
LIMIT 2;
--OFFSET
SELECT *
FROM prod_table 
LIMIT 3 OFFSET 2;
--REMOVE DUPLICATE
SELECT DISTINCT state
FROM cust_table;
--WHERE AND HAVING
SELECT * 
FROM cust_table
WHERE state='Delhi';
--HAVING
SELECT age, AVG(age) AS avg_age
FROM cust_table
GROUP BY age
HAVING age>25;
--ORDER BY
SELECT * 
FROM prod_table
ORDER BY product_price ASC;
--GROUP BY--AGGREGATE FUNCTIONS--
SELECT product_brand, 
  AVG(product_price) AS avg_price,
  MAX(product_price) AS max_price,
  MIN(product_price) AS min_price
FROM prod_table
GROUP BY product_brand;
--JOINS
--1.INNER JOIN
SELECT c.customer_id,c.first_name,c.last_name,c.state,o.customer_id,o.order_id,o.order_quantity,o.product_id
FROM cust_table as c
INNER JOIN orders_table as o
ON c.customer_id = o.customer_id;
--2.LEFT JOIN
SELECT c.customer_id,c.first_name,c.last_name,c.state,o.customer_id,o.order_id,o.order_quantity,o.product_id
FROM cust_table as c
LEFT JOIN orders_table as o
ON c.customer_id = o.customer_id;
--3.RIGHT JOIN
SELECT c.customer_id,c.first_name,c.last_name,c.state,o.customer_id,o.order_id,o.order_quantity,o.product_id
FROM cust_table as c
RIGHT JOIN orders_table as o
ON c.customer_id = o.customer_id;
--4.FULL JOIN
SELECT c.customer_id,c.first_name,c.last_name,c.email,c.city,c.state,c.gender,c.age,o.customer_id,o.product_id,o.order_id,o.order_quantity,o.order_date,o.order_total
FROM cust_table as c
FULL JOIN orders_table as o
ON c.customer_id = o.customer_id;
--5.CROSS JOIN 
SELECT * 
FROM cust_table
CROSS JOIN orders_table;
--6.SELF JOIN
SELECT *
FROM 
--INSERTING MULTIPLE ROWS
INSERT INTO cust_table (first_name, last_name, email, phone, city, state, country, age, gender, zip_code)
VALUES
	('Chodi','Hepsiba','hepsibachodi153@gmail.com',8958489433,'Tirupati','Andhra Pradesh','India',20,'Female',517520),
	('Gurrappa','Dhanusree','sree07@gmail.com',9876543210,'Tirupati','Andhra Pradesh','India',20,'Female',543728),
	('Likitha','Kanchi','kanchilikitha09@gmail.com',9875443728,'Tirupati','Andhra Pradesh','India',32,'Female',578568);

SELECT * 
FROM cust_table;

--INSERTING MULTIPLE COLUMNS
ALTER TABLE orders_table
ADD COLUMN payment_mode VARCHAR(20),
ADD COLUMN delivery_status VARCHAR(30);

UPDATE order_table
SET payment_mode=CASE 
