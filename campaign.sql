CREATE TABLE customers (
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


INSERT INTO customers (first_name, last_name, email, phone, city, state, country, age, gender, zip_code)
VALUES ('Aarav', 'Sharma', 'aaravsharma@ymails.com', '9551234567', 'Mumbai', 'Maharashtra', 'India', 30, 'Male', '400001'),
('Kavya', 'Patel', 'kavyapatel@ymails.com', '9552345678', 'Delhi', 'Delhi', 'India', 25, 'Female', '110001'),
('Vikram', 'Rao', 'vikramrao@ymails.com', '9553456789', 'Bengaluru', 'Karnataka', 'India', 40, 'Male', '560001'),
('Priya', 'Kumar', 'priyakumar@ymails.com', '9554567890', 'Chennai', 'Tamil Nadu', 'India', 35, 'Female', '600001'),
('Rahul', 'Singh', 'rahulsingh@ymails.com', '9555678901', 'Hyderabad', 'Telangana', 'India', 28, 'Male', '500001'),
('Neha', 'Gupta', 'nehagupta@ymails.com', '9556789012', 'New Delhi', 'Delhi', 'India', 29, 'Female', '110002'),
('Rahul', 'Shah', 'rahulshah@ymails.com', '9557890123', 'Ahmedabad', 'Gujarat', 'India', 32, 'Male', '380001'),
('Sakshi', 'Rajput', 'sakshirajput@ymails.com', '9558901234', 'Jaipur', 'Rajasthan', 'India', 27, 'Female', '302001'),
('Aryan', 'Mehta', 'aryanmehta@ymails.com', '9559012345', 'Mumbai', 'Maharashtra', 'India', 24, 'Male', '400051'),
('Mira', 'Shah', 'mirashah@ymails.com', '9550123456', 'Kolkata', 'West Bengal', 'India', 31, 'Female', '700001'),
('Aarav', 'Chopra', 'aaravchopra@ymails.com', '9551234567', 'Chandigarh', 'Punjab', 'India', 26, 'Male', '160017'),
('Zara', 'Ali', 'zaraali@ymails.com', '9552345678', 'Lucknow', 'Uttar Pradesh', 'India', 28, 'Female', '226001'),
('Raj', 'Kapoor', 'rajkapoor@ymails.com', '9553456789', 'Bengaluru', 'Karnataka', 'India', 30, 'Male', '560011'),
('Kritika', 'Gandhi', 'kritikagandhi@ymails.com', '9554567890', 'Hyderabad', 'Telangana', 'India', 26, 'Female', '500081'),
('Vishal', 'Kumar', 'vishalkumar@ymails.com', '9555678901', 'Chennai', 'Tamil Nadu', 'India', 29, 'Male', '600002');



CREATE TABLE products (
 product_id SERIAL PRIMARY KEY,
 product_name VARCHAR(50),
 product_description TEXT,
 product_category VARCHAR(50),
 product_price NUMERIC(8, 2),
 product_brand VARCHAR(50)
);


INSERT INTO products (product_name, product_description, product_category, product_price, product_brand)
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



CREATE TABLE orders (
  order_id SERIAL PRIMARY KEY,
  customer_id INT REFERENCES customers(customer_id),
  product_id INT REFERENCES products(product_id),
  order_date DATE,
  order_quantity INT,
  order_total NUMERIC(8, 2)
);


INSERT INTO orders (customer_id, product_id, order_date, order_quantity, order_total)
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

ALTER TABLE orders ADD COLUMN timestamp TIMESTAMP;

UPDATE orders
SET timestamp = DATE_TRUNC('day', order_date)
              + INTERVAL '9 hours'
              + INTERVAL '30 minutes'
              + INTERVAL '1 second' * order_id;

CREATE TABLE campaigns (
  campaign_id SERIAL PRIMARY KEY,
  customer_id INT,
  product_id INT,
  campaign_name VARCHAR(255),
  campaign_description TEXT,
  campaign_start_date DATE,
  campaign_end_date DATE,
  campaign_budget DECIMAL(10, 2),
  campaign_channel VARCHAR(255),
  FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
  FOREIGN KEY (product_id) REFERENCES products (product_id)
);



INSERT INTO campaigns (customer_id, product_id, campaign_name, campaign_description, campaign_start_date, campaign_end_date, campaign_budget, campaign_channel)
VALUES
(1, 2, 'Summer Sale 2023', 'Get 20% off on all products this summer', '2023-06-01', '2023-08-31', 5000, 'Email'),
(2, 3, 'Back to School Sale 2023', 'Get ready for the new school year with our discounted products', '2023-08-01', '2023-09-30', 3000, 'Social Media'),
(1, 1, 'Holiday Season Sale 2023', 'Save big on all products this holiday season', '2023-11-01', '2023-12-31', 8000, 'Email'),
(3, 4, 'New Year Sale 2022', 'Welcome the new year with discounted products', '2022-01-01', '2022-01-31', 2000, 'Social Media'),
(2, 2, 'Valentine Day Sale 2022', 'Surprise your loved ones with our discounted products', '2022-02-01', '2022-02-14', 1500, 'Email'),
(1, 3, 'Spring Break Sale 2022', 'Get ready for spring break with discounted products', '2022-03-01', '2022-03-31', 5000, 'Social Media'),
(3, 1, 'Easter Sale 2022', 'Celebrate Easter with discounted products', '2022-04-01', '2022-04-30', 2500, 'Email'),
(2, 4, 'Mother Day Sale 2022', 'Show your mom some love with our discounted products', '2022-05-01', '2022-05-10', 1000, 'Social Media'),
(1, 2, 'Summer Sale 2022', 'Get 20% off on all products this summer', '2022-06-01', '2022-08-31', 5000, 'Email'),
(3, 3, 'Back to School Sale 2022', 'Get ready for the new school year with our discounted products', '2022-08-01', '2022-09-30', 3000, 'Social Media'),
(1, 1, 'Holiday Season Sale 2022', 'Save big on all products this holiday season', '2022-11-01', '2022-12-31', 8000, 'Email'),
(2, 4, 'New Year Sale 2021', 'Welcome the new year with discounted products', '2021-01-01', '2021-01-31', 2000, 'Social Media'),
(3, 2, 'Valentine Day Sale 2021', 'Surprise your loved ones with our discounted products', '2021-02-01', '2021-02-14', 1500, 'Email'),
(2, 1, 'Spring Break Sale 2021', 'Get ready for spring break with discounted products', '2021-03-01', '2021-03-31', 5000, 'Social Media'),
(1, 4, 'Easter Sale 2021', 'Celebrate Easter with discounted products', '2021-04-01', '2021-04-30', 2500, 'Email');

SELECT * 
FROM campaigns;

CREATE TABLE customer_engagements (
    engagement_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    campaign_id INT NOT NULL,
    engagement_date DATE NOT NULL,
    engagement_type VARCHAR(50) NOT NULL,
    engagement_value DECIMAL(10,2) NOT NULL,
    engagement_channel VARCHAR(50) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    FOREIGN KEY (campaign_id) REFERENCES campaigns (campaign_id)
);



INSERT INTO customer_engagements (engagement_id, customer_id, campaign_id, engagement_date, engagement_type, engagement_value, engagement_channel)
VALUES
(1, 2, 3, '2022-03-19', 'click', 25.00, 'email'),
(2, 2, 1, '2022-06-05', 'click', 0.00, 'email'),
(3, 3, 2, '2022-06-10', 'impression', 0.00, 'facebook'),
(4, 4, 1, '2022-06-12', 'click', 0.00, 'email'),
(5, 5, 3, '2022-06-15', 'impression', 0.00, 'instagram'),
(6, 6, 1, '2022-06-20', 'impression', 0.00, 'facebook'),
(7, 1, 2, '2022-06-22', 'click', 0.00, 'email'),
(8, 2, 3, '2022-06-23', 'click', 0.00, 'instagram'),
(9, 3, 2, '2022-06-25', 'impression', 0.00, 'facebook'),
(10, 4, 3, '2022-06-28', 'click', 0.00, 'instagram');



CREATE TABLE campaign_performance (
    id SERIAL PRIMARY KEY,
    campaign_id INT NOT NULL,
    date DATE NOT NULL,
    engagement_id INT NOT NULL,
    impressions INT NOT NULL,
    clicks INT NOT NULL,
    conversions INT NOT NULL,
    conversion_rate FLOAT NOT NULL,
    revenue FLOAT NOT NULL,
    cost FLOAT NOT NULL,
    profit FLOAT NOT NULL,
    FOREIGN KEY (campaign_id) REFERENCES campaigns(campaign_id),
    FOREIGN KEY (engagement_id) REFERENCES customer_engagements(engagement_id)
);


SELECT * 
FROM campaign_performance;

CREATE TABLE campaign_info as
SELECT campaign_name,cast(sum(conversions) as float) as total_conversions,cast(sum(clicks) as float) as total_clicks
FROM campaigns as c
INNER JOIN campaign_performance as cp
ON c.campaign_id=cp.campaign_id
GROUP BY campaign_name;

SELECT campaign_id,profit,
RANK()OVER(ORDER BY profit DESC) as rank,
DENSE_RANK()OVER(ORDER BY profit DESC)as dense_rank
FROM campaign_performance
ORDER BY profit DESC;
---total profit,rank,dense rank
SELECT campaign_id,SUM(profit) AS total_profit,
    RANK() OVER (ORDER BY SUM(profit) DESC) AS rank,
    DENSE_RANK() OVER (ORDER BY SUM(profit) DESC) AS dense_rank
FROM campaign_performance
GROUP BY campaign_id
ORDER BY total_profit DESC;

ORDER BY profit DESC;
SELECT *
FROM campaign_info;


INSERT INTO campaign_performance (campaign_id, date, engagement_id, impressions, clicks, conversions, conversion_rate, revenue, cost, profit)
VALUES
(1, '2022-07-01', 1, 5000, 250, 20, 0.08, 4000, 3000, 1000),
(1, '2022-07-02', 1, 6000, 300, 30, 0.1, 4500, 3200, 1300),
(1, '2022-07-03', 1, 4500, 225, 18, 0.08, 3500, 2800, 700),
(2, '2022-07-01', 2, 7000, 350, 40, 0.11, 5000, 3800, 1200),
(2, '2022-07-02', 2, 8000, 400, 45, 0.11, 5500, 4200, 1300),
(2, '2022-07-03', 2, 6000, 300, 30, 0.1, 4500, 3500, 1000),
(3, '2022-07-01', 3, 9000, 450, 60, 0.13, 7000, 5000, 2000),
(3, '2022-07-02', 3, 10000, 500, 70, 0.14, 8000, 5500, 2500),
(3, '2022-07-03', 3, 8000, 400, 50, 0.13, 6500, 4500, 2000),
(4, '2022-07-01', 4, 10000, 500, 80, 0.16, 9000, 6500, 2500);

SELECT c.campaign_name,cp.conversion_rate
FROM campaigns as c
LEFT JOIN campaign_performance as cp
ON c.campaign_id=cp.campaign_id;
