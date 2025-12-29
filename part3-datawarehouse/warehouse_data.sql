
-- FlexiMart Data Warehouse - Sample Data


USE fleximart_dw;


-- dim_date: 30 dates (January-February 2024)
 

INSERT INTO dim_date (date_key, full_date, day_of_week, day_of_month, month, month_name, quarter, year, is_weekend) VALUES
(20240101, '2024-01-01', 'Monday', 1, 1, 'January', 'Q1', 2024, FALSE),
(20240102, '2024-01-02', 'Tuesday', 2, 1, 'January', 'Q1', 2024, FALSE),
(20240103, '2024-01-03', 'Wednesday', 3, 1, 'January', 'Q1', 2024, FALSE),
(20240104, '2024-01-04', 'Thursday', 4, 1, 'January', 'Q1', 2024, FALSE),
(20240105, '2024-01-05', 'Friday', 5, 1, 'January', 'Q1', 2024, FALSE),
(20240106, '2024-01-06', 'Saturday', 6, 1, 'January', 'Q1', 2024, TRUE),
(20240107, '2024-01-07', 'Sunday', 7, 1, 'January', 'Q1', 2024, TRUE),
(20240108, '2024-01-08', 'Monday', 8, 1, 'January', 'Q1', 2024, FALSE),
(20240109, '2024-01-09', 'Tuesday', 9, 1, 'January', 'Q1', 2024, FALSE),
(20240110, '2024-01-10', 'Wednesday', 10, 1, 'January', 'Q1', 2024, FALSE),
(20240111, '2024-01-11', 'Thursday', 11, 1, 'January', 'Q1', 2024, FALSE),
(20240112, '2024-01-12', 'Friday', 12, 1, 'January', 'Q1', 2024, FALSE),
(20240113, '2024-01-13', 'Saturday', 13, 1, 'January', 'Q1', 2024, TRUE),
(20240114, '2024-01-14', 'Sunday', 14, 1, 'January', 'Q1', 2024, TRUE),
(20240115, '2024-01-15', 'Monday', 15, 1, 'January', 'Q1', 2024, FALSE),
(20240116, '2024-01-16', 'Tuesday', 16, 1, 'January', 'Q1', 2024, FALSE),
(20240117, '2024-01-17', 'Wednesday', 17, 1, 'January', 'Q1', 2024, FALSE),
(20240118, '2024-01-18', 'Thursday', 18, 1, 'January', 'Q1', 2024, FALSE),
(20240119, '2024-01-19', 'Friday', 19, 1, 'January', 'Q1', 2024, FALSE),
(20240120, '2024-01-20', 'Saturday', 20, 1, 'January', 'Q1', 2024, TRUE),
(20240121, '2024-01-21', 'Sunday', 21, 1, 'January', 'Q1', 2024, TRUE),
(20240122, '2024-01-22', 'Monday', 22, 1, 'January', 'Q1', 2024, FALSE),
(20240123, '2024-01-23', 'Tuesday', 23, 1, 'January', 'Q1', 2024, FALSE),
(20240124, '2024-01-24', 'Wednesday', 24, 1, 'January', 'Q1', 2024, FALSE),
(20240125, '2024-01-25', 'Thursday', 25, 1, 'January', 'Q1', 2024, FALSE),
(20240201, '2024-02-01', 'Thursday', 1, 2, 'February', 'Q1', 2024, FALSE),
(20240202, '2024-02-02', 'Friday', 2, 2, 'February', 'Q1', 2024, FALSE),
(20240203, '2024-02-03', 'Saturday', 3, 2, 'February', 'Q1', 2024, TRUE),
(20240204, '2024-02-04', 'Sunday', 4, 2, 'February', 'Q1', 2024, TRUE),
(20240205, '2024-02-05', 'Monday', 5, 2, 'February', 'Q1', 2024, FALSE);

 
-- dim_product: 15 products across 3 categories
 

INSERT INTO dim_product (product_id, product_name, category, subcategory, unit_price) VALUES
('P001', 'Samsung Galaxy S21', 'Electronics', 'Smartphones', 45999.00),
('P002', 'Apple iPhone 13', 'Electronics', 'Smartphones', 69900.00),
('P003', 'Sony WH-1000XM4', 'Electronics', 'Audio', 24990.00),
('P004', 'Dell XPS 15', 'Electronics', 'Laptops', 89990.00),
('P005', 'Apple MacBook Pro', 'Electronics', 'Laptops', 129900.00),
('P006', 'Nike Air Max 270', 'Fashion', 'Footwear', 12995.00),
('P007', 'Adidas Ultraboost', 'Fashion', 'Footwear', 16999.00),
('P008', 'Levis 501 Jeans', 'Fashion', 'Clothing', 3499.00),
('P009', 'Puma Track Jacket', 'Fashion', 'Clothing', 2999.00),
('P010', 'Ray-Ban Aviator', 'Fashion', 'Accessories', 8990.00),
('P011', 'The Great Gatsby', 'Books', 'Fiction', 350.00),
('P012', 'Atomic Habits', 'Books', 'Self-Help', 450.00),
('P013', 'Sapiens', 'Books', 'Non-Fiction', 550.00),
('P014', 'Harry Potter Box Set', 'Books', 'Fiction', 2999.00),
('P015', 'Think and Grow Rich', 'Books', 'Self-Help', 299.00);


