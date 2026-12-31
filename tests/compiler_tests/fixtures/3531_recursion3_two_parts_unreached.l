# Test: Nodes not reached from 1 in the two_parts graph. (from tests/programs/recursion3/two_parts_unreached.l)
# Expected Message (bigquery, trino, presto, databricks, clickhouse): This recursion takes more steps than a SQL script can hold

E(a: 1, b: 2, w: 1);
E(a: 2, b: 3, w: 1);
E(a: 4, b: 5, w: 1);
E(a: 5, b: 6, w: 1);
E(a: 6, b: 4, w: 1);
@Recursive(R, 5000);
R(x: 1) distinct;
R(x: b) distinct :- R(x: a), E(a:, b:);
N(x: a) distinct :- E(a:);
N(x: b) distinct :- E(b:);
@OrderBy(Q, "x");
Q(x:) :- N(x:), ~R(x:);
