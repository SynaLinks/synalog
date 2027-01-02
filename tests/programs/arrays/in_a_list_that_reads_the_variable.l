# A variable already read from a table is compared to a list written from it.
# Expect: rows Q = [(1, 1), (2, 1)]
V(x: 1);
V(x: 2);
@OrderBy(Q, "x");
Q(x:, n? += 1) distinct :- V(x:), x in [x, 7];
