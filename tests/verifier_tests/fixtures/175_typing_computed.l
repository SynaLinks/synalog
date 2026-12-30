# Verifier Test: a column's type given to a computed value.
# Expected Error: invalidTyping

T(x:) :- t(x:);
P(y:) :- T(x:), y == x + 1, y ~ Int;
