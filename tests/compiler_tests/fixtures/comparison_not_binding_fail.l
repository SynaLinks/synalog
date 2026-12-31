# Compiler Test: Comparison Not Binding (should fail)
# Expected Message: Unbound variable 'y' in head of rule: Test(x, y)
# Variable only in comparison is not bound.


Numbers(x) :- x in Range(10);
Test(x, y) :- Numbers(x), y > 5;
