# A decimal divided keeps its fraction: 2.5 / 1, 10.25 / 2 and 0.25 / 3.
# Expect: valid
# Expect: rows Rate = [(1, 2.5), (2, 5.125), (3, 0.08333333333333333)]
# Table: orders(id: Int, amount: Decimal(12, 2), weight: Float, name: Str, paid: Bool, placed: Time) = [(1, "2.50", 1.5, "ann", True, "2024-01-01 10:00:00"), (2, "10.25", 0.25, "bob", False, "2024-01-02 11:30:00"), (3, "0.25", None, "ann", None, "2024-02-01 00:00:00")]
Orders(id:, amount:, weight:, name:, paid:, placed:) :-
  orders(id:, amount:, weight:, name:, paid:, placed:),
  id ~ Required(Int), amount ~ Decimal(12, 2), weight ~ Float, name ~ Str, paid ~ Bool, placed ~ Time;
@OrderBy(Rate, "id");
Rate(id:, rate: amount / id) :- Orders(id:, amount:);
