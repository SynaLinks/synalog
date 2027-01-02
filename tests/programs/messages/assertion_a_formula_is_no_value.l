# A comparison is given to max.
# Expect: error is a formula, not a value
P(x: 1);
@Assert(P, s: '∀ x, P x → max (x = 1) 2 = 2');
