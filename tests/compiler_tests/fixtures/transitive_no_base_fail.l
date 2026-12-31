# Compiler Test: Transitive No Base (should fail)
# Expected Message: was proven to be empty. Most likely initial base condition of recursion is missing
# Transitive closure without base case.


Edge(a, b) :- a in Range(5), b == a + 1;
Reach(a, c) :- Reach(a, b), Edge(b, c);
Test(a, b) :- Reach(a, b);
