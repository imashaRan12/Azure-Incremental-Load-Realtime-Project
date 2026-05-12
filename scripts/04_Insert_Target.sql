  INSERT INTO customers_dim (customer_id, first_name, last_name, email, phone, address) VALUES
(1, 'James', 'Smith', 'james.smith@email.com', '555-0101', '123 Maple St, Springfield'),
(2, 'Maria', 'Garcia', 'm.garcia@provider.net', '555-0102', '456 Oak Ave, Rivertown'),
(3, 'Robert', 'Johnson', 'rob.j@webmail.com', '555-0103', '789 Pine Rd, Lakeshore'),
(4, 'Linda', 'Williams', 'linda.w@service.com', '555-0104', '321 Elm St, Hilltop'),
(5, 'Michael', 'Brown', 'mbrown@domain.org', '555-0105', '654 Birch Ln, Valleyview'),
(6, 'Elizabeth', 'Jones', 'eliz.jones@email.com', '555-0106', '987 Cedar Dr, Bayside'),
(7, 'David', 'Miller', 'd.miller@provider.net', '555-0107', '159 Walnut St, Greentown'),
(8, 'Barbara', 'Davis', 'bdavis@webmail.com', '555-0108', '753 Chestnut Ave, Oldtown'),
(9, 'William', 'Rodriguez', 'will.rod@service.com', '555-0109', '852 Poplar Ct, Newcity'),
(10, 'Susan', 'Martinez', 's.martinez@domain.org', '555-0110', '456 Willow Way, Sunnyside');

INSERT INTO products_dim (product_id, product_name, price, stock_quantity) VALUES
(101, 'Wireless Mouse', 25.99, 50),
(102, 'Mechanical Keyboard', 89.50, 30),
(103, '27-inch Monitor', 249.99, 15),
(104, 'USB-C Hub', 45.00, 100),
(105, 'Noise Cancelling Headphones', 199.00, 20),
(106, 'Webcam 1080p', 65.00, 45),
(107, 'Laptop Stand', 35.00, 60),
(108, 'External SSD 1TB', 120.00, 25),
(109, 'Gaming Chair', 350.00, 10),
(110, 'Desk Lamp LED', 29.99, 80);

INSERT INTO orders_dim (order_id, customer_id, product_id, quantity, order_date) VALUES
(5001, 1, 101, 2, '2023-10-01 10:30:00'),
(5002, 2, 103, 1, '2023-10-01 14:15:00'),
(5003, 3, 105, 1, '2023-10-02 09:45:00'),
(5004, 1, 104, 3, '2023-10-03 11:00:00'),
(5005, 4, 110, 2, '2023-10-04 16:20:00'),
(5006, 5, 102, 1, '2023-10-05 13:05:00'),
(5007, 6, 108, 2, '2023-10-06 10:10:00'),
(5008, 7, 107, 1, '2023-10-07 15:40:00'),
(5009, 8, 101, 1, '2023-10-08 12:00:00'),
(5010, 9, 109, 1, '2023-10-09 17:30:00'),
(5011, 10, 106, 1, '2023-10-10 08:50:00'),
(5012, 2, 104, 1, '2023-10-11 11:25:00'),
(5013, 3, 103, 1, '2023-10-12 14:00:00'),
(5014, 5, 110, 1, '2023-10-13 09:15:00'),
(5015, 1, 108, 1, '2023-10-14 16:45:00');