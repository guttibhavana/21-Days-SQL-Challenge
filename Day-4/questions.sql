-- Day 4: Nested CASE WHEN
-- Use the employees table from Day 1. Try these before opening solutions.sql.

-- Q1. IT: salary >= 50000 -> IT High, otherwise IT Low.
-- HR: salary >= 40000 -> HR High, otherwise HR Low.
-- Other departments -> Other Department.
-- Output: name, department, salary, employee_category.

-- Q2. salary >= 60000: age >= 28 -> High Senior, otherwise High Junior.
-- salary >= 40000: age >= 25 -> Medium Senior, otherwise Medium Junior.
-- otherwise Low Salary.
-- Output: name, salary, age, salary_category.

-- Q3. IT: age >= 27 -> Experienced IT, otherwise Junior IT.
-- HR: age >= 26 -> Experienced HR, otherwise Junior HR.
-- Sales: salary >= 28000 -> Sales Eligible, otherwise Sales Trainee.
-- Other departments -> Unclassified.
-- Output: name, department, age, salary, employee_status.

-- Q4. IT: salary >= 60000 AND age >= 28 -> IT Excellent, otherwise IT Average.
-- HR: salary >= 40000 -> HR Excellent, otherwise HR Average.
-- Other departments: salary >= 30000 -> Other Eligible,
-- otherwise Other Not Eligible.
-- Output: name, department, salary, age, final_category.

-- Q5. Check salary first.
-- salary >= 40000: IT -> High IT; HR -> High HR; other -> High Other.
-- salary < 40000: age >= 25 -> Low Experienced; otherwise Low Junior.
-- Output: name, department, salary, age, employee_category.

-- Q6. IT: salary >= 60000 -> IT Premium, otherwise IT Standard.
-- HR: age >= 27 -> HR Senior, otherwise HR Junior.
-- Other departments: salary >= 30000 -> Other Qualified,
-- otherwise Other Unqualified.
-- Output: name, department, salary, age, employee_level.

-- Q7. IT: salary >= 60000: age >= 30 -> IT Elite, otherwise IT High;
-- salary below 60000 -> IT Normal.
-- HR: age >= 27 -> HR Experienced, otherwise HR Beginner.
-- Other departments -> Other Staff.
-- Output: name, department, salary, age, employee_category.

-- Q8. Check salary first.
-- salary >= 50000: IT -> High IT; HR -> High HR; other -> High Other.
-- salary < 50000: age >= 25 -> Experienced Low Earner;
-- otherwise Junior Low Earner.
-- Output: name, department, salary, age, final_status.

-- Q9. For each department, count employees earning >= 40000 and < 40000.
-- Classify: more than 2 high earners -> High Earning Department;
-- at least 1 high earner -> Mixed Department; otherwise Low Earning Department.
-- Output: department, high_earners, low_earners, department_category.
-- Use conditional aggregation and CASE WHEN.

-- Q10. IT: salary >= 60000: age >= 30 -> IT Star Performer,
-- otherwise IT Good Performer; salary below 60000 -> IT Average Performer.
-- HR: age >= 27: salary >= 40000 -> HR Top Performer,
-- otherwise HR Experienced; age below 27 -> HR Junior.
-- Other departments: salary >= 50000 -> Other High Performer,
-- otherwise Other Regular.
-- Output: name, department, salary, age, performance_category.
-- Use nested CASE WHEN; do not use subqueries.

