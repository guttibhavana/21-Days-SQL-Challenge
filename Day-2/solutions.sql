-- Day 2: Solutions
-- Uses the employees table from Day-01-WHERE/schema.sql

-- Q1. Total salary by department
SELECT department, SUM(salary) AS total_salary
FROM employees
GROUP BY department;

-- Q2. Employee count by department
SELECT department, COUNT(name) AS employee_count
FROM employees
GROUP BY department;

-- Q3. Average salary by department
SELECT department, AVG(salary) AS average_salary
FROM employees
GROUP BY department;

-- Q4. Highest salary by department
SELECT department, MAX(salary) AS highest_salary
FROM employees
GROUP BY department;

-- Q5. Lowest salary by department
SELECT department, MIN(salary) AS lowest_salary
FROM employees
GROUP BY department;

-- Q6. All five aggregate calculations together
SELECT department,
       SUM(salary) AS total_salary,
       COUNT(*) AS total_employees,
       AVG(salary) AS average_salary,
       MAX(salary) AS highest_salary,
       MIN(salary) AS lowest_salary
FROM employees
GROUP BY department;

-- Q7. Departments with average salary greater than 40000
SELECT department, AVG(salary) AS average_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 40000;

-- Q8. Departments with total salary greater than 70000
SELECT department, SUM(salary) AS total_salary
FROM employees
GROUP BY department
HAVING SUM(salary) > 70000;

-- Q9. Filter rows first, then groups
SELECT department, AVG(salary) AS average_salary
FROM employees
WHERE salary > 30000
GROUP BY department
HAVING AVG(salary) > 40000;

-- Q10. Departments with at least 2 employees
SELECT department,
       COUNT(*) AS employee_count,
       SUM(salary) AS total_salary
FROM employees
GROUP BY department
HAVING COUNT(*) >= 2;
