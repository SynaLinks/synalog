# A subquery in a subquery.
# Expect: rows Q = [(1, 6), (2, 6), (3, 1)]
T(id: 1, k: 1);
T(id: 2, k: 1);
T(id: 3, k: 2);
T(id: 4, k: null);
P(k: 1, v: 5);
P(k: 1, v: 6);
P(k: 2, v: 7);
@OrderBy(Q, "id");
Q(id:, s: Sum{ n :- P(k: j, v:), j >= k, n == Sum{ 1 :- P(v: w), w >= v } }) :- T(id:, k:), k is not null;
