# Test: The size of the transitive closure of the two_parts graph. (from tests/programs/recursion3/two_parts_closure_size.l)
# Expected Message (bigquery, trino, presto, databricks, clickhouse): This recursion takes more steps than a SQL script can hold

E(a: 1, b: 2, w: 1);
E(a: 2, b: 3, w: 1);
E(a: 4, b: 5, w: 1);
E(a: 5, b: 6, w: 1);
E(a: 6, b: 4, w: 1);
@Recursive(T, 5000);
T(a:, b:) distinct :- E(a:, b:);
T(a:, b: c) distinct :- T(a:, b:), E(a: b, b: c);
Q(n? += 1) distinct :- T(a:, b:);
