# Compiler Test: Aggregation In Disjunction (should fail)
# Expected Message: Unbound variable 'y': its value is read but never given in: Test(x, total)
# Unbound variable in aggregation inside disjunction.


Numbers(x) :- x in Range(10);
Test(x, total) :- Numbers(x), (total == Sum(y) | total == 0);
