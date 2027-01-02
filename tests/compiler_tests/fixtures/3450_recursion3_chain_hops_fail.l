# Test: Fewest steps from 1 in the chain graph. (from tests/programs/recursion3/chain_hops.l)
# Expected Message: This recursion takes more steps than a SQL script can hold

E(a: 1, b: 2, w: 3);
E(a: 2, b: 3, w: 1);
E(a: 3, b: 4, w: 4);
E(a: 4, b: 5, w: 2);
E(a: 5, b: 6, w: 1);
@Recursive(D, 5000);
@OrderBy(D, "n");
D(n: 1, d? Min= 0) distinct;
D(n: b, d? Min= d + 1) distinct :- D(n: a, d:), E(a:, b:);
