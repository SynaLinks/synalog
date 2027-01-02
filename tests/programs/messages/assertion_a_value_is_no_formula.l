# A sum is stated as if it were true or false.
# Expect: error is a value, not a formula: compare it
P(x: 1);
@Assert(P, s: '∀ x, P x → x + 1');
