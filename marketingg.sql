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
--creating table and merging some colummns
CREATE TABLE campaign_info as
SELECT campaign_name,cast(sum(conversions) as float) as total_conversions,cast(sum(clicks) as float) as total_clicks
FROM campaigns as c
INNER JOIN campaign_performance as cp
ON c.campaign_id=cp.campaign_id
GROUP BY campaign_name;
--rank,dense rank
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
---budget byb creating table
CREATE TABLE budget as
SELECT campaign_id,campaign_budget,
CASE WHEN campaign_budget <= 1500 THEN 'Low Budget'
	 WHEN campaign_budget > 1500 AND campaign_budget < 2000 THEN 'Medium Budget'
	 WHEN campaign_budget >= 2000 THEN 'High Budget'
END AS budget
FROM campaigns;
--
SELECT *
FROM campaigns;
---wihtout creating table
ALTER TABLE campaigns
ADD budget_flag VARCHAR(60);
UPDATE campaigns
SET budget_flag = CASE
WHEN campaign_budget <=1500 THEN 'Low Budget'
WHEN campaign_budget > 1500 AND campaign_budget < 2000 THEN 'Medium Budget'
WHEN campaign_budget >=2000 THEN 'High Budget'
END;
---date,profit
SELECT *
FROM campaign_performance;
SELECT date,profit
FROM campaign_performance
WHERE date = '2022-07-01';

--campaign name,id,impressions,clicks
SELECT c.campaign_id,c.campaign_name,cp.clicks,cp.impressions,cp.date,cp.profit
FROM campaigns as c
INNER JOIN campaign_performance as cp
ON c.campaign_id=cp.campaign_id;
---
SELECT * 
FROM budget;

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






INSERT INTO orders (
    customer_id,
    product_id,
    order_date,
    order_quantity,
    order_total
)
VALUES
-- Customer 1
(1, 3,  '2022-03-16', 2, 259.98),
(1, 11, '2022-03-20', 1, 279.99),
(1, 13, '2022-04-05', 1, 1799.99),
(1, 19, '2022-04-15', 2, 239.98),

-- Customer 2
(2, 5,  '2022-03-18', 1, 549.99),
(2, 10, '2022-04-02', 2, 59.98),
(2, 17, '2022-04-12', 1, 229.99),
(2, 21, '2022-05-01', 1, 299.99),

-- Customer 3
(3, 1,  '2022-03-20', 1, 1499.99),
(3, 6,  '2022-04-10', 1, 499.99),
(3, 14, '2022-04-20', 1, 1999.99),
(3, 20, '2022-05-05', 1, 2495.00),

-- Customer 4
(4, 7,  '2022-03-22', 2, 179.98),
(4, 8,  '2022-04-03', 1, 79.99),
(4, 12, '2022-04-17', 1, 129.99),
(4, 15, '2022-05-10', 2, 119.98),

-- Customer 5
(5, 2,  '2022-03-25', 1, 1899.99),
(5, 11, '2022-04-05', 1, 279.99),
(5, 18, '2022-04-22', 2, 459.98),
(5, 20, '2022-05-15', 1, 2495.00),

-- Customer 6
(6, 4,  '2022-03-27', 1, 249.99),
(6, 9,  '2022-04-08', 1, 179.99),
(6, 16, '2022-04-25', 2, 159.98),

-- Customer 7
(7, 1,  '2022-03-29', 1, 1499.99),
(7, 6,  '2022-04-11', 1, 499.99),
(7, 19, '2022-05-02', 1, 119.99),

-- Customer 8
(8, 3,  '2022-03-30', 1, 129.99),
(8, 7,  '2022-04-14', 2, 179.98),
(8, 15, '2022-05-06', 1, 59.99),

-- Customer 9
(9, 13, '2022-04-01', 1, 1799.99),
(9, 11, '2022-04-18', 1, 279.99),
(9, 21, '2022-05-09', 1, 299.99),

-- Customer 10
(10, 8,  '2022-04-03', 2, 159.98),
(10, 12, '2022-04-19', 1, 129.99),
(10, 17, '2022-05-12', 1, 229.99),

-- Customer 11
(11, 1,  '2022-04-05', 1, 1499.99),
(11, 14, '2022-04-21', 1, 1999.99),

-- Customer 12
(12, 10, '2022-04-07', 3, 89.97),
(12, 18, '2022-04-23', 1, 229.99),
(12, 19, '2022-05-14', 1, 119.99),

-- Customer 13
(13, 5,  '2022-04-09', 1, 549.99),
(13, 6,  '2022-04-24', 1, 499.99),
(13, 20, '2022-05-18', 1, 2495.00),

-- Customer 14
(14, 9,  '2022-04-12', 2, 359.98),
(14, 16, '2022-04-27', 1, 79.99),
(14, 21, '2022-05-20', 1, 299.99),

-- Customer 15
(15, 2,  '2022-04-15', 1, 1899.99),
(15, 4,  '2022-04-29', 1, 249.99),
(15, 13, '2022-05-22', 1, 1799.99);



