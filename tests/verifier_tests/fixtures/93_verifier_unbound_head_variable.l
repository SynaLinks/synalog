# Verifier Test: y gets no value.
# Expected Error: SafetyError.unboundHeadVar
# Expected Message: Unbound variable 'y' in head of rule: Total(x:, y:) :- x in [1, 2]
#
# (from tests/programs/verifier/01_unbound_head_variable.l)

Total(x:, y:) :- x in [1, 2];
