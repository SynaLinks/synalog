# A minus before a call negates the call's value, in a head and in a body.
# Expect: rows A = [(-3, -3, -2, 4)]
T(x: -3);
A(a: -Abs(x), b:, c: -Abs(x) + 1, d: 1 - -Abs(x)) :- T(x:), b == -Abs(x);
