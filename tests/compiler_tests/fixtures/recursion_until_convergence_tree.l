# Test: Until convergence on a tree. (from tests/programs/recursion/32_until_convergence_tree.l)
# Expected Message (bigquery, trino, presto, databricks, clickhouse): This recursion takes more steps than a SQL script can hold

Child(p: "root", c: "a");
Child(p: "a", c: "b");
Child(p: "b", c: "c");
Child(p: "a", c: "d");
@Recursive(Below, 5000);
@OrderBy(Below, "n");
Below(n: c) distinct :- Child(p: "root", c:);
Below(n: c) distinct :- Below(n: p), Child(p:, c:);
