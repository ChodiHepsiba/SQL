CREATE TABLE products (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255),
  category VARCHAR(255),
  manufacturer VARCHAR(255),
  price NUMERIC(10, 2),
  rating NUMERIC(2, 1),
  date_added TIMESTAMP
);

CREATE TABLE customers (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL,
  country VARCHAR(50) NOT NULL
);


CREATE TABLE orders (
  id SERIAL PRIMARY KEY,
  date DATE NOT NULL,
  customer_id INTEGER NOT NULL REFERENCES customers(id)
);


CREATE TABLE order_details (
  id SERIAL PRIMARY KEY,
  order_id INTEGER REFERENCES orders(id),
  product_id INTEGER REFERENCES products(id),
  quantity INTEGER
);
select * from products;
select * from customers;
select * from order_details;
select * from orders;

SELECT *
FROM products
WHERE category='Electronics'
ORDER BY price ASC;


SELECT name FROM customers;
SELECT id,name FROM customers;

SELECT manufacturer FROM products;
SELECT name FROM products;
SELECT price FROM products;

--
SELECT * FROM products 
WHERE price BETWEEN 500 AND 1500 
ORDER BY price DESC 
LIM

INSERT INTO products (name, category, manufacturer, price, rating, date_added)
VALUES ('iPhone 13 Pro Max', 'Electronics', 'Apple', 1299.99, 4.9, '2022-02-25'),
       ('Samsung Galaxy S21 Ultra', 'Electronics', 'Samsung', 1199.99, 4.8, '2022-02-24'),
       ('AirPods Pro', 'Electronics', 'Apple', 249.99, 4.7, '2022-02-22'),
       ('MacBook Pro 16-inch', 'Electronics', 'Apple', 2399.99, 4.9, '2022-02-20'),
       ('Harry Potter and the Philosopher''s Stone', 'Books', 'Bloomsbury Publishing', 10.99, 4.5, '2022-02-15'),
       ('The Lord of the Rings', 'Books', 'George Allen & Unwin', 25.99, 4.8, '2022-02-12'),
       ('Canon EOS R5', 'Electronics', 'Canon', 3899.99, 4.6, '2022-02-08'),
       ('Nikon Z7 II', 'Electronics', 'Nikon', 2999.99, 4.7, '2022-02-04');


INSERT INTO customers (name, email, country)
VALUES
 ('Rahul Gupta', 'RahulGupta@ymails.com', 'United States'),
 ('Priya Patel', 'PriyaPatel@ymails.com', 'Canada'),
 ('Sneha Sharma', 'SnehaSharma@ymails.com', 'United States'),
 ('Rajesh Singh', 'RajeshSingh@ymails.com', 'South Korea'),
 ('Shreya Desai', 'ShreyaDesai@ymails.com', 'Mexico');

INSERT INTO orders (date, customer_id)
VALUES
 ('2023-03-10', 1),
 ('2023-03-11', 1),
 ('2023-03-11', 3),
 ('2023-03-12', 2),
 ('2023-03-13', 4),
 ('2023-03-15', 5);

INSERT INTO order_details (order_id, product_id, quantity)
VALUES (1, 1, 2), (1, 2, 1), (1, 3, 3), (2, 1, 1), (2, 2, 2), (2, 3, 1), (2, 4, 1), (3, 5, 3), (3, 6, 2), (3, 7, 1), (4, 2, 1), (4, 5, 2), (4, 6, 1), (4, 7, 1), (4, 8, 1);

