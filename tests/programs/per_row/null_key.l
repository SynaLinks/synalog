# A null key that equals a null (`is`).
# Expect: rows Q = [(1, 5), (2, 6)]
T(id: 1, k: null);
T(id: 2, k: 1);
P(k: null, v: 5);
P(k: 1, v: 6);
@OrderBy(Q, "id");
Q(id:, s: Sum{ v :- P(k: j, v:), j is k }) :- T(id:, k:);
