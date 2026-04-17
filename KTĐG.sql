CREATE DATABASE ShopManager;
USE ShopManager;

CREATE TABLE Categories(
	category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE Products(
	products_id INT PRIMARY KEY AUTO_INCREMENT,
    products_name VARCHAR(100) NOT NULL,
	price DECIMAL(18,2),
	stock INT,
	category_id INT,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

INSERT INTO Categories (category_name)
VALUES 	('Điện tử'),
		('Thời trang');
        
INSERT INTO Products(products_name,price,stock,category_id)
VALUES 	('iPhone 15',25000000, 10, 1),
		('Samsung S23', 20000000, 5, 1),
        ('Áo sơ mi nam', 500000, 50, 2),
        ('Giày thể thao', 1200000, 20, 2);

UPDATE 	Products
SET price = 26000000
WHERE products_id = 1;

UPDATE 	Products
SET stock = stock + 10;

DELETE FROM products
WHERE product_id = 4;

DELETE FROM products
WHERE price < 1000000;

SELECT * FROM products;

SELECT * FROM products
WHERE stock > 15;

