use pr1;

create table customers(
     customers_id INT AUTO_INCREMENT PRIMARY KEY,
     name VARCHAR(50) NOT NULL,
     email VARCHAR(50),
     address VARCHAR(100));

insert into customers (name,email,address)values("krinal","krinal@gmail.com","surat"),("heer","heer@gmail.com","rajkot"),("harsh","harsh@gmail.com","vadodara"),("preeti","preeti@gmail.com","amdavad"),("vanshika","vanshika@gmail.com","mumbai");

 select* from  customers;

update customers set address="gandhinagar" where customers_id=5;

DELETE FROM customers WHERE customers_id=4;

select * from customers where name="harsh";

-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

--OUTPUT

--mysql> use pr1;
--Database changed
--mysql> create table customers(
--    ->      customers_id INT AUTO_INCREMENT PRIMARY KEY,
--  ->      name VARCHAR(50) NOT NULL,
--    ->      email VARCHAR(50),
--  ->      address VARCHAR(100));
--Query OK, 0 rows affected (0.07 sec)

--mysql> insert into customers (name,email,address)values("krinal","krinal@gmail.com","surat"),("heer","heer@gmail.com","rajkot"),("harsh","harsh@gmail.com","vadodara"),("preeti","preeti@gmail.com","amdavad"),("vanshika","vanshika@gmail.com","mumbai");
--Query OK, 5 rows affected (0.04 sec)
--Records: 5  Duplicates: 0  Warnings: 0

--mysql> select* from  customers;
--+--------------+----------+--------------------+----------+
--| customers_id | name     | email              | address  |
--+--------------+----------+--------------------+----------+
--|            1 | krinal   | krinal@gmail.com   | surat    |
--|            2 | heer     | heer@gmail.com     | rajkot   |
--|            3 | harsh    | harsh@gmail.com    | vadodara |
--|            4 | preeti   | preeti@gmail.com   | amdavad  |
--|            5 | vanshika | vanshika@gmail.com | mumbai   |
--+--------------+----------+--------------------+----------+
--5 rows in set (0.03 sec)

--mysql> update customers set address="gandhinagar" where customers_id=5;
--Query OK, 1 row affected (0.03 sec)
--Rows matched: 1  Changed: 1  Warnings: 0

--mysql> DELETE FROM customers WHERE customers_id=4;
--Query OK, 1 row affected (0.01 sec)

--mysql> select * from customers where name="harsh";
--+--------------+-------+-----------------+----------+
--| customers_id | name  | email           | address  |
--+--------------+-------+-----------------+----------+
--|            3 | harsh | harsh@gmail.com | vadodara |
--+--------------+-------+-----------------+----------+
--1 row in set (0.03 sec)--


================================================================================================================================================================================================================================================================

CREATE TABLE orders (
     order_id INT AUTO_INCREMENT PRIMARY KEY,
     customers_id INT,
     order_date DATE,
     total_amount DECIMAL(10, 2),
     FOREIGN KEY (customers_id) REFERENCES customers(customers_id) ON DELETE CASCADE);

INSERT INTO orders (customers_id, order_date, total_amount)VALUES
     (1, '2026-08-01', 1500.50),
     (2, '2026-08-02', 499.00),
     (1, '2026-08-03', 2500.75),
     (3, '2026-08-04', 120.00),
     (5, '2026-08-05', 300.00);

select * from orders where customers_id=1;

update orders set total_amount=500 where customers_id=2;

delete from orders where customers_id=3;

SELECT * FROM orders WHERE order_date >= CURRENT_DATE - INTERVAL 30 DAY;

SELECT 
    MAX(total_amount) AS highest_order_amount,
    MIN(total_amount) AS lowest_order_amount,
    ROUND(AVG(total_amount), 2) AS average_order_amount
FROM orders;

----------------------------------------------------------------------------------------------------

--OUTPUT

--mysql> CREATE TABLE orders (
--   ->      order_id INT AUTO_INCREMENT PRIMARY KEY,
--    ->      customers_id INT,
--    ->      order_date DATE,
--    ->      total_amount DECIMAL(10, 2),
--    ->      FOREIGN KEY (customers_id) REFERENCES customers(customers_id) ON DELETE CASCADE);
--Query OK, 0 rows affected (0.12 sec)

--mysql> INSERT INTO orders (customers_id, order_date, total_amount)VALUES
--    ->      (1, '2026-08-01', 1500.50),
--    ->      (2, '2026-08-02', 499.00),
--    ->      (1, '2026-08-03', 2500.75),
--    ->      (3, '2026-08-04', 120.00),
--    ->      (5, '2026-08-05', 300.00);
--Query OK, 5 rows affected (0.03 sec)
--Records: 5  Duplicates: 0  Warnings: 0

