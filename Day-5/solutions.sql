-- Day 5: Handling NULL Values
-- Solutions

-- Q1. First non-NULL value is 500.
SELECT COALESCE(NULL, NULL, 500) AS result;
-- Output: 500

-- Q2. COALESCE() returns the first non-NULL value.
SELECT COALESCE(NULL, 'Unknown') AS result;
-- Output: Unknown

-- Q3. IFNULL() replaces NULL with 0.
SELECT IFNULL(NULL, 0) AS result;
-- Output: 0

-- Q4. The first value is not NULL, so the replacement is not used.
SELECT IFNULL(250, 0) AS result;
-- Output: 250

-- Q5. Both arguments are equal, so NULLIF() returns NULL.
SELECT NULLIF(100, 100) AS result;
-- Output: NULL

-- Q6. The arguments differ, so NULLIF() returns its first argument.
SELECT NULLIF(100, 50) AS result;
-- Output: 100

-- Q7. COALESCE() stops at the first non-NULL value.
SELECT COALESCE(NULL, NULL, NULL, 750, 900) AS result;
-- Output: 750

-- Q8. 'SQL' is the first non-NULL value.
SELECT COALESCE(NULL, 'SQL', NULL, 'Python') AS result;
-- Output: SQL

-- Q9. NULLIF(0, 0) returns NULL; 100 divided by NULL returns NULL.
SELECT 100 / NULLIF(0, 0) AS result;
-- Output: NULL

-- Q10. NULLIF(50, 50) returns NULL; COALESCE then returns 100.
SELECT COALESCE(NULLIF(50, 50), 100) AS result;
-- Output: 100
