# A remainder of decimals is exact, and a power is a float, on every engine.
# Table: d(id: Int, a: Decimal(12, 2), b: Decimal(12, 2)) = [(1, "0.30", "0.10"), (2, "-7.50", "0.20"), (3, "9999999999.99", "0.07"), (4, "1.00", "0.00")]
# Expect: valid
# Expect: rows Left = [(1, 0, True), (2, -0.1, False), (3, 0, True), (4, None, None)]
# Expect: rows Power = [(1, 0.09, 0.3), (2, 56.25, -7.5)]
# Expect: rows Opposite = [(1, -0.3), (2, 7.5), (3, -9999999999.99), (4, -1)]
D(id:, a:, b:) :- d(id:, a:, b:), id ~ Int, a ~ Decimal(12, 2), b ~ Decimal(12, 2);

@OrderBy(Left, "id");
Left(id:, left: a % b, none: a % b == 0) :- D(id:, a:, b:);

@OrderBy(Power, "id");
Power(id:, square: a ^ 2, same: a ^ 1) :- D(id:, a:), id < 3;

@OrderBy(Opposite, "id");
Opposite(id:, opposite: -a) :- D(id:, a:);
