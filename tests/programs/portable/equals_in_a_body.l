# `x = value` in a body binds `x`, on every engine: a constant, an expression
# and an aggregate.
# Expect: rows N = [(4017, 1, 4018, 2), (5100, 1, 5101, 2)]
Card(bin: 4017);
Card(bin: 5100);
@OrderBy(N, "bin");
N(bin:, one:, next:, n:) :- Card(bin:), one = 1, next = bin + one, n = Count{b :- Card(bin: b)};
