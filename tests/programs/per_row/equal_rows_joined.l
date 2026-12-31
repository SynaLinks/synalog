# Two tables, the subquery reads both.
# Expect: rows Q = [(1, 5, 5), (1, 6, 11), (2, 5, 5), (2, 6, 11), (3, 7, 7)]
T(id: 1, k: 1);
T(id: 2, k: 1);
T(id: 3, k: 2);
T(id: 4, k: null);
P(k: 1, v: 5);
P(k: 1, v: 6);
P(k: 2, v: 7);
@OrderBy(Q, "id", "v");
Q(id:, v:, s: Sum{ w :- P(k:, v: w), w <= v }) :- T(id:, k:), P(k:, v:);
