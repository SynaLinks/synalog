# Compiler Test: Unsafe Aggregation (should fail)
# Expected Message: Unbound variable 'y': its value is read but never given in: Test(x, total)
# Variable 'y' in Sum not bound outside aggregation.


Numbers(x) :- x in Range(10);
Test(x, total) :- Numbers(x), total == Sum(y);
