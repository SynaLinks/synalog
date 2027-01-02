# Test: How many nodes each node reaches in the diamond graph. (from tests/programs/recursion3/diamond_reach_counts.l)
# Expected Message (bigquery, trino, presto, databricks, clickhouse): This recursion takes more steps than a SQL script can hold

E(a: 1, b: 2, w: 1);
E(a: 1, b: 3, w: 5);
E(a: 2, b: 4, w: 5);
E(a: 3, b: 4, w: 1);
E(a: 4, b: 5, w: 1);
E(a: 2, b: 3, w: 1);
@Recursive(T, 5000);
T(a:, b:) distinct :- E(a:, b:);
T(a:, b: c) distinct :- T(a:, b:), E(a: b, b: c);
@OrderBy(Q, "a");
Q(a:, n? += 1) distinct :- T(a:, b:);
