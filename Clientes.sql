CREATE TABLE customers (
    customer_id INT,
    customer_name VARCHAR(100),
    state VARCHAR(2)
);

CREATE TABLE orders (
    order_id INT,
    order_date DATE,
    customer_id INT
);

CREATE TABLE order_items (
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2)
);
INSERT INTO customers VALUES
(1,'Ana Silva','SP'),
(2,'Bruno Costa','RJ'),
(3,'Carla Mendes','MG'),
(4,'Daniel Rocha','SP'),
(5,'Elisa Pacheco','PR'),
(6,'Felipe Nunes','SC'),
(7,'Gabriela Torres','RS'),
(8,'Henrique Lima','BA'),
(9,'Isabela Fonseca','SP'),
(10,'João Martins','RJ');

INSERT INTO orders VALUES
(1001,'2017-01-15',1),
(1002,'2017-02-20',2),
(1003,'2017-03-05',1),
(1004,'2017-04-18',3),
(1005,'2017-05-22',4),
(1006,'2017-06-10',2),
(1007,'2017-07-30',5),
(1008,'2017-08-14',1),
(1009,'2017-09-02',6),
(1010,'2017-10-11',7),
(1011,'2017-11-25',8),
(1012,'2017-12-03',9),
(1013,'2018-01-09',10),
(1014,'2018-02-14',1),
(1015,'2018-03-19',2),
(1016,'2018-04-23',3);

INSERT INTO order_items VALUES
(1001,101,2,120.00),
(1001,102,1,250.00),
(1002,103,3,90.00),
(1003,101,1,120.00),
(1003,104,2,300.00),
(1004,105,1,450.00),
(1005,102,2,250.00),
(1006,103,4,90.00),
(1007,106,1,800.00),
(1008,101,3,120.00),
(1009,104,1,300.00),
(1010,105,2,450.00),
(1011,102,1,250.00),
(1012,103,2,90.00),
(1013,106,1,800.00),
(1014,101,2,120.00),
(1015,104,1,300.00),
(1016,105,1,450.00);

SELECT * FROM customers;
SELECT * FROM orders;
SELECT * FROM order_items;

SELECT
    order_id,
    quantity,
    price,
    quantity * price AS revenue
FROM order_items;

SELECT
    SUM(quantity * price) AS total_revenue
FROM order_items;

SELECT
    o.order_id,
    c.customer_name,
    o.order_date
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id;

SELECT
    c.customer_name,
    o.order_id,
    oi.quantity,
    oi.price,
    oi.quantity * oi.price AS revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id;

SELECT
    c.customer_name,
    SUM(oi.quantity * oi.price) AS total_spent
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_name
ORDER BY total_spent DESC;

SELECT
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_name;

SELECT
    SUM(oi.quantity * oi.price) / COUNT(DISTINCT o.order_id) AS avg_ticket
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id;

SELECT
    EXTRACT(YEAR FROM o.order_date) AS year,
    SUM(oi.quantity * oi.price) AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY year
ORDER BY year;













































