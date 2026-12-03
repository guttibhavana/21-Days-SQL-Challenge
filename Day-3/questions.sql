-- Day 3: Conditional Logic with CASE WHEN
-- Use the employees table from Day 1.
-- Try each question before checking solutions.sql.

-- Q1. Classify employees by age:
-- age >= 28: Senior; age >= 25: Mid-Level; otherwise: Junior.
-- Output: name, age, experience_level.


-- Q2. Classify employees by salary:
-- salary >= 60000: High; salary between 40000 and 60000 inclusive: Medium;
-- otherwise: Low.
-- Output: name, salary, salary_level.


-- Q3. Map departments:
-- IT: Technical; HR: Human Resources; Sales: Sales Team;
-- any other department: Other.
-- Output: name, department, department_category.


-- Q4. Classify employees:
-- salary > 50000 AND age >= 28: Top Performer;
-- salary > 40000 AND age < 28: Growing;
-- otherwise: Regular.
-- Output: name, salary, age, performance.


-- Q5. For each department, calculate total salary and classify its budget:
-- total > 100000: High Budget;
-- total between 50000 and 100000 inclusive: Medium Budget;
-- otherwise: Low Budget.
-- Output: department, total_salary, budget_category.


-- Q6. For each department, classify its size:
-- more than 2 employees: Large Department;
-- exactly 2: Medium Department;
-- otherwise: Small Department.
-- Output: department, employee_count, department_size.


-- Q7. Classify employees:
-- salary > 60000 AND age > 28: Excellent;
-- salary > 40000 AND age >= 25: Good;
-- salary > 30000: Average;
-- otherwise: Needs Improvement.
-- Output: name, salary, age, rating.


-- Q8. For each department, count employees earning more than 40000
-- and employees earning 40000 or less.
-- Output: department, high_salary_employees, other_employees.
-- Use conditional aggregation.


-- Q9. For each department, count employees earning more than 40000,
-- employees earning less than 40000, and all employees.
-- An employee earning exactly 40000 must be in neither salary subgroup.
-- Output: department, high_salary_count, low_salary_count, total_employees.


-- Q10. Classify salaries into High (>= 60000), Medium (>= 40000),
-- and Low (otherwise), then count employees in each category.
-- Output: salary_category, employee_count.
-- Group by the calculated category using a subquery or CTE.

