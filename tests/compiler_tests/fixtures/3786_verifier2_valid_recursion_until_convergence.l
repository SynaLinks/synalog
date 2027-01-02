# Test: A program the verifier accepts: recursion until convergence. (from tests/programs/verifier2/valid_recursion_until_convergence.l)
# Expected Message (bigquery, trino, presto, databricks, clickhouse): This recursion takes more steps than a SQL script can hold

E(a: 1, b: 2);
E(a: 2, b: 3);
N(n: 1, s: "x");
N(n: 2, s: "y");
N(n: 3, s: "z");
@OrderBy(Q, "x");
@Recursive(Q, 5000);
Q(x: 1) distinct;
Q(x: b) distinct :- Q(x: a), E(a:, b:);
