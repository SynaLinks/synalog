# Test: Num and Str declared inside a list and a record. (from tests/programs/types/a_type_outside_a_table.l)

F(n: 1, s: "a", b: true);
F(n: 2, s: "b", b: false);
F(n: 3, s: null, b: null);
@OrderBy(Q, "n");
Q(n:, s:, b:) :- F(n:, s:, b:), n ~ Num, s ~ Str, b ~ Bool;
G(l: [1, 2, 3], r: {t: "x"});
Held(total: Sum{x :- x in l}, t: r.t) :- G(l:, r:), l ~ [Num], r ~ {t: Str};
