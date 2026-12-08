# A page of a keyed distinct rule: its rows in order, from the offset.
# Expect: page Paid 2 1 = [("p3", 7), (None, 4)]
@Key(Payments, "ref");
Payments(ref: "p1", merchant: "acme", amount: 10);
Payments(ref: "p2", merchant: "acme", amount: -3);
Payments(ref: "p3", merchant: "zeta", amount: 7);
Payments(ref: null, merchant: "zeta", amount: 4);
@OrderBy(Paid, "id");
Paid(id: ref, amount:) distinct :- Payments(ref:, amount:), amount > 0;
