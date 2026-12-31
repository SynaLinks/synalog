# Compiler Test: Trivial Loop (should fail)
# Expected Message: was proven to be empty. Most likely initial base condition of recursion is missing
# Predicate calls itself with identical arguments.


Source(x) :- x in Range(10);
Infinite(x) :- Infinite(x);
Test(x) :- Infinite(x);
