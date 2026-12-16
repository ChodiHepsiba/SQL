-- DROP OLD TABLES IF EXISTS
DROP TABLE IF EXISTS order_items, orders, products, customers, employees, departments CASCADE;

-- 1. DEPARTMENTS
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL,
    location VARCHAR(50)
);

-- 2. EMPLOYEES
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    salary NUMERIC(10,2),
    hire_date DATE,
    manager_id INT REFERENCES employees(emp_id)
);

-- 3. CUSTOMERS
CREATE TABLE customers (
    cust_id SERIAL PRIMARY KEY,
    cust_name VARCHAR(100),
    city VARCHAR(50),
    country VARCHAR(50)
);

-- 4. PRODUCTS
CREATE TABLE products (
    prod_id SERIAL PRIMARY KEY,
    prod_name VARCHAR(100),
    category VARCHAR(50),
    price NUMERIC(10,2),
    stock INT
);

-- 5. ORDERS
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    cust_id INT REFERENCES customers(cust_id),
    order_date DATE,
    status VARCHAR(20)
);

-- 6. ORDER_ITEMS
CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    prod_id INT REFERENCES products(prod_id),
    quantity INT
);

-- INSERT DATA
INSERT INTO departments (dept_name, location) VALUES 
('IT','Bangalore'), ('HR','Chennai'), ('Sales','Mumbai'), ('Finance','Delhi'), ('Marketing','Hyderabad');

INSERT INTO employees (emp_name, email, dept_id, salary, hire_date, manager_id) VALUES
('Amit Kumar','amit@co.com',1,80000,'2020-01-15',NULL),
('Priya Singh','priya@co.com',1,75000,'2021-03-10',1),
('Rahul Rao','rahul@co.com',1,90000,'2019-07-20',1),
('Sneha Reddy','sneha@co.com',2,60000,'2022-02-11',NULL),
('Vikram','vikram@co.com',3,65000,'2020-11-05',NULL),
('Anjali','anjali@co.com',3,70000,'2021-06-18',5),
('Suresh','suresh@co.com',4,85000,'2018-09-12',NULL),
('Kavya','kavya@co.com',5,62000,'2023-01-20',NULL),
('Arjun','arjun@co.com',1,78000,'2022-05-14',1),
('Meena','meena@co.com',2,58000,'2023-03-01',4),
('Ravi','ravi@co.com',3,68000,'2020-08-25',5),
('Pooja','pooja@co.com',4,82000,'2021-10-10',7),
('Karan','karan@co.com',5,60000,'2022-12-01',8),
('Divya','divya@co.com',1,95000,'2017-04-05',1),
('Manoj','manoj@co.com',3,55000,'2023-07-15',5);

INSERT INTO customers (cust_name, city, country) VALUES
('Ramesh','Tirupati','India'),('Sita','Vizag','India'),('John','New York','USA'),
('Aisha','Dubai','UAE'),('David','London','UK'),('Lakshmi','Chennai','India'),
('Kumar','Bangalore','India'),('Sophia','Toronto','Canada'),('Ali','Mumbai','India'),('Emma','Sydney','Australia');

INSERT INTO products (prod_name, category, price, stock) VALUES
('Laptop Dell XPS','Electronics',80000,20),('iPhone 15','Electronics',70000,30),
('Office Chair','Furniture',8000,50),('Desk Table','Furniture',12000,40),
('Python Book','Books',500,100),('SQL Book','Books',600,100),
('Mouse Wireless','Electronics',1200,200),('Keyboard','Electronics',2000,150),
('Water Bottle','Grocery',400,300),('Coffee Powder','Grocery',350,500);

INSERT INTO orders (cust_id, order_date, status) VALUES
(1,'2024-01-10','Delivered'),(2,'2024-02-15','Delivered'),(3,'2024-03-20','Shipped'),
(1,'2024-04-05','Delivered'),(5,'2024-04-10','Cancelled'),(6,'2024-05-01','Delivered'),
(7,'2024-05-12','Delivered'),(8,'2024-06-18','Shipped'),(2,'2024-07-22','Delivered'),
(3,'2024-08-10','Delivered'),(9,'2024-09-05','Delivered'),(10,'2024-10-01','Shipped');

INSERT INTO order_items (order_id, prod_id, quantity) VALUES
(1,1,1),(1,7,1),(2,2,1),(2,8,1),(3,3,2),(4,5,2),(4,6,1),(5,1,1),(6,2,1),(6,7,2),
(7,9,3),(7,10,2),(8,4,1),(9,1,1),(9,2,1),(10,5,5),(11,8,2),(11,7,2),(12,3,1),(12,4,1);

