# Ordered by the subquery.
# Expect: rows Q = [(3, 7), (1, 18), (2, 18)]
T(id: 1, k: 1);
T(id: 2, k: 1);
T(id: 3, k: 2);
T(id: 4, k: null);
P(k: 1, v: 5);
P(k: 1, v: 6);
P(k: 2, v: 7);
@OrderBy(Q, "s", "id");
Q(id:, s: Sum{ v :- P(k: j, v:), j >= k }) :- T(id:, k:), k is not null;
