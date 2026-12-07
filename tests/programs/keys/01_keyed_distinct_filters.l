# A distinct rule keeping its predicate's key, renamed, with a filter and a
# computed column: its rows, a NULL key one of them (sorted last).
# Expect: rows Paid = [("p1", 10, 1000), ("p3", 7, 700), (None, 4, 400)]
@Key(Payments, "ref");
Payments(ref: "p1", merchant: "acme", amount: 10);
Payments(ref: "p2", merchant: "acme", amount: -3);
Payments(ref: "p3", merchant: "zeta", amount: 7);
Payments(ref: null, merchant: "zeta", amount: 4);
@OrderBy(Paid, "id");
Paid(id: ref, amount:, cents: amount * 100) distinct :- Payments(ref:, amount:), amount > 0;
