# The greatest and the least 64-bit integers are kept to the last digit, read,
# compared, and reached by a sum, a difference and a product.
# Expect: valid
# Expect: rows Q = [(-9223372036854775807,), (9223372036854775807,)]
# Expect: rows Above = [(9223372036854775807,)]
# Expect: rows Reached = [(9223372036854775807, -9223372036854775807, 9223372036854775807)]
# Expect: rows Total = [(9223372036854775807,)]
F(x: 9223372036854775807);
F(x: -9223372036854775807);
@OrderBy(Q, "x");
Q(x:) :- F(x:);
Above(x:) :- F(x:), x > 9223372036854775806;
P(a: ToInt64(9223372036854775806), b: ToInt64(1), c: ToInt64(1317624576693539401), d: ToInt64(7));
Reached(sum: a + b, difference: -a - b, product: c * d) :- P(a:, b:, c:, d:);
G(x: 9223372036854775806);
G(x: 1);
Total(t? += x) distinct :- G(x:);
