# Test: every type a value or a table's column can be declared

Orders(id:, amount:, weight:, name:, paid:, at:, tags:, address:, extra:) :-
  orders(id:, amount:, weight:, name:, paid:, at:, tags:, address:, extra:),
  id ~ Required(Int), amount ~ Decimal(12, 2), weight ~ Float, name ~ Str, paid ~ Bool, at ~ Time,
  tags ~ [Required(Str)], address ~ {city: Str, zips: [Int]}, extra ~ {a: Num, ...};
Q(id:) :- Orders(id:, name:), id ~ Num, name ~ Str;
