# 9223372036854775807 + 1 is no 64-bit integer: the program stops, it gives no other number.
# Expect: valid
# Expect: run-error Q verflow
P(a: ToInt64(9223372036854775807), b: ToInt64(1), c: ToInt64(2));
Q(x: a + b) :- P(a:, b:, c:);