SELECT *
FROM departments;

SELECT *
FROM employees;

SELECT *
FROM customers;

SELECT *
FROM products;

SELECT *
FROM orders;

SELECT * 
FROM order_items;

--1.SHOW ALL EMPLOYEES
SELECT *
FROM employees;
--2.SHOW EMPLOYEES NAMES AND SALARY
SELECT emp_name,salary
FROM employees;
--3.SHOW EMPLOYEES WITH SALARY > 70000
SELECT *
FROM employees
WHERE salary > 70000;
--4.SHOW EMPLOYEES IN IT DEPARTMENT (DEPT_ID=1)
SELECT *
FROM employees
WHERE dept_id=1;
--5.SHOW EMPLOYEES HIRED AFTER 2022-01-01
SELECT *
FROM employees 
WHERE hire_date > '2022-01-01';
--6.SHOW EMPLOYEES WITH SALARY IN BETWEEN 60000 AND 80000
SELECT *
FROM employees
WHERE salary BETWEEN 60000 AND 80000;
--7.SHOW EMPLOYEES WHOSE EMAIL CONTAINS CO.COM
SELECT *
FROM employees
WHERE email LIKE '%co.com%';
--8.SHOW EMPLOYEES WHO HAVE NO MANAGER ( manager_id is NULL)
SELECT *
FROM employees 
WHERE manager_id IS NULL;
--9.SHOW EMPLOYEES SORTED BY DESCENDING
SELECT *
FROM employees 
ORDER BY SALARY DESC;
--10SHOW TOP 5 HIGHEST PAID EMPLOYEES
SELECT *
FROM employees
ORDER BY SALARY DESC
LIMIT 5;
--11.SHOW DISTICT CITIES FROM CUSTOMERS
SELECT DISTINCT city
FROM customers;
--12.SHOW CUSTOMERS WHERE COUNTRY IS INDIA
SELECT *
FROM customers
WHERE country='India';
--13.SHOW PRODUCTS WHERE PRICE IS < 10000
SELECT *
FROM products 
WHERE price<1000;
--14.SHOW EMPLOYEES WHOSE NAMES STARTS WITH 'A'
SELECT *
FROM employees
WHERE emp_name LIKE '%A';
--15.SHOW PRODUCTS IN ELECTRONICS CATEGORY
SELECT *
FROM products
WHERE category='Electronics';
--16.SHOW ORDERS WITH STATUS DELIVERED
SELECT *
FROM orders
WHERE status='Delivered';
--17.SHOW ORDERS IN YEAR 2024 ,MONTH 04
SELECT *
FROM orders
WHERE order_date >= '2024-04-01' AND order_date < '2024-05-01';
--18.SHOW EMPLOYEES WHOSE DEPT_ID IS 1,3,5
SELECT *
FROM employees
WHERE dept_id IN (1,3,5);
--19.SHOW EMPLOYEES NOT IN HR DEPARTMENT
SELECT *
FROM employees
WHERE dept_id != 2;
--20.SHOW PRODUCT_NAME AND PRICE _1.18 AS PRICE_WITH_GST
SELECT prod_name ,price *1.18 AS
price_with_gst FROM products;
--21.SHOW EMPPLOYEES WHOSE CITY IS TTP OR CHENNAI
SELECT *
FROM  customers
WHERE city IN ('Tirupati','Chennai');
--22.SHOW EMPLOYEES WHERE HIRE DATE IS 2021
SELECT *
FROM employees 
WHERE EXTRACT (YEAR FROM hire_date) = 2021;
--23.SHOW PRODUCTS WITHS STOCK > 100  SORTEED BY PRICE
SELECT *
FROM products 
WHERE stock > 100 ORDER BY price asc;
--24.Show employees with second word in LIMIT and OFFSET - get employees 6 to 10
SELECT *
FROM employees 
ORDER BY emp_id LIMIT 5 OFFSET 5;
--25.Show all products with category in uppercase
SELECT prod_name ,UPPER (category) 
FROM products;
--AGGREGATE,GROUP BY, HAVING
--26.COUNT TOTAL EMPLOYEES
SELECT COUNT(*)
FROM employees;
--27.FIND SUM,AVG,MAX,MIN SALARY
SELECT SUM(salary), AVG(salary),MAX(salary),MIN(salary)
FROM employees
GROUP BY dept_id;