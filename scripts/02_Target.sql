DROP TABLE IF EXISTS customers_dim;
CREATE TABLE customers_dim (
    customer_id INT PRIMARY KEY,
    first_name NVARCHAR(50),
    last_name NVARCHAR(50),
    email NVARCHAR(100) UNIQUE,
    phone NVARCHAR(15),
    address NVARCHAR(255)
);

DROP TABLE IF EXISTS products_dim;
CREATE TABLE products_dim (
    product_id INT PRIMARY KEY,
    product_name NVARCHAR(100),
    price DECIMAL(10, 2),
    stock_quantity INT
);

DROP TABLE IF EXISTS orders_dim;
CREATE TABLE orders_dim (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATETIME NOT NULL DEFAULT GETDATE(),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);