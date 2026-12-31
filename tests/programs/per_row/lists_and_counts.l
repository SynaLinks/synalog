# Two subqueries of one row, a count and a list.
# Expect: rows Q = [(1, 2, [5, 6]), (2, 2, [5, 6]), (3, 1, [7])]
T(id: 1, k: 1);
T(id: 2, k: 1);
T(id: 3, k: 2);
T(id: 4, k: null);
P(k: 1, v: 5);
P(k: 1, v: 6);
P(k: 2, v: 7);
@OrderBy(Q, "id");
Q(id:, n: Count{ v :- P(k:, v:) }, l: Array{ v -> v :- P(k:, v:) }) :- T(id:, k:), k is not null;
