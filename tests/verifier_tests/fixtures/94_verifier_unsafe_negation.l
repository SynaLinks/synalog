# Verifier Test: x only appears negated.
# Expected Error: SafetyError.unboundHeadVar
# Expected Message: Unbound variable 'x' in head of rule: Allowed(x:) :- ~Banned(x:)
#
# (from tests/programs/verifier/02_unsafe_negation.l)

Banned(x: 1);
Allowed(x:) :- ~Banned(x:);