UPDATE orders
SET timestamp =
    DATE_TRUNC('day', order_date)
    + INTERVAL '9 hours'
    + INTERVAL '30 minutes'
    + INTERVAL '1 second' * order_id
WHERE timestamp IS NULL;


INSERT INTO campaigns (
    customer_id,
    product_id,
    campaign_name,
    campaign_description,
    campaign_start_date,
    campaign_end_date,
    campaign_budget,
    campaign_channel
)
VALUES
(4, 5, 'Fitness Challenge 2022',
 'Promote fitness products for summer fitness goals',
 '2022-06-01', '2022-06-30', 3500, 'Email'),

(5, 6, 'Gaming Festival 2022',
 'Special offers on gaming products',
 '2022-06-10', '2022-07-10', 6000, 'Social Media'),

(6, 11, 'Audio Experience 2022',
 'Promote premium wireless audio products',
 '2022-07-01', '2022-07-31', 4000, 'Email'),

(7, 13, 'Laptop Upgrade Sale',
 'Upgrade your laptop with special offers',
 '2022-07-15', '2022-08-15', 7000, 'Social Media'),

(8, 7, 'Summer Footwear Sale',
 'Summer discounts on popular footwear',
 '2022-06-15', '2022-07-15', 2500, 'Instagram'),

(9, 14, 'Photography Festival',
 'Special campaign for photography enthusiasts',
 '2022-08-01', '2022-08-31', 8000, 'Email'),

(10, 12, 'Winter Clothing Sale',
 'Special discounts on winter clothing',
 '2022-11-01', '2022-11-30', 3000, 'Facebook'),

(11, 18, 'Smart Home Campaign',
 'Promote smart home products',
 '2022-09-01', '2022-09-30', 4500, 'Email'),

(12, 19, 'Running Season Sale',
 'Promote running and sports footwear',
 '2022-10-01', '2022-10-31', 2800, 'Instagram'),

(13, 20, 'Indoor Cycling Campaign',
 'Promote premium indoor cycling equipment',
 '2022-09-15', '2022-10-15', 9000, 'Social Media'),

(14, 9, 'Health Tracking Campaign',
 'Promote health and fitness trackers',
 '2022-08-15', '2022-09-15', 3500, 'Email'),

(15, 21, 'Premium Audio Sale',
 'Promote premium headphones',
 '2022-10-15', '2022-11-15', 5000, 'Social Media');
 
 
 
 INSERT INTO customer_engagements (
    engagement_id,
    customer_id,
    campaign_id,
    engagement_date,
    engagement_type,
    engagement_value,
    engagement_channel
)
VALUES
(11, 4, 16, '2022-06-05', 'click', 15.00, 'email'),
(12, 5, 17, '2022-06-12', 'impression', 0.00, 'facebook'),
(13, 6, 18, '2022-07-05', 'click', 20.00, 'email'),
(14, 7, 19, '2022-07-20', 'click', 30.00, 'facebook'),
(15, 8, 20, '2022-06-20', 'impression', 0.00, 'instagram'),
(16, 9, 21, '2022-08-05', 'click', 50.00, 'email'),
(17, 10, 22, '2022-11-05', 'click', 10.00, 'facebook'),
(18, 11, 23, '2022-09-05', 'impression', 0.00, 'email'),
(19, 12, 24, '2022-10-05', 'click', 25.00, 'instagram'),
(20, 13, 25, '2022-09-20', 'click', 100.00, 'facebook'),
(21, 14, 26, '2022-08-20', 'impression', 0.00, 'email'),
(22, 15, 27, '2022-10-20', 'click', 40.00, 'facebook');




INSERT INTO campaign_performance (
    campaign_id,
    date,
    engagement_id,
    impressions,
    clicks,
    conversions,
    conversion_rate,
    revenue,
    cost,
    profit
)
VALUES
(16, '2022-06-05', 11, 6000, 300, 35, 0.1167, 4200, 3000, 1200),
(16, '2022-06-15', 11, 7500, 375, 45, 0.1200, 5200, 3300, 1900),

(17, '2022-06-12', 12, 9000, 450, 55, 0.1222, 6800, 5000, 1800),
(17, '2022-06-22', 12, 11000, 550, 70, 0.1273, 8200, 5700, 2500),

(18, '2022-07-05', 13, 7000, 350, 42, 0.1200, 4800, 3500, 1300),
(18, '2022-07-15', 13, 8500, 425, 50, 0.1176, 5900, 3900, 2000),

(19, '2022-07-20', 14, 12000, 600, 75, 0.1250, 9500, 6800, 2700),
(19, '2022-07-30', 14, 14000, 700, 90, 0.1286, 11000, 7200, 3800),

(20, '2022-06-20', 15, 5000, 250, 28, 0.1120, 3200, 2200, 1000),
(20, '2022-07-01', 15, 6500, 325, 35, 0.1077, 4100, 2600, 1500),

(21, '2022-08-05', 16, 15000, 750, 95, 0.1267, 12000, 8500, 3500),
(21, '2022-08-15', 16, 18000, 900, 120, 0.1333, 15000, 9500, 5500),

