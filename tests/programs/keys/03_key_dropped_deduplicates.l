# Without its key column, a distinct rule removes duplicates: one row a
# merchant.
# Expect: rows Merchants = [("acme",), ("zeta",)]
@Key(Payments, "ref");
Payments(ref: "p1", merchant: "acme", amount: 10);
Payments(ref: "p2", merchant: "acme", amount: -3);
Payments(ref: "p3", merchant: "zeta", amount: 7);
Payments(ref: null, merchant: "zeta", amount: 4);
@OrderBy(Merchants, "merchant");
Merchants(merchant:) distinct :- Payments(merchant:);
