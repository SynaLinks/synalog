# @Key names a column twice.
# Expect: error @Key(P): 'x' is named twice
P(x: 1);
@Key(P, "x", "x");
