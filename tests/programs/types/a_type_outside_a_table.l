# `Num`, `Str` and `Bool` are written in any rule, on a value of facts too, a
# list or a record of them included. They filter nothing.
# Expect: valid
# Expect: rows Q = [(1, "a", True), (2, "b", False), (3, None, None)]
# Expect: rows Held = [(6, "x")]
F(n: 1, s: "a", b: true);
F(n: 2, s: "b", b: false);
F(n: 3, s: null, b: null);
@OrderBy(Q, "n");
Q(n:, s:, b:) :- F(n:, s:, b:), n ~ Num, s ~ Str, b ~ Bool;
G(l: [1, 2, 3], r: {t: "x"});
Held(total: Sum{x :- x in l}, t: r.t) :- G(l:, r:), l ~ [Num], r ~ {t: Str};
