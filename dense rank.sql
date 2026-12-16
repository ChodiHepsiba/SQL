-- FIRST QUERY
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    price INT
);

INSERT INTO products (price) VALUES
(30),
(45),
(45),
(28),
(250),
(40),
(10),
(45),
(14),
(250);

SELECT * 
FROM products;
-- SECOND QUERY


CREATE TABLE products1 (
    product_id SERIAL PRIMARY KEY,
    brand VARCHAR(50),
    product_name VARCHAR(50),
    price INT
);

INSERT INTO products1 (brand, product_name, price) VALUES
('Tata',      'Salt',        30),
('Aashirvaad','Atta',        45),
('Patanjali', 'Atta',        45),
('Amul',      'Milk',        28),
('Amul',      'Butter',     250),
('Britannia', 'Bread',      40),
('Parle',     'Gluco',       10),
('ITC',       'Aashirvaad',  45),
('Nestle',    'Maggie',      14),
('Tata',      'Tea',        250);

SELECT * 
FROM products1;


SELECT
    brand,
    product_name,
    price,
    ROW_NUMBER() OVER (ORDER BY price DESC) AS row_num_price,
    RANK()       OVER (ORDER BY price DESC) AS rank_price,
    DENSE_RANK() OVER (ORDER BY price DESC) AS dense_rank_price
FROM products1;



SELECT
    price,
    ROW_NUMBER() OVER (PARTITION BY brand ORDER BY price DESC) AS row_num_price_by_brand,
    RANK() OVER (PARTITION BY brand ORDER BY price DESC) AS rank_price_by_brand,
    DENSE_RANK() OVER (PARTITION BY brand ORDER BY price DESC) AS dense_rank_price_by_brand
FROM products1;