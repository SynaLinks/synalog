# Equal elements of a list, each a row.
# Expect: rows Q = [(5, 18), (5, 18), (6, 13)]
T(id: 1, k: 1);
T(id: 2, k: 1);
T(id: 3, k: 2);
T(id: 4, k: null);
P(k: 1, v: 5);
P(k: 1, v: 6);
P(k: 2, v: 7);
@OrderBy(Q, "x");
Q(x:, s: Sum{ v :- P(v:), v >= x }) :- x in [5, 5, 6];
