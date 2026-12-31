# Rows of equal keys, one of them null: each sums its own.
# Expect: rows Q = [(1, 11), (2, 11), (3, 7), (4, None)]
T(id: 1, k: 1);
T(id: 2, k: 1);
T(id: 3, k: 2);
T(id: 4, k: null);
P(k: 1, v: 5);
P(k: 1, v: 6);
P(k: 2, v: 7);
@OrderBy(Q, "id");
Q(id:, s: Sum{ v :- P(k:, v:) }) :- T(id:, k:);
