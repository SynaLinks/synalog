# A join on columns declared Required: a null on the other side matches none.
# Expect: valid
# Expect: rows Q = [("ann", "pen"), ("bob", "ink")]
# Expect: rows Without = [("cid",)]
# Table: buyers(id: Int, name: Str) = [(1, "ann"), (2, "bob"), (3, "cid")]
# Table: buys(buyer: Int, item: Str) = [(1, "pen"), (2, "ink"), (None, "cap")]
Buyers(id:, name:) :- buyers(id:, name:), id ~ Required(Int), name ~ Required(Str);
Buys(buyer:, item:) :- buys(buyer:, item:), buyer ~ Int, item ~ Required(Str);
@OrderBy(Q, "name");
Q(name:, item:) :- Buyers(id:, name:), Buys(buyer: id, item:);
Without(name:) :- Buyers(id:, name:), ~Buys(buyer: id);
