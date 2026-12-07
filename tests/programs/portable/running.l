# Running and windowed aggregates, per group in an order.
# Expect: rows R = [("a", 1, 5, 5, 5, 5, 5), ("a", 2, 2, 7, 5, 7, 2), ("a", 3, 8, 15, 8, 10, 2), ("b", 1, 4, 4, 4, 4, 4)]
V(g: "a", t: 1, x: 5);
V(g: "a", t: 2, x: 2);
V(g: "a", t: 3, x: 8);
V(g: "b", t: 1, x: 4);
@OrderBy(R, "g", "t");
R(g:, t:, x:, total: CumulativeSum(x, g, t), top: CumulativeMax(x, g, t), last2: WindowSum(x, g, t, 1), low2: WindowMin(x, g, t, 1)) :- V(g:, t:, x:);
