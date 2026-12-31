# Verifier Test: a column's type given to a computed value.
# Expected Error: invalidTyping
# Expected Message: Invalid type: 'Int' is a type of a table's column

T(x:) :- t(x:);
P(y:) :- T(x:), y == x + 1, y ~ Int;
