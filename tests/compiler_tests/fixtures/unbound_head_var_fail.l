# Compiler Test: Unbound Head Variable (should fail)
# Expected Message: Unbound variable 'y' in head of rule: Test(x, y)
# This test should fail compilation - variable 'y' not bound in body.


Source(x) :- x in Range(10);
Test(x, y) :- Source(x);
