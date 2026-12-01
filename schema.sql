-- Day 1 practice dataset
-- Run this script in MySQL before attempting questions.

CREATE DATABASE IF NOT EXISTS sql_21_day_challenge;
USE sql_21_day_challenge;

DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    age INT NOT NULL,
    department VARCHAR(50) NOT NULL,
    salary DECIMAL(10, 2) NOT NULL,
    city VARCHAR(50) NOT NULL
);

INSERT INTO employees (emp_id, name, age, department, salary, city) VALUES
(1, 'Anu',    22, 'IT',      45000, 'Vizag'),
(2, 'Ravi',   25, 'HR',      35000, 'Hyderabad'),
(3, 'Kiran',  28, 'IT',      65000, 'Chennai'),
(4, 'Priya',  23, 'Sales',   30000, 'Vizag'),
(5, 'Rahul',  30, 'Finance', 75000, 'Delhi'),
(6, 'Sneha',  26, 'IT',      55000, 'Hyderabad'),
(7, 'Arjun',  21, 'Sales',   25000, 'Chennai'),
(8, 'Divya',  27, 'HR',      40000, 'Vizag');

-- Check the loaded data:
SELECT * FROM employees;
