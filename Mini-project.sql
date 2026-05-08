CREATE DATABASE Sales_Management_System;
USE Sales_Management_System;

CREATE TABLE customers(
	cus_id VARCHAR(20) PRIMARY KEY,
    cus_name VARCHAR(200) NOT NULL,
    email VARCHAR(50) NOT NULL UNIQUE,
    gender INT DEFAULT 1,
    dob DATE
);

CREATE TABLE category(
	cat_id VARCHAR(20) PRIMARY KEY,
    cat_name VARCHAR(200) NOT NULL
);

CREATE TABLE products(
	pro_id VARCHAR(20) PRIMARY KEY,
    pro_name VARCHAR(100) NOT NULL,
    pro_price DECIMAL(14,2) NOT NULL CHECK(pro_price >= 0),
    cat_id VARCHAR(20) NOT NULL,
    CONSTRAINT FOREIGN KEY (cat_id) REFERENCES category (cat_id)
);

CREATE TABLE orders(
	order_id VARCHAR(20) PRIMARY KEY,
    cus_id VARCHAR(20) NOT NULL,
    order_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT FOREIGN KEY (cus_id) REFERENCES customers(cus_id)
);
CREATE TABLE order_detail(
	order_id VARCHAR(20) ,
    pro_id VARCHAR(20) ,
    quantity INT NOT NULL CHECK(quantity >= 0),
    order_price  DECIMAL(14,2) NOT NULL CHECK(order_price >= 0),
    PRIMARY KEY(order_id,pro_id),
    CONSTRAINT FOREIGN KEY (order_id) REFERENCES   orders(order_id),
	CONSTRAINT FOREIGN KEY (pro_id)   REFERENCEs   products(pro_id)
);


INSERT INTO customers
VALUES ('KH001','Nguyen Van Minh','nguyenvanminh@gmail.com',1,'2000-5-25'),
	   ('KH002','Nguyen Thi Ha','nguyenthiha@gmail.com',0,'2004-7-28'),
       ('KH003','Doan Thi Yen','doanthiyen@gmail.com',0,'2002-9-12'),
       ('KH004','Nguyen Ba Hoang','nguyenbahoang@gmail.com',1,'2000-4-30'),
       ('KH005','Nguyen Van Tu','nguyenvantu@gmail.com',1,'2000-8-19');

INSERT INTO category
VALUES ('DM01','Quan ao'),
	   ('DM02','Dien tu'),
       ('DM03','Noi that'),
       ('DM04','Thuc pham'),
       ('DM05','My pham');

INSERT INTO products
VALUES ('SP001','Ao so mi',100000,'DM01'),
	   ('SP002','Ban phim',200000,'DM02'),
       ('SP003','Mi goi',30000,'DM04'),
       ('SP004','Tu quan ao',200000000,'DM03'),
       ('SP005','Kem chong nang',300000,'DM05');

INSERT INTO orders
VALUES ('DH01','KH001','2026-3-5 14:30:10'),
	   ('DH02','KH003','2026-8-13 17:29:20'),
       ('DH03','KH002','2026-5-28 12:35:10'),
       ('DH04','KH004','2026-2-19 16:26:10'),
       ('DH05','KH005','2026-10-10 15:10:10');
       
INSERT INTO order_detail
VALUES ('DH01','SP002',2,400000),
	   ('DH02','SP005',3,900000),
       ('DH03','SP001',2,200000),
       ('DH04','SP003',4,120000),
       ('DH05','SP004',1,200000000);
       
UPDATE products
SET pro_price = 15000
WHERE pro_name = 'Mi goi';

UPDATE customers
SET email = 'ngvtu@gmail.com'
WHERE cus_id = 'KH005';

DELETE FROM order_detail WHERE order_id = 'DH04';

SELECT cus_name as 'Ten khach hang',email as 'Email',
CASE 
	WHEN gender = 1  THEN 'Nam'
    WHEN gender = 0  THEN 'Nu'
    END as 'Gioi tinh'
FROM customers;

SELECT cus_name,YEAR(NOW()) - YEAR(dob) as Age 
FROM customers
ORDER BY age ASC 
LIMIT 3;
 
SELECT orders.order_id,customers.cus_name 
FROM customers
INNER JOIN orders
ON customers.cus_id = orders.cus_id;

SELECT cat_name,COUNT(pro_id) 
FROM category
INNER JOIN products
ON category.cat_id = products.cat_id
GROUP BY cat_id
HAVING COUNT(pro_id) >= 2;

SELECT * 
FROM products
WHERE pro_price > (SELECT AVG(pro_price) FROM products);

select * from orders o join customers c on o.cus_id = c.cus_id;

select * from  customers  
where cus_id not in 
(select  o.cus_id from orders o join customers c on o.cus_id = c.cus_id);


select c.cat_name, c.cat_id, sum(o.quantity * o.order_price) as cat_revenue from category c  join products p  on c.cat_id = p.cat_id join order_detail o on p.pro_id = o.pro_id
group by c.cat_id 
having cat_revenue > (select avg(quantity * order_price) as revenue from order_detail)* 1.2;

SELECT *
FROM products as p1
WHERE pro_price = (
	SELECT MAX(pro_price)
    FROM products p2
    WHERE p1.cat_id = p2.cat_id
);

SELECT cus_name
FROM customers
WHERE cus_id IN (

	SELECT cus_id
    FROM orders
    WHERE order_id IN (
    
		SELECT order_id
        FROM order_detail
        WHERE pro_id IN (
        
			SELECT pro_id
            FROM products
            WHERE cat_id IN (
            
				SELECT cat_id
                FROM category
                WHERE cat_name = 'Dien tu'
            )
        )
    )
);


		






