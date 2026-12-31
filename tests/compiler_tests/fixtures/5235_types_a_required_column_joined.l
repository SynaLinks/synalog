# Test: A join on a Required column. (from tests/programs/types/a_required_column_joined.l)
# Table: buyers(id: Int, name: Str) = [(1, "ann"), (2, "bob"), (3, "cid")]
# Table: buys(buyer: Int, item: Str) = [(1, "pen"), (2, "ink"), (None, "cap")]

Buyers(id:, name:) :- buyers(id:, name:), id ~ Required(Int), name ~ Required(Str);
Buys(buyer:, item:) :- buys(buyer:, item:), buyer ~ Int, item ~ Required(Str);
@OrderBy(Q, "name");
Without(name:) :- Buyers(id:, name:), ~Buys(buyer: id);
Q(name:, item:) :- Buyers(id:, name:), Buys(buyer: id, item:);
