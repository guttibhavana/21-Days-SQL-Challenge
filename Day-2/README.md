# Day 2 — Using GROUP BY with Aggregates

**Workbook focus:** Summing and averaging grouped data.

This practice set uses the `employees` table created in `Day-01-WHERE/schema.sql`. Run that schema first if you have not already created the table.

## Concepts practiced

- `GROUP BY` groups rows that share a value.
- `SUM()`, `AVG()`, `COUNT()`, `MAX()`, and `MIN()` calculate values for each group.
- `WHERE` filters individual rows before grouping.
- `HAVING` filters groups after aggregation.

## Run

1. Run `Day-01-WHERE/schema.sql` once to create and populate `employees`.
2. Attempt the questions in `questions.sql`.
3. Check your work against `solutions.sql`.

Use MySQL 8.0+. MySQL permits a SELECT alias in `HAVING`; the solutions also use the aggregate expression where useful for portability.
