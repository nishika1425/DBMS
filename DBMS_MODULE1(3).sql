CREATE DATABASE IF NOT EXISTS Company;
USE Company;

CREATE TABLE IF NOT EXISTS order_pick (
    p_id INT,
    o_id INT
);

CREATE TABLE IF NOT EXISTS payment (
    p_id INT,
    order_id INT
);

CREATE TABLE IF NOT EXISTS Employee (
    ID INT PRIMARY KEY,
    Name VARCHAR(20),
    Salary INT,
    Dept VARCHAR(20)
);

INSERT INTO Employee (ID, Name, Salary, Dept) VALUES
(1, 'Ram', 10000, 'HR'),
(2, 'Sita', 12000, 'IT'),
(3, 'Aman', 15000, 'Finance');

INSERT INTO order_pick (p_id, o_id)
SELECT p.p_id, p.order_id
FROM payment p
WHERE NOT EXISTS (
    SELECT 1
    FROM order_pick op
    WHERE op.p_id = p.p_id
);

SELECT * FROM Employee;
SELECT * FROM order_pick;
SELECT MAX(Salary) FROM Employee;
