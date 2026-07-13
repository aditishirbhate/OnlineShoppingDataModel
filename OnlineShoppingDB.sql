CREATE DATABASE OnlineShoppingDB;

USE OnlineShoppingDB;

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(15),
    address VARCHAR(255)
);

CREATE TABLE Product (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    stock INT,
    category VARCHAR(50)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id)
    REFERENCES Customer(customer_id)
);

CREATE TABLE Order_Items (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id),
    FOREIGN KEY (product_id)
    REFERENCES Product(product_id)
);

SHOW TABLES;

INSERT INTO Customer (name, email, phone, address) VALUES
('Aditi Shirbhate', 'aditi@gmail.com', '9876543210', 'Nagpur'),
('Rahul Sharma', 'rahul@gmail.com', '9876543211', 'Pune'),
('Sneha Patil', 'sneha@gmail.com', '9876543212', 'Mumbai'),
('Aman Verma', 'aman@gmail.com', '9876543213', 'Delhi'),
('Priya Singh', 'priya@gmail.com', '9876543214', 'Hyderabad');

SELECT * FROM Customer;


INSERT INTO Product (product_name, price, stock, category) VALUES
('Laptop', 55000.00, 20, 'Electronics'),
('Smartphone', 25000.00, 50, 'Electronics'),
('Headphones', 2000.00, 100, 'Accessories'),
('Keyboard', 1500.00, 80, 'Accessories'),
('Mouse', 800.00, 120, 'Accessories');

select * from Product;

INSERT INTO Orders (customer_id, order_date, total_amount) VALUES
(1, '2026-07-01', 57000.00),
(2, '2026-07-02', 25000.00),
(3, '2026-07-03', 4000.00),
(4, '2026-07-04', 15800.00),
(5, '2026-07-05', 55000.00);

SELECT * FROM Orders;

INSERT INTO Order_Items (order_id, product_id, quantity, price) VALUES
(1, 1, 1, 55000.00),
(1, 3, 1, 2000.00),
(2, 2, 1, 25000.00),
(3, 3, 2, 4000.00),
(4, 4, 10, 15000.00),
(4, 5, 1, 800.00),
(5, 1, 1, 55000.00);

SELECT * FROM Order_Items;