--mysql> select * from orders where customers_id=1;
--+----------+--------------+------------+--------------+
--| order_id | customers_id | order_date | total_amount |
--+----------+--------------+------------+--------------+
--|        1 |            1 | 2026-08-01 |      1500.50 |
--|        3 |            1 | 2026-08-03 |      2500.75 |
--+----------+--------------+------------+--------------+
--2 rows in set (0.03 sec)

--mysql> update orders set total_amount=500 where customers_id=2;
--Query OK, 1 row affected (0.03 sec)
--Rows matched: 1  Changed: 1  Warnings: 0

--mysql> delete from orders where customers_id=3;
--Query OK, 1 row affected (0.01 sec)

--mysql> SELECT * FROM orders WHERE order_date >= CURRENT_DATE - INTERVAL 30 DAY;
--+----------+--------------+------------+--------------+
--| order_id | customers_id | order_date | total_amount |
--+----------+--------------+------------+--------------+
--|        1 |            1 | 2026-08-01 |      1500.50 |
--|        2 |            2 | 2026-08-02 |       500.00 |
--|        3 |            1 | 2026-08-03 |      2500.75 |
--|        5 |            5 | 2026-08-05 |       300.00 |
--+----------+--------------+------------+--------------+
--4 rows in set (0.03 sec)

--mysql> SELECT
--    ->     MAX(total_amount) AS highest_order_amount,
--    ->     MIN(total_amount) AS lowest_order_amount,
--    ->     ROUND(AVG(total_amount), 2) AS average_order_amount
--    -> FROM orders;
--+----------------------+---------------------+----------------------+
--| highest_order_amount | lowest_order_amount | average_order_amount |
--+----------------------+---------------------+----------------------+
--|              2500.75 |              300.00 |              1200.31 |
--+----------------------+---------------------+----------------------+
--1 row in set (0.03 sec)



============================================================================================================================================================================================================================================================


create table products(
     product_id INT AUTO_INCREMENT PRIMARY KEY,
     product_name VARCHAR(50),
     price DECIMAL(10,2),
     stock INT);

INSERT INTO products (product_name, price, stock) VALUES
     ('Wireless Mouse', 499.00, 50),
     ('Bluetooth Headphone', 1299.50, 30),
     ('Mechanical Keyboard', 2499.00, 20),
     ('USB-C Hub', 899.00, 45),
     ('Smart Watch', 3500.00, 15);

SELECT * FROM products ORDER BY price DESC;

update products set price=2500 where product_name="Mechanical Keyboard";

SELECT * FROM products WHERE price BETWEEN 500 AND 2000;

SELECT * FROM products WHERE price = (SELECT MAX(price) FROM products);

SELECT * FROM products WHERE price = (SELECT MIN(price) FROM products);

-------------------------------------------------------------------------------------

--OUTPUT

--mysql> create table products(
--    ->      product_id INT AUTO_INCREMENT PRIMARY KEY,
--    ->      product_name VARCHAR(50),
--    ->      price DECIMAL(10,2),
--    ->      stock INT);
--Query OK, 0 rows affected (0.06 sec)

--mysql> INSERT INTO products (product_name, price, stock) VALUES
--    ->      ('Wireless Mouse', 499.00, 50),
--    ->      ('Bluetooth Headphone', 1299.50, 30),
--    ->      ('Mechanical Keyboard', 2499.00, 20),
--    ->      ('USB-C Hub', 899.00, 45),
--    ->      ('Smart Watch', 3500.00, 15);
--Query OK, 5 rows affected (0.04 sec)
--Records: 5  Duplicates: 0  Warnings: 0

--mysql> SELECT * FROM products ORDER BY price DESC;
--+------------+---------------------+---------+-------+
--| product_id | product_name        | price   | stock |
--+------------+---------------------+---------+-------+
--|          5 | Smart Watch         | 3500.00 |    15 |
--|          3 | Mechanical Keyboard | 2499.00 |    20 |
--|          2 | Bluetooth Headphone | 1299.50 |    30 |
--|          4 | USB-C Hub           |  899.00 |    45 |
--|          1 | Wireless Mouse      |  499.00 |    50 |
--+------------+---------------------+---------+-------+
--5 rows in set (0.00 sec)

--mysql> update products set price=2500 where product_name="Mechanical Keyboard";
--Query OK, 1 row affected (0.03 sec)
--Rows matched: 1  Changed: 1  Warnings: 0

--mysql> SELECT * FROM products WHERE price BETWEEN 500 AND 2000;
--+------------+---------------------+---------+-------+
--| product_id | product_name        | price   | stock |
--+------------+---------------------+---------+-------+
--|          2 | Bluetooth Headphone | 1299.50 |    30 |
--|          4 | USB-C Hub           |  899.00 |    45 |
--+------------+---------------------+---------+-------+
--2 rows in set (0.03 sec)

