-- Day 1: Reference solutions
USE sql_21_day_challenge;

-- Q1: Salary greater than 40000
SELECT *
FROM employees
WHERE salary > 40000;

-- Q2: Age greater than or equal to 25
SELECT *
FROM employees
WHERE age >= 25;

-- Q3: IT employees earning more than 50000
SELECT *
FROM employees
WHERE department = 'IT'
  AND salary > 50000;

-- Q4a: Using OR
SELECT *
FROM employees
WHERE department = 'HR'
   OR department = 'Finance';

-- Q4b: Equivalent IN version
SELECT *
FROM employees
WHERE department IN ('HR', 'Finance');

-- Q5: BETWEEN includes both endpoints
SELECT *
FROM employees
WHERE salary BETWEEN 30000 AND 60000;

-- Q6: Names beginning with A
SELECT *
FROM employees
WHERE name LIKE 'A%';
