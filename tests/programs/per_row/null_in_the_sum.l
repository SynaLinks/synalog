# A null of the row that each value summed is computed of.
# Expect: rows Q = [(1, 18.0), (2, 13.0)]
T(id: 1, k: null);
T(id: 2, k: 1);
P(v: 5);
P(v: 6);
@OrderBy(Q, "id");
Q(id:, s: Sum{ v + Coalesce(k, 3.5) :- P(v:) }) :- T(id:, k:);
