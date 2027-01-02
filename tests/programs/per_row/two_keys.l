# A subquery tied to its row by two equalities.
# Expect: rows Q = [(1, None, None), (2, 5, 12), (3, None, None), (4, None, None)]
T(id: 1, k: 2, g: 1);
T(id: 2, k: 1, g: 1);
T(id: 3, k: 3, g: 3);
T(id: 4, k: 3, g: null);
P(a: 1, b: 1, v: 5);
P(a: 2, b: 3, v: 6);
P(a: 1, b: 2, v: 7);
@OrderBy(Q, "id");
Q(id:, two: Sum{ v :- P(a: k, b: g, v:) }, same: Sum{ v :- P(a:, v:), a == k, a == g }) :- T(id:, k:, g:);
