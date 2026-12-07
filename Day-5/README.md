# Day 5 — Handling NULL Values

Topic: `COALESCE()`, `IFNULL()`, and `NULLIF()`

## What you practiced
- `COALESCE(a, b, ...)` returns the first non-`NULL` expression.
- `IFNULL(value, replacement)` returns the replacement when `value` is `NULL`; otherwise it returns `value`.
- `NULLIF(a, b)` returns `NULL` when `a` and `b` are equal; otherwise it returns `a`.
- Dividing by `NULL` returns `NULL`. `NULLIF(denominator, 0)` is commonly used to avoid division by zero.

## Files
- `questions.sql` — the 10 practice questions.
- `solutions.sql` — expected queries and outputs.

## Notes
SQL string literals are written with single quotes. `IFNULL()` is supported by MySQL and some other database systems; other systems may use an equivalent function such as `ISNULL()` or `COALESCE()`.
