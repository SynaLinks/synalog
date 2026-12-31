# Test: Nodes at the end of a walk of odd length from 1 in the tree graph. (from tests/programs/recursion3/tree_odd_walks.l)
# Expected Message: This recursion takes more steps than a SQL script can hold

E(a: 1, b: 2, w: 1);
E(a: 1, b: 3, w: 4);
E(a: 2, b: 4, w: 2);
E(a: 2, b: 5, w: 6);
E(a: 3, b: 6, w: 1);
E(a: 3, b: 7, w: 1);
@OrderBy(Odd, "x");
@Recursive(Even, 5000);
@Recursive(Odd, 5000);
Even(x: 1) distinct;
Even(x: b) distinct :- Odd(x: a), E(a:, b:);
Odd(x: b) distinct :- Even(x: a), E(a:, b:);
