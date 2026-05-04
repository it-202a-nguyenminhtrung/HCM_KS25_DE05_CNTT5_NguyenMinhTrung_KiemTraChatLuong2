-- Phần 2: ĐỊNH NGHĨA DỮ LIỆU - DDL
CREATE DATABASE SalesManagement_db;
USE SalesManagement_db;

CREATE TABLE Products (
	id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    manufacturer VARCHAR(100) NOT NULL, -- Manufacturer là hãng sản xuất
    price DECIMAL(10,2) NOT NULL,
    inventory_quantity tinyint NOT NULL
);

CREATE TABLE Customers (
	id INT AUTO_INCREMENT PRIMARY KEY,
    fullname VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(15) UNIQUE,
    address VARCHAR(255) NOT NULL,
    product_id INT,
    FOREIGN KEY (product_id) REFERENCES Products (id)
);

CREATE TABLE Orders (
	id VARCHAR(7) PRIMARY KEY,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_price DECIMAL(10,2) NOT NULL,
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES Customers (id)
);

CREATE TABLE Order_Detail (
	purchase_quantity TINYINT NOT NULL,
    price_at_that_time DECIMAL(10,2),
    order_id VARCHAR(7),
    FOREIGN KEY (order_id) REFERENCES Orders (id)
);

ALTER TABLE Orders
ADD note TEXT;

DROP TABLE Order_Detail;
DROP TABLE Orders;

-- Phần 3: Thao tác dữ liệu - DML
INSERT INTO Products (name, manufacturer, price, inventory_quantity) VALUES ('LapTop', 'ASUS', 27000000, 20),
('PC', 'LG', 40000000, 39), ('Iphone 12 Pro', 'Apple', 9000000, 69), ('TV', 'Samsung', 32000000, 30), 
('MacBook Air M2', 'Apple', 39000000, 52), ('LapTop Cu', 'ASUS', 15000000, 20);
INSERT INTO Customers (fullname, email, phone, address, product_id) VALUES ('Nguyen Van A', 'nva@gmail.com', '0987654321', 'Lam Dong', 1),
('Nguyen Van B', 'nvb@gmail.com', '0997654321', 'TPHCM', 2), ('Nguyen Van C', 'nvc@gmail.com', '0977654321', 'Ha Noi', 3),
('Nguyen Van D', 'nvd@gmail.com', '0967654321', 'Dong Nai', 4), ('Nguyen Van E', 'nve@gmail.com', '0957654321', 'Da Nang', 5),
('Tran Thi B', 'ttb@gmail.com', NULL, 'Can Tho', 3);
INSERT INTO Orders (id, order_date, total_price, customer_id) VALUES ('DH001', '2025-10-19 10:20:00', 27000000, 1), 
('DH002','2026-03-24 10:30:00', 40000000, 2), ('DH003','2023-1-30 9:50:00', 9000000, 3), ('DH004','2015-10-19 10:20:00', 32000000, 4), 
('DH005','2026-04-01 15:20:00', 27000000, 5);
INSERT INTO Order_Detail (purchase_quantity, price_at_that_time, order_id) VALUES (2, 27000000, 'DH001'), (3, 40000000, 'DH002'), 
(5, 9000000, 'DH003'), (1, 32000000, 'DH004'), (2, 39000000, 'DH005');

-- Tắt safe mode của SQL để thực thi update
SET SQL_SAFE_UPDATES = 0;
UPDATE Products
SET price = price * 1.1
WHERE manufacturer = 'Apple';
-- Bật safe mode của SQL khi thực thi xong
SET SQL_SAFE_UPDATES = 1;

DELETE FROM Customers
WHERE phone IS NULL;

-- Phần 4: TRUY VẤN DỮ LIỆU - SELECT
SELECT * FROM Products
WHERE price >= 10000000 AND price <= 20000000;

SELECT * FROM Orders
WHERE id = 'DH001'; 

SELECT o.id, o.order_date
FROM Orders o
JOIN Customers c ON o.customer_id = c.id
WHERE c.address = 'TPHCM';