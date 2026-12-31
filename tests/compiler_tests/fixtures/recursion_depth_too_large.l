# Test: A depth beyond what a script can hold is refused at compile time. (from tests/programs/recursion/14_depth_too_large.l)
# Expected Message (bigquery, trino, presto, databricks, clickhouse): This recursion takes more steps than a SQL script can hold

Next(x:, y: x + 1) :- x in Range(10);
@Recursive(Reach, 5000);
@OrderBy(Reach, "y");
Reach(y: 0) distinct;
Reach(y:) distinct :- Reach(y: x), Next(x:, y:);