(22, '2022-11-05', 17, 7000, 350, 40, 0.1143, 5000, 3200, 1800),
(22, '2022-11-15', 17, 9000, 450, 52, 0.1156, 6300, 3800, 2500),

(23, '2022-09-05', 18, 8000, 400, 48, 0.1200, 6200, 4300, 1900),
(23, '2022-09-15', 18, 9500, 475, 60, 0.1263, 7500, 4800, 2700),

(24, '2022-10-05', 19, 5500, 275, 32, 0.1164, 3900, 2500, 1400),
(24, '2022-10-15', 19, 7000, 350, 45, 0.1286, 5200, 3000, 2200),

(25, '2022-09-20', 20, 16000, 800, 110, 0.1375, 14000, 10000, 4000),
(25, '2022-10-01', 20, 19000, 950, 135, 0.1421, 17000, 11500, 5500),

(26, '2022-08-20', 21, 6500, 325, 38, 0.1169, 4700, 3000, 1700),
(26, '2022-09-01', 21, 8000, 400, 50, 0.1250, 6000, 3500, 2500),

(27, '2022-10-20', 22, 10000, 500, 65, 0.1300, 8500, 5200, 3300),
(27, '2022-11-01', 22, 12500, 625, 80, 0.1280, 10500, 6000, 4500);



INSERT INTO customer_engagements
(
    engagement_id,
    customer_id,
    campaign_id,
    engagement_date,
    engagement_type,
    engagement_value,
    engagement_channel
)
VALUES
(23, 1, 16, '2022-06-07', 'impression', 0.00, 'youtube'),
(24, 4, 16, '2022-06-09', 'click',      18.00, 'youtube'),

(25, 2, 17, '2022-06-14', 'click',      22.00, 'google_ads'),
(26, 5, 17, '2022-06-18', 'impression', 0.00, 'google_ads'),

(27, 3, 18, '2022-07-07', 'click',      12.00, 'twitter'),
(28, 6, 18, '2022-07-09', 'impression', 0.00, 'twitter'),

(29, 7, 19, '2022-07-22', 'click',      35.00, 'linkedin'),
(30, 11, 19, '2022-07-24', 'impression', 0.00, 'linkedin'),

(31, 8, 20, '2022-06-23', 'click',      15.00, 'whatsapp'),
(32, 12, 20, '2022-06-25', 'click',      20.00, 'whatsapp'),

(33, 9, 21, '2022-08-08', 'click',      30.00, 'sms'),
(34, 13, 21, '2022-08-10', 'impression', 0.00, 'sms'),

(35, 10, 22, '2022-11-08', 'click',      25.00, 'website'),
(36, 14, 22, '2022-11-10', 'impression', 0.00, 'website'),

(37, 15, 27, '2022-10-23', 'click',      45.00, 'instagram'),
(38, 1, 27, '2022-10-25', 'impression', 0.00, 'instagram'),

(39, 2, 23, '2022-09-08', 'click',      17.00, 'facebook'),
(40, 5, 23, '2022-09-12', 'impression', 0.00, 'facebook'),

(41, 3, 24, '2022-10-08', 'click',      28.00, 'email'),
(42, 6, 24, '2022-10-12', 'impression', 0.00, 'email');

---------------------------------------------
SELECT *
FROM campaign_performance;

SELECT *
FROM campaigns;

SELECT * 
FROM customer_engagements;

SELECT *
FROM orders;
--MUMBAI ---
SELECT *
FROM customers
WHERE city='Mumbai';
----------NO.OF ORDERS FROM (SUM)
SELECT c.customer_id,c.first_name,c.last_name,c.gender,c.city,SUM(o.order_total) AS total_order
FROM customers as c
JOIN orders as o
ON c.customer_id=o.customer_id
--WHERE city='Mumbai'
GROUP BY c.customer_id,c.city
ORDER BY customer_id,SUM(o.order_total) DESC;
------EXPENSIVE
SELECT product_id,product_name,product_price
FROM products
ORDER BY product_price DESC
LIMIT 1;
---IN EXPENSIVE
SELECT product_id,product_name,product_price
FROM products
ORDER BY product_price ASC
LIMIT 1;
----COUNT CUSTOMERS BY GENDER
SELECT gender, COUNT(*) AS total_customers
FROM customers
GROUP BY gender;

--RANK PRODUCTS WITHIN EACH CATEGORY
SELECT 
product_name,product_category,order_total,
ROW_NUMBER() OVER (PARTITION BY product_category ORDER BY sum(order_total) desc) as row_num_ord_total,
RANK()  OVER (PARTITION BY product_category ORDER BY sum(order_total) DESC) AS rank_ord_total,
DENSE_RANK() OVER (PARTITION BY product_category ORDER BY sum(order_total) DESC) AS dense_rank_ord_total
	FROM products as p
	JOIN ORDERS AS o
	ON p.product_id=o.product_id
GROUP BY product_category,product_name,order_total;