--mysql> SELECT * FROM products WHERE price = (SELECT MAX(price) FROM products);
--+------------+--------------+---------+-------+
--| product_id | product_name | price   | stock |
--+------------+--------------+---------+-------+
--|          5 | Smart Watch  | 3500.00 |    15 |
--+------------+--------------+---------+-------+
--1 row in set (0.03 sec)

--mysql> SELECT * FROM products WHERE price = (SELECT MIN(price) FROM products);
--+------------+----------------+--------+-------+
--| product_id | product_name   | price  | stock |
--+------------+----------------+--------+-------+
--|          1 | Wireless Mouse | 499.00 |    50 |
--+------------+----------------+--------+-------+
--1 row in set (0.00 sec)


========================================================================================================================================================================================================================================================


create table order_details(
    orderdetail_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    sub_total INT,
    FOREIGN KEY (order_id)REFERENCES orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id)REFERENCES products(product_id)ON DELETE CASCADE);

delete from products where product_id=4;

INSERT INTO orders (customers_id, order_date, total_amount)VALUES(5, '2026-08-05', 300.00);

INSERT INTO order_details (order_id, product_id, quantity, sub_total)VALUES
    (1, 1, 2, 998),
    (1, 5, 1, 3500),
    (2, 2, 1, 1300),
    (3, 3, 1, 2500),
    (5, 1, 1, 499);

SELECT * FROM order_details WHERE order_id = 1;

SELECT SUM(sub_total) AS total_revenue FROM order_details;

SELECT product_id, SUM(quantity) AS total_quantity_sold 
    FROM order_details
    GROUP BY product_id
    ORDER BY total_quantity_sold DESC
    LIMIT 3;

SELECT COUNT(*) AS times_sold 
FROM order_details
WHERE product_id = 1;

-------------------------------------------------------------------------------------------------------

--OUTPUT

--mysql> create table order_details(
--    ->     orderdetail_id INT AUTO_INCREMENT PRIMARY KEY,
--    ->     order_id INT,
--    ->     product_id INT,
--    ->     quantity INT,
--    ->     sub_total INT,
--    ->     FOREIGN KEY (order_id)REFERENCES orders(order_id) ON DELETE CASCADE,
--    ->     FOREIGN KEY (product_id)REFERENCES products(product_id)ON DELETE CASCADE);
--Query OK, 0 rows affected (0.13 sec)

--mysql> delete from products where product_id=4;
--Query OK, 1 row affected (0.04 sec)

--mysql> INSERT INTO orders (customers_id, order_date, total_amount)VALUES(5, '2026-08-05', 300.00);
--Query OK, 1 row affected (0.02 sec)

--mysql> INSERT INTO order_details (order_id, product_id, quantity, sub_total)VALUES
--    ->     (1, 1, 2, 998),
--    ->     (1, 5, 1, 3500),
--    ->     (2, 2, 1, 1300),
--    ->     (3, 3, 1, 2500),
--    ->     (5, 1, 1, 499);
--Query OK, 5 rows affected (0.03 sec)
--Records: 5  Duplicates: 0  Warnings: 0

--mysql> SELECT * FROM order_details WHERE order_id = 1;
--+----------------+----------+------------+----------+-----------+
--| orderdetail_id | order_id | product_id | quantity | sub_total |
--+----------------+----------+------------+----------+-----------+
--|              1 |        1 |          1 |        2 |       998 |
--|              2 |        1 |          5 |        1 |      3500 |
--+----------------+----------+------------+----------+-----------+
--2 rows in set (0.00 sec)

--mysql> SELECT SUM(sub_total) AS total_revenue FROM order_details;
--+---------------+
--| total_revenue |
--+---------------+
--|          8797 |
--+---------------+
--1 row in set (0.00 sec)

--mysql> SELECT product_id, SUM(quantity) AS total_quantity_sold
--    ->     FROM order_details
--    ->     GROUP BY product_id
--    ->     ORDER BY total_quantity_sold DESC
--    ->     LIMIT 3;
--+------------+---------------------+
--| product_id | total_quantity_sold |
--+------------+---------------------+
--|          1 |                   3 |
--|          2 |                   1 |
--|          3 |                   1 |
--+------------+---------------------+
--3 rows in set (0.00 sec)

--mysql> SELECT COUNT(*) AS times_sold
--    -> FROM order_details
--    -> WHERE product_id = 1;
--+------------+
--| times_sold |
--+------------+
--|          2 |
--+------------+
--1 row in set (0.03 sec)