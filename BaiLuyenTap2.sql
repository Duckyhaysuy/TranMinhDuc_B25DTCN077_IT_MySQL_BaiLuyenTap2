CREATE DATABASE MINI_MART;
USE MINI_MART;

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    phone VARCHAR(15),
    address VARCHAR(255)
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(150),
    category VARCHAR(100),
    price DECIMAL(10,2),
    stock INT
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    status VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);


INSERT INTO customers (full_name, phone, address) VALUES
('Nguyễn Văn A', '0901111111', 'Hà Nội'),
('Trần Thị B', '0902222222', 'Hải Phòng'),
('Nguyễn Văn C', '0903333333', 'Đà Nẵng'),
('Lê Văn D', '0904444444', 'Hà Nội'),
('Phạm Văn E', '0905555555', 'TP.HCM');

INSERT INTO products (product_name, category, price, stock) VALUES
('Coca Cola', 'Nước giải khát', 10000, 50),
('Pepsi', 'Nước giải khát', 12000, 0),
('Trà xanh', 'Nước giải khát', 8000, 100),
('Nước cam', 'Nước giải khát', 20000, 30),
('Bánh mì', 'Thực phẩm', 15000, 40);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2026-04-20', 'Hoàn thành'),
(2, '2026-04-21', 'Đang xử lý'),
(1, '2026-04-25', 'Hoàn thành');

INSERT INTO order_details (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 2, 10000),
(1, 4, 1, 20000),
(2, 5, 3, 15000),
(3, 1, 5, 10000);


SELECT * FROM products
WHERE category = 'Nước giải khát'AND price BETWEEN 10000 AND 50000 AND stock > 0;

SELECT * FROM customers
WHERE full_name LIKE 'Nguyễn%' OR address = 'Hà Nội';

SELECT o.id AS order_id, o.order_date, o.status, c.full_name
FROM orders o
JOIN customers c ON o.customer_id = c.id
ORDER BY o.order_date DESC;

SELECT c.full_name, o.order_date ,p.product_name, od.quantity, od.unit_price
FROM orders o
JOIN customers c ON o.customer_id = c.id
JOIN order_details od ON o.id = od.order_id
JOIN products p ON od.product_id = p.id;

SELECT * FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.id
);