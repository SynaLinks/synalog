# Compiler Test: No Base Case (should fail)
# Expected Message: was proven to be empty. Most likely initial base condition of recursion is missing
# Recursive predicate without base case.


Loop(x) :- Loop(y), x == y + 1;
Test(x) :- Loop(x);
