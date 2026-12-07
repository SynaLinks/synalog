# A group's count of distinct values, some value of a group whose values are
# all one, and windows of the smallest so far and largest of the last two.
# Expect: rows A = [("a", 2), ("b", 1)]
# Expect: rows B = [("a", 1), ("b", 5)]
# Expect: rows W = [("a", 1, 5, 5, 5), ("a", 2, 2, 2, 5), ("a", 3, 8, 2, 8)]
V(g: "a", x: 1);
V(g: "a", x: 2);
V(g: "a", x: 1);
V(g: "b", x: 5);
@OrderBy(A, "g");
A(g:, distinct? ExactCount= x) distinct :- V(g:, x:);
U(g: "a", x: 1);
U(g: "a", x: 1);
U(g: "b", x: 5);
@OrderBy(B, "g");
B(g:, some? AnyValue= x) distinct :- U(g:, x:);
S(t: 1, x: 5);
S(t: 2, x: 2);
S(t: 3, x: 8);
@OrderBy(W, "t");
W(g: "a", t:, x:, low: CumulativeMin(x, 1, t), high2: WindowMax(x, 1, t, 1)) :- S(t:, x:);
