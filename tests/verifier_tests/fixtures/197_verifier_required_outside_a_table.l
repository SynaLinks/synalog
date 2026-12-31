# Verifier Test: Required on a column of a rule.
# Expected Error: invalidTyping
# Expected Message: 'Required(Int)' is a type of a table's column

P(x: 1);
Q(x:) :- P(x:), x ~ Required(Int);
