CREATE DATABASE IF NOT EXISTS shop_db;
USE shop_db;

DROP TABLE IF EXISTS products;

CREATE TABLE products (
    pro_id VARCHAR(5) PRIMARY KEY,
    pro_name VARCHAR(150) NOT NULL,
    size VARCHAR(5),
    price DECIMAL(10,2)
);

INSERT INTO products (pro_id, pro_name, size, price)
VALUES
('PO001', 'Áo sơ mi trắng', 'L', 250000),
('PO002', 'Quần Jean xanh', 'M', 450000),
('PO003', 'Áo thun Basic', 'XL', 150000),
('PO004', 'Áo hoodie', NULL, 200000);

UPDATE products
SET price = 400000
WHERE pro_id = 'P02';

UPDATE products
SET price = price * 1.1;

DELETE FROM products
WHERE pro_id = 'P03';

SELECT * FROM products;

SELECT pro_name, size FROM products;

SELECT * FROM products
WHERE price > 300000;