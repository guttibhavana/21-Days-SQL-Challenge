# Day 3 — Conditional Logic with CASE WHEN

## Topic
Use `CASE WHEN` to classify rows based on conditions, combine conditions with `AND`,
and use conditional aggregation with `SUM(CASE WHEN ...)`.

## Files
- `questions.sql` — the 10 practice questions.
- `solutions.sql` — reference solutions for all 10 questions.

## Practice notes
- SQL evaluates `CASE` conditions from top to bottom and returns the first matching result.
- Use `ELSE` for the default category.
- `SUM(CASE WHEN condition THEN 1 ELSE 0 END)` is a common conditional-counting pattern.
- To group by a calculated category, use a subquery or CTE.

Run these queries against the `employees` table created in Day 1.
