# The remainder of decimals, of integers, and of one by the other.
# Table: n(id: Int, d: Decimal(12, 2), e: Decimal(10, 1), i: Int) = [(1, "7.50", "0.2", 2), (2, "-7.50", "2.0", 2), (3, "7.50", "0.0", 0), (4, "3.00", "-2.0", -1)]
# Expect: valid
# Expect: rows Mixed = [(1, 1.5, 0.1), (2, -1.5, -1.5), (3, None, None), (4, 0, 1)]
# Expect: rows Turned = [(1, 2, 0), (2, 2, 0), (3, 0, None), (4, -1, -1)]
# Expect: rows Least = [(0, -2, 7)]
N(id:, d:, e:, i:) :- n(id:, d:, e:, i:),
  id ~ Int, d ~ Decimal(12, 2), e ~ Decimal(10, 1), i ~ Int;

@OrderBy(Mixed, "id");
Mixed(id:, by_integer: d % i, by_decimal: d % e) :- N(id:, d:, e:, i:);

@OrderBy(Turned, "id");
Turned(id:, by_decimal: i % d, by_other: i % e) :- N(id:, d:, e:, i:);

Edge(least: -9223372036854775807 - 1, greatest: 9223372036854775807, one: -1);
Least(by_minus_one: least % one, by_three: least % 3, by_ten: greatest % 10) :- Edge(least:, greatest:, one:);
