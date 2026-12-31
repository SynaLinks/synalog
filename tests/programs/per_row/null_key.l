# A null key that equals a null (`is`), and one a value is computed of.
# Expect: rows Q = [(1, 5, 18.0), (2, 6, 13.0)]
T(id: 1, k: null);
T(id: 2, k: 1);
P(k: null, v: 5);
P(k: 1, v: 6);
@OrderBy(Q, "id");
Q(id:, s: Sum{ v :- P(k: j, v:), j is k }, c: Sum{ v + Coalesce(k, 3.5) :- P(v:) }) :- T(id:, k:);
