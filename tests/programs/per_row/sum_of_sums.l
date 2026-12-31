# A subquery per row, summed per key.
# Expect: rows Q = [(1, 36, 2), (2, 7, 1)]
T(id: 1, k: 1);
T(id: 2, k: 1);
T(id: 3, k: 2);
T(id: 4, k: null);
P(k: 1, v: 5);
P(k: 1, v: 6);
P(k: 2, v: 7);
@OrderBy(Q, "k");
Q(k:, total? += Sum{ v :- P(k: j, v:), j >= k }, n? += 1) distinct :- T(k:), k is not null;
