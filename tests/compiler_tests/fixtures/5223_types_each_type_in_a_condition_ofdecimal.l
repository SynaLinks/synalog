# Test: A Decimal column in a condition. (from tests/programs/types/each_type_in_a_condition.l)
# Table: orders(id: Int, amount: Decimal(12, 2), weight: Float, name: Str, paid: Bool, placed: Time) = [(1, "2.50", 1.5, "ann", True, "2024-01-01 10:00:00"), (2, "10.25", 0.25, "bob", False, "2024-01-02 11:30:00"), (3, "0.25", None, "ann", None, "2024-02-01 00:00:00")]

Orders(id:, amount:, weight:, name:, paid:, placed:) :-
  orders(id:, amount:, weight:, name:, paid:, placed:),
  id ~ Required(Int), amount ~ Decimal(12, 2), weight ~ Float, name ~ Str, paid ~ Bool, placed ~ Time;
@OrderBy(OfInt, "id");
OfInt(id:) :- Orders(id:), id > 1;
@OrderBy(OfDecimal, "id");
@OrderBy(OfFloat, "id");
OfFloat(id:) :- Orders(id:, weight:), weight < 1;
@OrderBy(OfStr, "id");
OfStr(id:) :- Orders(id:, name:), name == "ann";
@OrderBy(OfBool, "id");
OfBool(id:) :- Orders(id:, paid:), paid;
@OrderBy(OfTime, "id");
OfTime(id:) :- Orders(id:, placed:), ToString(placed) >= "2024-01-02";
OfDecimal(id:) :- Orders(id:, amount:), amount > 0.25;
