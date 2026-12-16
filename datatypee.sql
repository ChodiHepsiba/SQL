CREATE TABLE datatype_size_range
(
  data_type  varchar(1000) NULL,
  type_description  varchar(1000) NULL,
  type_size  varchar(1000) NULL,
  example  varchar(1000) NULL,
  type_range  varchar(1000) NULL
);


INSERT INTO datatype_size_range (data_type, type_description, type_size, example, type_range)
VALUES
  ('boolean', 'Logical Boolean (true/false)', '1 byte', 'true', 'true or false'),
  ('smallint', 'Small integer', '2 bytes', '30', '-32,768 to 32,767'),
  ('integer', 'Integer', '4 bytes. This does not have decimal places.', '123456', '-2,147,483,648 to 2,147,483,647'),
  ('bigint', 'Large integer', '8 bytes', '9876543210', '-9,223,372,036,854,775,808 to 9,223,372,036,854,775,807'),
  ('decimal', 'Exact numeric with user-specified precision and scale', 'Variable', '3.14', 'User-specified precision and scale'),
  ('numeric', 'Exact numeric with user-specified precision and scale. This has decimals too.', 'Variable', '2.71828', 'User-specified precision and scale'),
  ('real', 'Single precision floating-point', '4 bytes', '3.14159', '6 decimal digits precision'),
  ('character(n)', 'Exact length. Fixed-length character string.', 'n bytes', 'Hello', 'Fixed-length, user-specified'),
  ('varchar(n)', 'Variable length. Variable-length character string', 'Varies based on the actual string stored (up to n bytes)', 'Hello', 'Variable-length, user-specified'),
  ('text', 'Unlimited length. Variable-length character string', 'Varies', 'Hello', 'Unlimited length'),
  ('date', 'Date (year, month, day)', '4 bytes', '2023-06-19', '4713 BC to 5874897 AD'),
  ('time', 'Time of day (no time zone)', '8 bytes', '12:34:56', '00:00:00 to 24:00:00'),
  ('timestamp', 'Date and time (no time zone)', '8 bytes', '2023-06-19 12:34:56', '4713 BC to 294276 AD'),
  ('timestamp with time zone', 'Date and time with time zone', '8 bytes', '2023-06-19 12:34:56+00:00', '4713 BC to 294276 AD')
;

SELECT * 
FROM datatype_size_range;


CREATE TABLE customers
(
	customer_id INT ,
	customer_name VARCHAR(100)
);

INSERT INTO  customers(customer_id,customer_name)
VALUES
	(101,'Manish'),
	(102,'Lakshmi'),
	(103,'Tarun');
--ALTER TABLE ADD PRODUCTS
ALTER TABLE customers
ADD product VARCHAR(100);
--ADD PRICE
ALTER TABLE customers
ADD price INT;
--ADD RATING 
ALTER TABLE customers
ADD rating NUMERIC(2,1);
--VALUES FOR PRODUCT
UPDATE customers
SET product = CASE customer_id
  WHEN 101 THEN 'MacBook'
  WHEN 102 THEN 'Vivo'
  WHEN 103 THEN 'Mi'
END;
--VALUES FOR PRICE
UPDATE customers
SET  price = CASE customer_id
	WHEN 101 THEN 70000
	WHEN 102 THEN 20000
	WHEN 103 THEN 18000
END;
--VALUES FOR RATING
UPDATE customers
SET rating = CASE customer_id
	WHEN 101 THEN 4.3
	WHEN 102 THEN 3.9
	WHEN 103 THEN 4.1
END;

SELECT *
FROM customers;

--INSERTING VLAUES
INSERT INTO customers(customer_id,customer_name,product,price,rating)
VALUES
	(104,'Henry','Oneplus',35000,4.2),
	(105,'Aryan','Samsung','65000',4.8);
INSERT INTO customers(customer_id,customer_name,product,price,rating)
VALUES
	(106,'Dhanu','Vivo',15000,4.8),
	(107,'Hepsi','Vivo',12000,4.9);
	
SELECT * 
FROM customers;

--DROP A COLUMN
ALTER TABLE customers
DROP column time;
--RENAME--
ALTER TABLE customers
RENAME column customer_name TO name ;
--DELETE
DELETE FROM customers 
WHERE customer_id=105;
--WITHOUT WHERE CLASS--(ALL DATA ERASED IN THE TABLE)
DELETE FROM customers;
--showing 2 rows
SELECT * 
FROM customers LIMIT 2;
--
SELECT product 
FROM customers;

--TO SHOW DISTINCT VALUES--
SELECT DISTINCT product
FROM customers;

--INSERTING MULTIPLE COULUMN
ALTER TABLE customers
ADD COLUMN discount INT,
ADD COLUMN subscription VARCHAR(100),
ADD COLUMN email VARCHAR(100);

UPDATE customers
SET discount = CASE customer_id
    WHEN 101 THEN 0.5
    WHEN 102 THEN 0.6
    WHEN 103 THEN 0.7
	WHEN 104 THEN 0.5
    WHEN 105 THEN 0.4
    WHEN 106 THEN 0.9
	WHEN 107 THEN 0.6
END,
subscription= CASE customer_id
    WHEN 101 THEN 'premium'
    WHEN 102 THEN 'normal'
    WHEN 103 THEN 'premium'
	WHEN 104 THEN 'premium'
    WHEN 106 THEN 'normal'
    WHEN 107 THEN 'premium'
	
	
END,
email = CASE customer_id
    WHEN 101 THEN 'hi.hello@gmail.com'
    WHEN 102 THEN 'hepsi@gmail.com'
    WHEN 103 THEN 'sailu@gmail.com'
	WHEN 104 THEN 'dady@gmail.com'
    WHEN 105 THEN 'priya@gmail.com'
    WHEN 106 THEN 'mary@gmail.com'
	WHEN 107 THEN 'charu@gmail.com'
END;
SELECT *
FROM customers;

UPDATE customers
SET subscription='premium'
WHERE customer_id=105;


