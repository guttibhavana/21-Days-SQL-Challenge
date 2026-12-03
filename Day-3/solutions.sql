-- Day 3: Conditional Logic with CASE WHEN
-- Reference solutions. Try questions.sql first.

-- Q1
SELECT
    name,
    age,
    CASE
        WHEN age >= 28 THEN 'Senior'
        WHEN age >= 25 THEN 'Mid-Level'
        ELSE 'Junior'
    END AS experience_level
FROM employees;


-- Q2
SELECT
    name,
    salary,
    CASE
        WHEN salary >= 60000 THEN 'High'
        WHEN salary BETWEEN 40000 AND 60000 THEN 'Medium'
        ELSE 'Low'
    END AS salary_level
FROM employees;


-- Q3
SELECT
    name,
    department,
    CASE
        WHEN department = 'IT' THEN 'Technical'
        WHEN department = 'HR' THEN 'Human Resources'
        WHEN department = 'Sales' THEN 'Sales Team'
        ELSE 'Other'
    END AS department_category
FROM employees;


-- Q4
SELECT
    name,
    salary,
    age,
    CASE
        WHEN salary > 50000 AND age >= 28 THEN 'Top Performer'
        WHEN salary > 40000 AND age < 28 THEN 'Growing'
        ELSE 'Regular'
    END AS performance
FROM employees;


-- Q5
SELECT
    department,
    SUM(salary) AS total_salary,
    CASE
        WHEN SUM(salary) > 100000 THEN 'High Budget'
        WHEN SUM(salary) BETWEEN 50000 AND 100000 THEN 'Medium Budget'
        ELSE 'Low Budget'
    END AS budget_category
FROM employees
GROUP BY department;


-- Q6
SELECT
    department,
    COUNT(name) AS employee_count,
    CASE
        WHEN COUNT(name) > 2 THEN 'Large Department'
        WHEN COUNT(name) = 2 THEN 'Medium Department'
        ELSE 'Small Department'
    END AS department_size
FROM employees
GROUP BY department;


-- Q7
SELECT
    name,
    salary,
    age,
    CASE
        WHEN salary > 60000 AND age > 28 THEN 'Excellent'
        WHEN salary > 40000 AND age >= 25 THEN 'Good'
        WHEN salary > 30000 THEN 'Average'
        ELSE 'Needs Improvement'
    END AS rating
FROM employees;


-- Q8
SELECT
    department,
    SUM(CASE WHEN salary > 40000 THEN 1 ELSE 0 END) AS high_salary_employees,
    SUM(CASE WHEN salary <= 40000 THEN 1 ELSE 0 END) AS other_employees
FROM employees
GROUP BY department;


-- Q9
SELECT
    department,
    SUM(CASE WHEN salary > 40000 THEN 1 ELSE 0 END) AS high_salary_count,
    SUM(CASE WHEN salary < 40000 THEN 1 ELSE 0 END) AS low_salary_count,
    COUNT(*) AS total_employees
FROM employees
GROUP BY department;


-- Q10
SELECT
    salary_category,
    COUNT(*) AS employee_count
FROM (
    SELECT
        CASE
            WHEN salary >= 60000 THEN 'High'
            WHEN salary >= 40000 THEN 'Medium'
            ELSE 'Low'
        END AS salary_category
    FROM employees
) AS categorized_employees
GROUP BY salary_category;
