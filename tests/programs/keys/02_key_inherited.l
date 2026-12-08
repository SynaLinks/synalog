# A rule reading a keyed rule keeps the key the same way.
# Expect: rows Big = [("p1", 10), ("p3", 7)]
@Key(Payments, "ref");
Payments(ref: "p1", merchant: "acme", amount: 10);
Payments(ref: "p2", merchant: "acme", amount: -3);
Payments(ref: "p3", merchant: "zeta", amount: 7);
Payments(ref: null, merchant: "zeta", amount: 4);
Paid(id: ref, amount:) distinct :- Payments(ref:, amount:), amount > 0;
@OrderBy(Big, "id");
Big(id:, amount:) distinct :- Paid(id:, amount:), amount > 5;
