# Test: A deep recursion runs until nothing changes: synalog executes it, but one SQL script cannot hold it
# Expected Message (bigquery, trino, presto, databricks, clickhouse): This recursion takes more steps than a SQL script can hold
Next(x:, y: x + 1) :- x in Range(10);
@Recursive(Test, 5000);
Test(y: 0) distinct;
Test(y:) distinct :- Test(y: x), Next(x:, y:);
