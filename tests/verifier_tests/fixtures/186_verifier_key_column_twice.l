# Verifier Test: a key that names a column twice.
# Expected Error: invalidDirective
# Expected Message: @Key(P): 'x' is named twice

P(x: 1);
@Key(P, "x", "x");
