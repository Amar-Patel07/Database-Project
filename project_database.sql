CREATE DATABASE luxury_watch_store;
USE luxury_watch_store;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15),
    city VARCHAR(50),
    registration_date DATE NOT NULL
);


CREATE TABLE Brands (
    brand_id INT AUTO_INCREMENT PRIMARY KEY,
    brand_name VARCHAR(100) NOT NULL UNIQUE,
    brand_segment VARCHAR(30) NOT NULL,
    country VARCHAR(50),
    established_year YEAR
);

CREATE TABLE Watches (
    watch_id INT PRIMARY KEY,
    watch_name VARCHAR(100) NOT NULL,
    brand_id INT NOT NULL,
    model_number VARCHAR(50) UNIQUE,
    movement_type VARCHAR(30),
    price DECIMAL(12,2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    FOREIGN KEY (brand_id) REFERENCES Brands(brand_id),
    CHECK (price > 0),
    CHECK (stock_quantity >= 0)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    order_status VARCHAR(30) NOT NULL DEFAULT 'Pending',
    total_amount DECIMAL(12,2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    CHECK (total_amount > 0)
);

CREATE TABLE Order_Items (
    order_item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    watch_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(12,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (watch_id) REFERENCES Watches(watch_id),
    CHECK (quantity > 0),
    CHECK (unit_price > 0)
);

CREATE TABLE payments (
    payment_id     INT AUTO_INCREMENT PRIMARY KEY,
    order_id       INT NOT NULL UNIQUE,
    amount         DECIMAL(12,2) NOT NULL,
    payment_method VARCHAR(20) NOT NULL,
    payment_status VARCHAR(15) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CHECK (amount > 0),
    CHECK (payment_method IN ('UPI', 'Card', 'Net Banking', 'Bank Transfer')),
    CHECK (payment_status IN ('Success', 'Failed'))
);

show tables;
 



INSERT INTO Customers (customer_id, first_name, last_name, email, phone, city, registration_date) VALUES
(1,  'Aarav',  'Mehta',    'aarav.mehta@example.com',    '+919820011223', 'Mumbai',    '2023-11-05'),
(2,  'Priya',  'Sharma',   'priya.sharma@example.com',   '+919811022334', 'Delhi',     '2023-12-12'),
(3,  'Rohan',  'Iyer',     'rohan.iyer@example.com',     '+919845033445', 'Bengaluru', '2024-01-08'),
(4,  'Sneha',  'Kulkarni', 'sneha.kulkarni@example.com', '+919822044556', 'Pune',      '2024-01-20'),
(5,  'Vikram', 'Singh',    'vikram.singh@example.com',   '+919876055667', 'Jaipur',    '2024-02-14'),
(6,  'Ananya', 'Reddy',    'ananya.reddy@example.com',   '+919848066778', 'Hyderabad', '2024-02-28'),
(7,  'Karan',  'Malhotra', 'karan.malhotra@example.com', '+919810077889', 'Delhi',     '2024-03-15'),
(8,  'Neha',   'Patel',    'neha.patel@example.com',     '+919824088990', 'Ahmedabad', '2024-03-30'),
(9,  'Arjun',  'Nair',     'arjun.nair@example.com',     '+919847099001', 'Kochi',     '2024-04-22'),
(10, 'Isha',   'Banerjee', 'isha.banerjee@example.com',  NULL,            'Kolkata',   '2024-05-10');


INSERT INTO brands (brand_name, brand_segment, country, established_year) VALUES
('Rolex',     'Premium Luxury',    'Switzerland', 1905),
('Omega',     'Premium Luxury',    'Switzerland', 1901),
('TAG Heuer', 'Premium Luxury',    'Switzerland', 1904),
('Seiko',     'Accessible Luxury', 'Japan',       1932),
('Casio',     'Accessible Luxury', 'Japan',       1946),
('Titan',     'Accessible Luxury', 'India',       1984),
('Fossil',    'Accessible Luxury', 'USA',         1984),
('Citizen',   'Accessible Luxury', 'Japan',       1918);


INSERT INTO Watches (watch_id, watch_name, brand_id, model_number, movement_type, price, stock_quantity) VALUES
(101, 'Submariner Date',       1, '126610LN',            'Automatic', 1050000.00,  3),
(102, 'Datejust 36',           1, '126234',              'Automatic',  850000.00,  4),
(103, 'Seamaster Diver 300M',  2, '210.30.42.20.01.001', 'Automatic',  520000.00,  5),
(104, 'Speedmaster Moonwatch', 2, '310.30.42.50.01.001', 'Manual',     640000.00,  3),
(105, 'Carrera Chronograph',   3, 'CBN2A1A.BA0643',      'Automatic',  380000.00,  6),
(106, 'Aquaracer Professional',3, 'WBP201A.BA0632',      'Quartz',     150000.00,  8),
(107, 'Seiko 5 Sports',        4, 'SRPD55K1',            'Automatic',   32000.00, 25),
(108, 'Prospex Turtle',        4, 'SRP777J1',            'Automatic',   52000.00, 12),
(109, 'G-Shock GA-2100',       5, 'GA-2100-1A',          'Quartz',       9500.00, 50),
(110, 'Titan Edge Slim',       6, '1595WM01',            'Quartz',      18000.00, 30),
(111, 'Fossil Grant Chrono',   7, 'FS4735',              'Quartz',      12500.00, 20),
(112, 'Citizen Eco-Drive',     8, 'BM8180-03E',          'Solar',       21000.00, 18);


INSERT INTO Orders (order_id, customer_id, order_date, order_status, total_amount) VALUES
(1001, 1,  '2024-01-15', 'Delivered',   51000.00),
(1002, 2,  '2024-02-03', 'Delivered',  520000.00),
(1003, 3,  '2024-02-20', 'Delivered',   48500.00),
(1004, 4,  '2024-03-10', 'Shipped',    380000.00),
(1005, 5,  '2024-03-25', 'Delivered',   73000.00),
(1006, 6,  '2024-04-08', 'Pending',   1050000.00),
(1007, 1,  '2024-04-18', 'Delivered',   41500.00),
(1008, 7,  '2024-05-02', 'Cancelled',  640000.00),
(1009, 8,  '2024-05-14', 'Delivered',  192000.00),
(1010, 9,  '2024-06-01', 'Shipped',    850000.00),
(1011, 10, '2024-06-12', 'Delivered',  122000.00),
(1012, 3,  '2024-06-25', 'Pending',     53500.00);


INSERT INTO Order_Items (order_item_id, order_id, watch_id, quantity, unit_price) VALUES
(1,  1001, 107, 1,   32000.00),
(2,  1001, 109, 2,    9500.00),
(3,  1002, 103, 1,  520000.00),
(4,  1003, 110, 2,   18000.00),
(5,  1003, 111, 1,   12500.00),
(6,  1004, 105, 1,  380000.00),
(7,  1005, 108, 1,   52000.00),
(8,  1005, 112, 1,   21000.00),
(9,  1006, 101, 1, 1050000.00),
(10, 1007, 109, 1,    9500.00),
(11, 1007, 107, 1,   32000.00),
(12, 1008, 104, 1,  640000.00),
(13, 1009, 106, 1,  150000.00),
(14, 1009, 112, 2,   21000.00),
(15, 1010, 102, 1,  850000.00),
(16, 1011, 108, 2,   52000.00),
(17, 1011, 110, 1,   18000.00),
(18, 1012, 109, 3,    9500.00),
(19, 1012, 111, 2,   12500.00);


INSERT INTO payments (payment_id, order_id, amount, payment_method, payment_status) VALUES
(1, 1001,  51000.00, 'UPI',           'Success'),
(2, 1002, 520000.00, 'Card',          'Success'),
(3, 1003,  48500.00, 'UPI',           'Success'),
(4, 1004, 380000.00, 'Net Banking',   'Success'),
(5, 1005,  73000.00, 'Card',          'Success'),
(6, 1007,  41500.00, 'UPI',           'Success'),
(7, 1008, 640000.00, 'Card',          'Failed'),
(8, 1009, 192000.00, 'Bank Transfer', 'Success'),
(9, 1010, 850000.00, 'Bank Transfer', 'Success'),
(10,1011, 122000.00, 'Card',          'Success');


select * from orders;
select * from brands;
select * from watches;
select * from order_items;
select * from customers;
select * from payments;

INSERT INTO customers
  (customer_id, first_name, last_name, email, phone, city, registration_date)
VALUES (99, 'Test', 'Customer', 'test@example.com', '9100000099',
        'Mumbai', '2026-12-10');
SELECT * FROM customers WHERE customer_id = 99;

UPDATE customers SET phone = '9111111199', city = 'Pune'
WHERE customer_id = 99;

DELETE FROM customers WHERE customer_id = 99;

INSERT INTO watches
  (watch_name, brand_id, model_number, movement_type, price, stock_quantity)
VALUES ('Invalid Watch', 1, 'INV-001', 'Quartz', -5000, 1);
INSERT INTO orders (customer_id, order_date, order_status, total_amount)
VALUES (9999, '2026-12-10', 'Pending', 50000);

INSERT INTO customers (first_name, last_name, email, registration_date)
VALUES ('Dup', 'Mail', 'aarav.mehta@example.com', '2026-12-10');

SELECT watch_id, watch_name, movement_type, price, stock_quantity
FROM watches
WHERE movement_type IN ('Automatic', 'Manual')
  AND price BETWEEN 100000 AND 700000
ORDER BY price DESC;

SELECT watch_id, watch_name, model_number, price
FROM watches
WHERE watch_name LIKE '%Diver%'
ORDER BY price ASC;

SELECT watch_id, watch_name, model_number, stock_quantity
FROM watches
WHERE stock_quantity <= 5
ORDER BY stock_quantity ASC, watch_name;

SELECT COUNT(payment_id) AS total_transactions,
       SUM(amount) AS total_revenue,
       ROUND(AVG(amount), 2) AS average_transaction,
       MAX(amount) AS highest_transaction
FROM payments
WHERE payment_status = 'Success';

SELECT COUNT(watch_id) AS watch_models,
       SUM(stock_quantity) AS units_in_stock,
       SUM(price * stock_quantity) AS inventory_value,
       ROUND(AVG(price), 2) AS average_price
FROM watches;

SELECT
    b.brand_id,
    b.brand_name,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM brands b
INNER JOIN watches w
    ON b.brand_id = w.brand_id
INNER JOIN order_items oi
    ON w.watch_id = oi.watch_id
INNER JOIN orders o
    ON oi.order_id = o.order_id
INNER JOIN payments p
    ON o.order_id = p.order_id
WHERE o.order_status = 'Delivered'
  AND p.payment_status = 'Success'
GROUP BY b.brand_id, b.brand_name
HAVING SUM(oi.quantity * oi.unit_price) > 500000
ORDER BY total_revenue DESC;

SELECT c.customer_id, CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       COUNT(o.order_id) AS total_orders,
       SUM(p.amount) AS total_spending
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
INNER JOIN payments p ON o.order_id = p.order_id
WHERE o.order_status = 'Delivered' AND p.payment_status = 'Success'
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(o.order_id) > 1 AND SUM(p.amount) > 50000
ORDER BY total_spending DESC;

SELECT o.order_id, CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       b.brand_name, w.watch_name, oi.quantity, oi.unit_price,
       oi.quantity * oi.unit_price AS line_total
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
INNER JOIN order_items oi ON o.order_id = oi.order_id
INNER JOIN watches w ON oi.watch_id = w.watch_id
INNER JOIN brands b ON w.brand_id = b.brand_id
WHERE o.order_id = 1006
ORDER BY w.watch_id;

SELECT c.customer_id, CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       c.email, c.phone, o.order_id, o.order_status,
       p.amount, p.payment_method
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
INNER JOIN payments p ON o.order_id = p.order_id
WHERE p.payment_status = 'Failed'
ORDER BY p.amount DESC;

SELECT c.customer_id, CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       c.email, c.phone, c.city
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL
ORDER BY c.customer_id;

SELECT
    c.customer_id,
    c.first_name,
    o.order_id
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id;
    
INSERT INTO Customers
VALUES (11, 'Rahul', 'Verma', 'rahul@example.com',
        '9876543210', 'Mumbai', '2024-07-01');
        
SELECT b.brand_name, w.watch_name, w.price, w.stock_quantity
FROM watches w
INNER JOIN brands b ON w.brand_id = b.brand_id
WHERE w.price > (SELECT AVG(price) FROM watches)
ORDER BY w.price DESC;

SELECT CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       o.order_id, p.amount, p.payment_method
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
INNER JOIN payments p ON o.order_id = p.order_id
WHERE p.payment_status = 'Success'
  AND p.amount > (SELECT AVG(amount) FROM payments WHERE payment_status = 'Success')
ORDER BY p.amount DESC;

-- Check stock
SELECT stock_quantity
FROM watches
WHERE watch_id = 108;

START TRANSACTION;

-- Create order
INSERT INTO orders
(order_id, customer_id, order_date, order_status, total_amount)
VALUES
(11, 9, '2026-12-10', 'Pending', 104000.00);

-- Add order item
INSERT INTO order_items
(order_item_id, order_id, watch_id, quantity, unit_price)
VALUES
(20, 11, 108, 2, 52000.00);

-- Reduce stock
UPDATE watches
SET stock_quantity = stock_quantity - 2
WHERE watch_id = 108;

-- Record payment
INSERT INTO payments
(payment_id, order_id, amount, payment_method, payment_status)
VALUES
(11, 11, 104000.00, 'Card', 'Success');

-- Confirm order
UPDATE orders
SET order_status = 'Confirmed'
WHERE order_id = 11;

COMMIT;


SELECT stock_quantity
FROM watches
WHERE watch_id = 108;

SELECT COUNT(*) FROM orders;

SELECT COUNT(*) FROM order_items;

SELECT COUNT(*) FROM payments;

SELECT SUM(amount)
FROM payments
WHERE payment_status = 'Success';

START TRANSACTION;

INSERT INTO orders
(order_id, customer_id, order_date, order_status, total_amount)
VALUES
(13, 10, '2026-12-10', 'Pending', 52000.00);

INSERT INTO order_items
(order_item_id, order_id, watch_id, quantity, unit_price)
VALUES
(21, 13, 108, 1, 52000.00);

UPDATE watches
SET stock_quantity = stock_quantity - 1
WHERE watch_id = 108;

-- Payment failed, undo everything
ROLLBACK;

SELECT stock_quantity FROM watches WHERE watch_id = 108;
SELECT COUNT(*) FROM orders;
SELECT COUNT(*) FROM order_items;
SELECT COUNT(*) FROM payments;


UPDATE watches SET stock_quantity = stock_quantity - 1000 WHERE watch_id = 108;