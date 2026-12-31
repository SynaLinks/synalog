# Test: Mutual recursion until it converges. (from tests/programs/recursion/44_mutual_until_convergence.l)
# Expected Message: This recursion takes more steps than a SQL script can hold

@Recursive(Odd, 5000);
Odd(x: y + 1) distinct :- Even(x: y), y < 4;
@Recursive(Even, 5000);
@OrderBy(Even, "x");
Even(x: 0) distinct;
Even(x: y + 1) distinct :- Odd(x: y), y < 4;
