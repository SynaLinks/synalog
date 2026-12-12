# The most frequent value; of values as frequent, the least; nulls left out;
# null without a value.
# Expect: rows M = [("a", 1), ("b", 2.5), ("c", 7), ("d", None)]
# Expect: rows T = [("a", "fig"), ("b", "kiwi")]
# Expect: rows None = [(None,)]
V(g: "a", x: 3);
V(g: "a", x: 1);
V(g: "a", x: 3);
V(g: "a", x: 1);
V(g: "a", x: 2);
V(g: "a", x: null);
V(g: "b", x: 2.5);
V(g: "b", x: 4);
V(g: "b", x: 2.5);
V(g: "c", x: 7);
V(g: "d", x: null);
@OrderBy(M, "g");
M(g:, m? Mode= x) distinct :- V(g:, x:);
W(g: "a", w: "pear");
W(g: "a", w: "fig");
W(g: "a", w: "pear");
W(g: "a", w: "fig");
W(g: "a", w: "kiwi");
W(g: "a", w: null);
W(g: "b", w: "kiwi");
@OrderBy(T, "g");
T(g:, m? Mode= w) distinct :- W(g:, w:);
# Over no row: a single row, null.
None(m? Mode= x) distinct :- V(x:), x > 100;
