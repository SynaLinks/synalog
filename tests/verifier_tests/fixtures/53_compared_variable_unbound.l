# Verifier Test: a variable only compared, never bound
# Expected Error: SafetyError.unboundComparedVar
# Expected Message: Unbound variable 'x': it is tested (compared, negated, matched) but never given a value in: V(y:) :- y in [1, 2], x > 2
#
# A comparison filters rows; it gives x no value.

# ERROR: x has no value to compare
V(y:) :- y in [1, 2], x > 2;
