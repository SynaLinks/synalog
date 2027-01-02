# Test: Triangle numbers, step by step. (from tests/programs/recursion3/triangle_numbers.l)
# Expected Message (bigquery, trino, presto, databricks, clickhouse): This recursion takes more steps than a SQL script can hold

@Recursive(T, 5000);
@OrderBy(T, "n");
T(n: 1, t: 1) distinct;
T(n: n + 1, t: t + n + 1) distinct :- T(n:, t:), n < 6;
