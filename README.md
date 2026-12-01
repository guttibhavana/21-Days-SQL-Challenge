# Day 1 — Filtering with WHERE

**Status:** Completed  
**Topic:** Basic filtering with simple conditions  
**Database:** MySQL

## Concepts practised

- `WHERE` with comparison operators (`>`, `>=`)
- Combining conditions with `AND`
- Matching alternatives with `OR` and `IN`
- Inclusive range filtering with `BETWEEN`
- Prefix matching with `LIKE`

## Files

- `schema.sql` — creates and populates the sample `employees` table.
- `questions.sql` — six practice prompts.
- `solutions.sql` — reference solutions.

## How to practise

1. Run `schema.sql`.
2. Open `questions.sql` and write your own queries.
3. Run your queries and compare the results with `solutions.sql`.

## Key takeaways

- `AND` requires every condition to be true.
- `OR` requires at least one condition to be true.
- `IN ('HR', 'Finance')` is a concise alternative to multiple equality checks joined by `OR`.
- `BETWEEN 30000 AND 60000` includes both endpoints.
- `LIKE 'A%'` matches names beginning with `A`.
- Text literals should be quoted, for example `'HR'`.
