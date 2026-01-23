CREATE DATABASE IF NOT EXISTS payment;
USE payment;

CREATE TABLE IF NOT EXISTS payment (
    p_id INT,
    customer_id INT,
    customer_name VARCHAR(50),
    order_id INT,
    amount INT
);

INSERT INTO payment VALUES
(1, 101, 'Amit', 5001, 1000),
(2, 102, 'Riya', 5002, 1500),
(3, 103, 'Rahul', 5003, 2000),
(4, 104, 'Sneha', 5004, 1200),
(5, 105, 'Arjun', 5005, 1800),
(6, 106, 'Neha', 5006, 1600),
(7, 107, 'Karan', 5007, 1400);

SELECT * FROM payment;
CREATE TABLE IF NOT EXISTS order_pick (
    p_id INT,
    o_id INT
);

INSERT INTO order_pick (p_id, o_id)
SELECT p_id, order_id
FROM payment;

SELECT * FROM order_pick;
INSERT INTO order_pick (p_id, o_id)
SELECT p_id, order_id
FROM payment
WHERE p_id NOT IN (SELECT p_id FROM order_pick);

SELECT * FROM order_pick;



