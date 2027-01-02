# Verifier Test: Refused: arity inconsistent.
# Expected Error: ArityError.unknownColumn
# Expected Message: Unknown column 'z' for predicate 'N'
#
# (from tests/programs/verifier2/error_arity_inconsistent.l)

E(a: 1, b: 2);
E(a: 2, b: 3);
N(n: 1, s: "x");
N(n: 2, s: "y");
N(n: 3, s: "z");
Q(n:) :- N(n:, s:, z:);
