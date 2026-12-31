# A type is no condition: the null of a column declared Bool or Float stays,
# and `Required` removes nothing either.
# Expect: valid
# Expect: rows Paid = [(1, 1.5, True), (2, 0.25, False), (3, None, None)]
# Table: orders(id: Int, amount: Decimal(12, 2), weight: Float, name: Str, paid: Bool, placed: Time) = [(1, "2.50", 1.5, "ann", True, "2024-01-01 10:00:00"), (2, "10.25", 0.25, "bob", False, "2024-01-02 11:30:00"), (3, "0.25", None, "ann", None, "2024-02-01 00:00:00")]
Orders(id:, amount:, weight:, name:, paid:, placed:) :-
  orders(id:, amount:, weight:, name:, paid:, placed:),
  id ~ Required(Int), amount ~ Decimal(12, 2), weight ~ Float, name ~ Str, paid ~ Bool, placed ~ Time;
@OrderBy(Paid, "id");
Paid(id:, weight:, paid:) :- Orders(id:, weight:, paid:);
