-- Day 5: Handling NULL Values
-- Practice questions (10)

-- Q1. Use COALESCE() to return the first non-NULL value from NULL, NULL, and 500.
-- Expected result: 500

-- Q2. Use COALESCE() to return 'Unknown' when the first value is NULL.
-- Expected result: Unknown

-- Q3. Use IFNULL() to replace NULL with 0.
-- Expected result: 0

-- Q4. What does this query return?
SELECT IFNULL(250, 0) AS result;

-- Q5. What does this query return?
SELECT NULLIF(100, 100) AS result;

-- Q6. What does this query return?
SELECT NULLIF(100, 50) AS result;

-- Q7. What does this query return?
SELECT COALESCE(NULL, NULL, NULL, 750, 900) AS result;

-- Q8. What does this query return?
SELECT COALESCE(NULL, 'SQL', NULL, 'Python') AS result;

-- Q9. What does this query return?
SELECT 100 / NULLIF(0, 0) AS result;

-- Q10. What does this query return?
SELECT COALESCE(NULLIF(50, 50), 100) AS result;

