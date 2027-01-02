# Test: The limits of 64 bits reached by a sum, a difference and a product. (from tests/programs/limits/the_greatest_and_the_least.l)

F(x: 9223372036854775807);
F(x: -9223372036854775807);
@OrderBy(Q, "x");
Q(x:) :- F(x:);
Above(x:) :- F(x:), x > 9223372036854775806;
P(a: ToInt64(9223372036854775806), b: ToInt64(1), c: ToInt64(1317624576693539401), d: ToInt64(7));
G(x: 9223372036854775806);
G(x: 1);
Total(t? += x) distinct :- G(x:);
Reached(sum: a + b, difference: -a - b, product: c * d) :- P(a:, b:, c:, d:);
