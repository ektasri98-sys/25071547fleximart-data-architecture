-- DIM_DATE DATA (Jan–Feb 2024)

INSERT INTO dim_date VALUES
(20240101, '2024-01-01', 'Monday', 1, 1, 'January', 'Q1', 2024, FALSE),
(20240102, '2024-01-02', 'Tuesday', 2, 1, 'January', 'Q1', 2024, FALSE),
(20240103, '2024-01-03', 'Wednesday', 3, 1, 'January', 'Q1', 2024, FALSE),
(20240106, '2024-01-06', 'Saturday', 6, 1, 'January', 'Q1', 2024, TRUE),
(20240107, '2024-01-07', 'Sunday', 7, 1, 'January', 'Q1', 2024, TRUE),

(20240201, '2024-02-01', 'Thursday', 1, 2, 'February', 'Q1', 2024, FALSE),
(20240202, '2024-02-02', 'Friday', 2, 2, 'February', 'Q1', 2024, FALSE),
(20240203, '2024-02-03', 'Saturday', 3, 2, 'February', 'Q1', 2024, TRUE),
(20240204, '2024-02-04', 'Sunday', 4, 2, 'February', 'Q1', 2024, TRUE);

-- DIM_PRODUCT DATA

INSERT INTO dim_product (product_id, product_name, category, subcategory, unit_price) VALUES
('P001', 'Samsung Galaxy S21', 'Electronics', 'Mobile', 45000),
('P002', 'Apple iPhone 13', 'Electronics', 'Mobile', 70000),
('P003', 'Dell Inspiron Laptop', 'Electronics', 'Laptop', 55000),
('P004', 'HP Pavilion Laptop', 'Electronics', 'Laptop', 60000),
('P005', 'Sony Headphones', 'Electronics', 'Accessories', 3000),

('P006', 'Nike Running Shoes', 'Fashion', 'Footwear', 5000),
('P007', 'Adidas Sneakers', 'Fashion', 'Footwear', 4500),
('P008', 'Levis Jeans', 'Fashion', 'Clothing', 2500),
('P009', 'H&M T-Shirt', 'Fashion', 'Clothing', 1500),
('P010', 'Puma Jacket', 'Fashion', 'Clothing', 4000),

('P011', 'Wooden Chair', 'Home', 'Furniture', 3500),
('P012', 'Dining Table', 'Home', 'Furniture', 15000),
('P013', 'LED Bulb', 'Home', 'Lighting', 300),
('P014', 'Ceiling Fan', 'Home', 'Appliances', 4500),
('P015', 'Microwave Oven', 'Home', 'Appliances', 12000);

-- DIM_CUSTOMER DATA

INSERT INTO dim_customer (customer_id, customer_name, city, state, customer_segment) VALUES
('C001', 'Rahul Sharma', 'Bangalore', 'Karnataka', 'Retail'),
('C002', 'Priya Patel', 'Mumbai', 'Maharashtra', 'Retail'),
('C003', 'Amit Kumar', 'Delhi', 'Delhi', 'Corporate'),
('C004', 'Sneha Reddy', 'Hyderabad', 'Telangana', 'Retail'),

('C005', 'Vikram Singh', 'Bangalore', 'Karnataka', 'Corporate'),
('C006', 'Anjali Mehta', 'Mumbai', 'Maharashtra', 'Retail'),
('C007', 'Rohit Verma', 'Delhi', 'Delhi', 'Home Office'),
('C008', 'Pooja Iyer', 'Chennai', 'Tamil Nadu', 'Retail'),

('C009', 'Karthik Nair', 'Bangalore', 'Karnataka', 'Corporate'),
('C010', 'Neha Shah', 'Mumbai', 'Maharashtra', 'Home Office'),
('C011', 'Arjun Rao', 'Hyderabad', 'Telangana', 'Retail'),
('C012', 'Lakshmi Krishnan', 'Chennai', 'Tamil Nadu', 'Corporate');
