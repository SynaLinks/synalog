# Compiler Test: Mutual Recursion No Base (should fail)
# Expected Message: was proven to be empty. Most likely initial base condition of recursion is missing
# Even and Odd mutually recursive without base cases.


Even(x) :- Odd(y), x == y + 1;
Odd(x) :- Even(y), x == y + 1;
Test(x) :- Even(x);
