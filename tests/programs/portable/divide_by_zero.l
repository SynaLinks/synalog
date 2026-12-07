# Division by zero is null on every engine, as SafeDivide was.
# Expect: rows T = [(None, 2.5)]
T(zero: 1 / 0, half: 5 / 2);
