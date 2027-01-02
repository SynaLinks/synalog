# A null is last in the order of a window or of an aggregate.
# Expect: rows R = [(None, 1, 7), (1, 2, 2), (2, 4, 6)]
# Expect: rows A = [(2, 4, 1)]
V(t: 1, x: 2);
V(t: 2, x: 4);
V(t: null, x: 1);
@OrderBy(R, "x");
R(t:, x:, total: CumulativeSum(x, 1, t)) :- V(t:, x:);
Rows(l? Array= t -> x) distinct :- V(t:, x:);
A(first: Element(l, 0), second: Element(l, 1), last: Element(l, 2)) :- Rows(l:);
