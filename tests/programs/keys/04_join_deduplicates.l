# A join may repeat a keyed row: a distinct rule over it removes duplicates.
# Expect: rows Seen = [("p1",), ("p3",)]
@Key(Payments, "ref");
Payments(ref: "p1", merchant: "acme", amount: 10);
Payments(ref: "p2", merchant: "acme", amount: -3);
Payments(ref: "p3", merchant: "zeta", amount: 7);
Payments(ref: null, merchant: "zeta", amount: 4);
Tag(merchant: "acme", tag: "a");
Tag(merchant: "acme", tag: "b");
Tag(merchant: "zeta", tag: "c");
@OrderBy(Seen, "ref");
Seen(ref:) distinct :- Payments(ref:, merchant:, amount:), Tag(merchant:), amount > 5;
