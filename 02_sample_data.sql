USE sales_management;

INSERT INTO customers (full_name, email, city, created_at) VALUES
('Aarav Sharma','aarav@example.com','Pune','2025-01-10'),
('Diya Patel','diya@example.com','Mumbai','2025-01-15'),
('Kabir Mehta','kabir@example.com','Pimpri','2025-02-01'),
('Ananya Iyer','ananya@example.com','Bengaluru','2025-02-12'),
('Rohan Kulkarni','rohan@example.com','Pune','2025-03-05'),
('Meera Joshi','meera@example.com','Nashik','2025-03-18'),
('Ishaan Verma','ishaan@example.com','Mumbai','2025-04-02'),
('Sara Khan','sara@example.com','Hyderabad','2025-04-20');

INSERT INTO categories (category_name) VALUES
('Electronics'),('Accessories'),('Home Appliances'),('Stationery');

INSERT INTO products (product_name, category_id, unit_price, stock_quantity) VALUES
('Wireless Mouse',2,699.00,45),
('Mechanical Keyboard',2,2499.00,18),
('USB-C Hub',2,1599.00,7),
('Bluetooth Speaker',1,2999.00,22),
('Smart Watch',1,4999.00,12),
('Mixer Grinder',3,3499.00,9),
('Desk Lamp',4,899.00,30),
('Laptop',1,58999.00,5),
('Notebook Set',4,249.00,100),
('Webcam',1,2199.00,14);

INSERT INTO orders (customer_id, order_date, order_status) VALUES
(1,'2025-05-01','DELIVERED'),
(2,'2025-05-03','DELIVERED'),
(1,'2025-05-10','SHIPPED'),
(3,'2025-05-12','PROCESSING'),
(4,'2025-06-02','DELIVERED'),
(5,'2025-06-08','CANCELLED'),
(6,'2025-06-15','DELIVERED'),
(2,'2025-07-01','PLACED'),
(7,'2025-07-04','DELIVERED'),
(3,'2025-07-11','SHIPPED');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1,1,2,699.00),(1,3,1,1599.00),
(2,4,1,2999.00),(2,9,2,249.00),
(3,2,1,2499.00),(3,1,1,699.00),
(4,5,1,4999.00),(4,10,1,2199.00),
(5,6,1,3499.00),(5,7,2,899.00),
(6,3,1,1599.00),
(7,9,4,249.00),(7,7,1,899.00),
(8,8,1,58999.00),
(9,10,2,2199.00),(9,4,1,2999.00),
(10,2,1,2499.00),(10,3,1,1599.00);

INSERT INTO payments (order_id, payment_date, amount, payment_method, payment_status) VALUES
(1,'2025-05-01',2997.00,'UPI','SUCCESS'),
(2,'2025-05-03',3497.00,'CARD','SUCCESS'),
(3,'2025-05-10',3198.00,'UPI','SUCCESS'),
(4,'2025-05-12',7198.00,'NET_BANKING','PENDING'),
(5,'2025-06-02',5297.00,'CARD','SUCCESS'),
(6,'2025-06-08',1599.00,'UPI','REFUNDED'),
(7,'2025-06-15',1895.00,'CASH','SUCCESS'),
(8,'2025-07-01',58999.00,'CARD','PENDING'),
(9,'2025-07-04',7397.00,'UPI','SUCCESS'),
(10,'2025-07-11',4098.00,'NET_BANKING','SUCCESS');
