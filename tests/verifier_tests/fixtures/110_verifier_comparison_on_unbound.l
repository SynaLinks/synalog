# Verifier Test: x is only compared, never bound.
# Expected Error: SafetyError.unboundComparedVar
# Expected Message: Unbound variable 'x': it is tested (compared, negated, matched) but never given a value in: V(y:) :- y in [1], x > 2
#
# (from tests/programs/verifier/31_comparison_on_unbound.l)

V(y:) :- y in [1], x > 2;
