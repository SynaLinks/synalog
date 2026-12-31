# Verifier Test: a list type on a column of a rule.
# Expected Error: invalidTyping
# Expected Message: '[Int]' is a type of a table's column

P(x: [1]);
Q(x:) :- P(x:), x ~ [Int];
