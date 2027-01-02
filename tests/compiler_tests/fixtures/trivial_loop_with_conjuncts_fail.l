# Compiler Test: Trivial Loop With Conjuncts (should fail)
# Expected Message: was proven to be empty. Most likely initial base condition of recursion is missing
# Trivial loop even with other conditions.


Source(x) :- x in Range(10);
BadLoop(x) :- Source(x), BadLoop(x), x > 5;
Test(x) :- BadLoop(x);
