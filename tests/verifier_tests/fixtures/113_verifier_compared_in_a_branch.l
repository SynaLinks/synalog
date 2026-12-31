# Verifier Test: x is compared in one branch of a disjunction and bound by nothing.
# Expected Error: SafetyError.unboundComparedVar
# Expected Message: Unbound variable 'x': it is tested (compared, negated, matched) but never given a value in: V(y:) :- y in [1, 2], (y > 1 | x < 0)
#
# (from tests/programs/verifier/37_compared_in_a_branch.l)

V(y:) :- y in [1, 2], (y > 1 | x < 0);
