# A decimal, a float and an integer added up: 2.5 + 10.25 + 0.25, 1.5 + 0.25
# without the null, 1 + 2 + 3.
# Expect: valid
# Expect: rows Total = [(13.0, 1.75, 6)]
# Table: orders(id: Int, amount: Decimal(12, 2), weight: Float, name: Str, paid: Bool, placed: Time) = [(1, "2.50", 1.5, "ann", True, "2024-01-01 10:00:00"), (2, "10.25", 0.25, "bob", False, "2024-01-02 11:30:00"), (3, "0.25", None, "ann", None, "2024-02-01 00:00:00")]
Orders(id:, amount:, weight:, name:, paid:, placed:) :-
  orders(id:, amount:, weight:, name:, paid:, placed:),
  id ~ Required(Int), amount ~ Decimal(12, 2), weight ~ Float, name ~ Str, paid ~ Bool, placed ~ Time;
Total(amount? += amount, weight? += weight, ids? += id) distinct :- Orders(id:, amount:, weight:);
