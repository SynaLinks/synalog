# Test: Nodes reached from 1 in the self_loop graph, until nothing changes. (from tests/programs/recursion3/self_loop_reach.l)
# Expected Message (bigquery, trino, presto, databricks, clickhouse): This recursion takes more steps than a SQL script can hold

E(a: 1, b: 1, w: 1);
E(a: 1, b: 2, w: 3);
E(a: 2, b: 2, w: 1);
E(a: 2, b: 3, w: 1);
@OrderBy(R, "x");
@Recursive(R, 5000);
R(x: 1) distinct;
R(x: b) distinct :- R(x: a), E(a:, b:);
