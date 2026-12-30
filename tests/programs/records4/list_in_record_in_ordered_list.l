# Lists in records, in an ordered list, in a record: each keeps its type.
# Expect: rows O = [(0, "x"), (1, "w")]
F(m: 0, p: 0, q: "A", a: Split("x,y", ","));
F(m: 0, p: 1, q: "B", a: Split("z", ","));
F(m: 1, p: 0, q: "A", a: Split("w", ","));
W(m:, l? Array= p -> {q:, a:}) distinct :- F(m:, p:, q:, a:);
V() Array= m -> {i: m, l:} :- W(m:, l:);
@OrderBy(O, "i");
O(i:, z:) :- w in V(), i == w.i, e in w.l, e.q == "A", z == Element(e.a, 0);