-- dim_customer: 12 customers across 4 cities


INSERT INTO dim_customer (customer_id, customer_name, city, state, customer_segment) VALUES
('C001', 'Rahul Sharma', 'Bangalore', 'Karnataka', 'High Value'),
('C002', 'Priya Patel', 'Mumbai', 'Maharashtra', 'High Value'),
('C003', 'Amit Kumar', 'Delhi', 'Delhi', 'Medium Value'),
('C004', 'Sneha Reddy', 'Hyderabad', 'Telangana', 'High Value'),
('C005', 'Vikram Singh', 'Mumbai', 'Maharashtra', 'Medium Value'),
('C006', 'Anita Desai', 'Bangalore', 'Karnataka', 'Low Value'),
('C007', 'Rajesh Gupta', 'Delhi', 'Delhi', 'Medium Value'),
('C008', 'Kavita Rao', 'Hyderabad', 'Telangana', 'Low Value'),
('C009', 'Sanjay Mehta', 'Mumbai', 'Maharashtra', 'High Value'),
('C010', 'Deepa Nair', 'Bangalore', 'Karnataka', 'Medium Value'),
('C011', 'Arjun Kapoor', 'Delhi', 'Delhi', 'Low Value'),
('C012', 'Meera Iyer', 'Hyderabad', 'Telangana', 'Medium Value');


-- fact_sales: 40 sales transactions
-- Varied patterns: higher sales on weekends, varied quantities


INSERT INTO fact_sales (date_key, product_key, customer_key, quantity_sold, unit_price, discount_amount, total_amount) VALUES
-- January sales
(20240101, 1, 1, 1, 45999.00, 0, 45999.00),
(20240102, 3, 2, 2, 24990.00, 2000.00, 47980.00),
(20240103, 6, 3, 1, 12995.00, 0, 12995.00),
(20240104, 8, 4, 3, 3499.00, 500.00, 9997.00),
(20240105, 11, 5, 5, 350.00, 0, 1750.00),
(20240106, 2, 1, 1, 69900.00, 5000.00, 64900.00), -- Weekend
(20240107, 7, 6, 2, 16999.00, 0, 33998.00), -- Weekend
(20240108, 4, 7, 1, 89990.00, 10000.00, 79990.00),
(20240109, 9, 8, 4, 2999.00, 0, 11996.00),
(20240110, 12, 9, 3, 450.00, 0, 1350.00),
(20240111, 10, 10, 1, 8990.00, 0, 8990.00),
(20240112, 15, 11, 10, 299.00, 0, 2990.00),
(20240113, 5, 2, 1, 129900.00, 15000.00, 114900.00), -- Weekend
(20240114, 1, 4, 2, 45999.00, 4000.00, 87998.00), -- Weekend
(20240115, 13, 12, 2, 550.00, 0, 1100.00),
(20240116, 6, 1, 1, 12995.00, 1000.00, 11995.00),
(20240117, 8, 5, 2, 3499.00, 0, 6998.00),
(20240118, 3, 3, 1, 24990.00, 0, 24990.00),
(20240119, 14, 9, 1, 2999.00, 0, 2999.00),
(20240120, 2, 2, 1, 69900.00, 6000.00, 63900.00), -- Weekend
(20240121, 7, 6, 3, 16999.00, 3000.00, 47997.00), -- Weekend
(20240122, 4, 10, 1, 89990.00, 8000.00, 81990.00),
(20240123, 11, 7, 8, 350.00, 0, 2800.00),
(20240124, 9, 11, 5, 2999.00, 500.00, 14495.00),
(20240125, 12, 8, 4, 450.00, 0, 1800.00),

-- February sales
(20240201, 5, 1, 1, 129900.00, 20000.00, 109900.00),
(20240202, 1, 4, 1, 45999.00, 0, 45999.00),
(20240203, 6, 5, 2, 12995.00, 1500.00, 24490.00), -- Weekend
(20240204, 10, 9, 3, 8990.00, 0, 26970.00), -- Weekend
(20240205, 3, 2, 1, 24990.00, 3000.00, 21990.00),
(20240201, 7, 3, 1, 16999.00, 0, 16999.00),
(20240202, 13, 12, 3, 550.00, 0, 1650.00),
(20240203, 8, 6, 4, 3499.00, 700.00, 13296.00), -- Weekend
(20240204, 15, 10, 15, 299.00, 0, 4485.00), -- Weekend
(20240205, 2, 1, 1, 69900.00, 7000.00, 62900.00),
(20240201, 14, 7, 2, 2999.00, 0, 5998.00),
(20240202, 11, 11, 6, 350.00, 0, 2100.00),
(20240203, 9, 8, 3, 2999.00, 0, 8997.00), -- Weekend
(20240204, 4, 4, 1, 89990.00, 12000.00, 77990.00), -- Weekend
(20240205, 12, 9, 5, 450.00, 0, 2250.00);