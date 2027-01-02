# Verifier Test: a key that is a number.
# Expected Error: invalidDirective
# Expected Message: @Key(P): each argument is a column name, as a string

P(x: 1);
@Key(P, 1);
