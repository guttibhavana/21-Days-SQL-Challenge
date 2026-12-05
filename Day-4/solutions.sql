-- Day 4: Nested CASE WHEN — reference solutions

-- Q1
SELECT name, department, salary,
       CASE
           WHEN department = 'IT' THEN
               CASE WHEN salary >= 50000 THEN 'IT High' ELSE 'IT Low' END
           WHEN department = 'HR' THEN
               CASE WHEN salary >= 40000 THEN 'HR High' ELSE 'HR Low' END
           ELSE 'Other Department'
       END AS employee_category
FROM employees;

-- Q2
SELECT name, salary, age,
       CASE
           WHEN salary >= 60000 THEN
               CASE WHEN age >= 28 THEN 'High Senior' ELSE 'High Junior' END
           WHEN salary >= 40000 THEN
               CASE WHEN age >= 25 THEN 'Medium Senior' ELSE 'Medium Junior' END
           ELSE 'Low Salary'
       END AS salary_category
FROM employees;

-- Q3
SELECT name, department, age, salary,
       CASE
           WHEN department = 'IT' THEN
               CASE WHEN age >= 27 THEN 'Experienced IT' ELSE 'Junior IT' END
           WHEN department = 'HR' THEN
               CASE WHEN age >= 26 THEN 'Experienced HR' ELSE 'Junior HR' END
           WHEN department = 'Sales' THEN
               CASE WHEN salary >= 28000 THEN 'Sales Eligible' ELSE 'Sales Trainee' END
           ELSE 'Unclassified'
       END AS employee_status
FROM employees;

-- Q4
SELECT name, department, salary, age,
       CASE
           WHEN department = 'IT' THEN
               CASE WHEN salary >= 60000 AND age >= 28
                    THEN 'IT Excellent' ELSE 'IT Average' END
           WHEN department = 'HR' THEN
               CASE WHEN salary >= 40000
                    THEN 'HR Excellent' ELSE 'HR Average' END
           ELSE
               CASE WHEN salary >= 30000
                    THEN 'Other Eligible' ELSE 'Other Not Eligible' END
       END AS final_category
FROM employees;

-- Q5
SELECT name, department, salary, age,
       CASE
           WHEN salary >= 40000 THEN
               CASE
                   WHEN department = 'IT' THEN 'High IT'
                   WHEN department = 'HR' THEN 'High HR'
                   ELSE 'High Other'
               END
           WHEN salary < 40000 THEN
               CASE WHEN age >= 25 THEN 'Low Experienced' ELSE 'Low Junior' END
       END AS employee_category
FROM employees;

-- Q6
SELECT name, department, salary, age,
       CASE
           WHEN department = 'IT' THEN
               CASE WHEN salary >= 60000 THEN 'IT Premium' ELSE 'IT Standard' END
           WHEN department = 'HR' THEN
               CASE WHEN age >= 27 THEN 'HR Senior' ELSE 'HR Junior' END
           ELSE
               CASE WHEN salary >= 30000
                    THEN 'Other Qualified' ELSE 'Other Unqualified' END
       END AS employee_level
FROM employees;

-- Q7
SELECT name, department, salary, age,
       CASE
           WHEN department = 'IT' THEN
               CASE
                   WHEN salary >= 60000 THEN
                       CASE WHEN age >= 30 THEN 'IT Elite' ELSE 'IT High' END
                   ELSE 'IT Normal'
               END
           WHEN department = 'HR' THEN
               CASE WHEN age >= 27 THEN 'HR Experienced' ELSE 'HR Beginner' END
           ELSE 'Other Staff'
       END AS employee_category
FROM employees;

-- Q8
SELECT name, department, salary, age,
       CASE
           WHEN salary >= 50000 THEN
               CASE
                   WHEN department = 'IT' THEN 'High IT'
                   WHEN department = 'HR' THEN 'High HR'
                   ELSE 'High Other'
               END
           WHEN salary < 50000 THEN
               CASE WHEN age >= 25
                    THEN 'Experienced Low Earner' ELSE 'Junior Low Earner' END
       END AS final_status
FROM employees;

-- Q9
SELECT department,
       SUM(CASE WHEN salary >= 40000 THEN 1 ELSE 0 END) AS high_earners,
       SUM(CASE WHEN salary < 40000 THEN 1 ELSE 0 END) AS low_earners,
       CASE
           WHEN SUM(CASE WHEN salary >= 40000 THEN 1 ELSE 0 END) > 2
               THEN 'High Earning Department'
           WHEN SUM(CASE WHEN salary >= 40000 THEN 1 ELSE 0 END) >= 1
               THEN 'Mixed Department'
           ELSE 'Low Earning Department'
       END AS department_category
FROM employees
GROUP BY department;

-- Q10
SELECT name, department, salary, age,
       CASE
           WHEN department = 'IT' THEN
               CASE
                   WHEN salary >= 60000 THEN
                       CASE WHEN age >= 30
                            THEN 'IT Star Performer' ELSE 'IT Good Performer' END
                   ELSE 'IT Average Performer'
               END
           WHEN department = 'HR' THEN
               CASE
                   WHEN age >= 27 THEN
                       CASE WHEN salary >= 40000
                            THEN 'HR Top Performer' ELSE 'HR Experienced' END
                   ELSE 'HR Junior'
               END
           ELSE
               CASE WHEN salary >= 50000
                    THEN 'Other High Performer' ELSE 'Other Regular' END
       END AS performance_category
FROM employees;
