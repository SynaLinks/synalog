# The median, exact: the middle value, or between the two middle ones; nulls
# left out; null without a value.
# Requires: sqlite 3.44
# Expect: rows M = [("a", 3.0), ("b", 2.5), ("c", 5.0), ("d", None)]
V(g: "a", x: 10);
V(g: "a", x: 1);
V(g: "a", x: 3);
V(g: "b", x: 4);
V(g: "b", x: 1);
V(g: "b", x: 3);
V(g: "b", x: 2);
V(g: "c", x: 5);
V(g: "c", x: null);
V(g: "d", x: null);
@OrderBy(M, "g");
M(g:, m? Median= x) distinct :- V(g:, x:);
