# Verifier Test: Refused: unbound head.
# Expected Error: SafetyError.unboundHeadVar
# Expected Message: Unbound variable 'z' in head of rule: Q(n:, z:) :- N(n:)
#
# (from tests/programs/verifier2/error_unbound_head.l)

E(a: 1, b: 2);
E(a: 2, b: 3);
N(n: 1, s: "x");
N(n: 2, s: "y");
N(n: 3, s: "z");
Q(n:, z:) :- N(n:);
