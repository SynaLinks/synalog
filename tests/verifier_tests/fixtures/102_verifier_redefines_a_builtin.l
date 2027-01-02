# Verifier Test: Today is a built-in concept.
# Expected Error: ReservedError.reservedPredicate
# Expected Message: Reserved predicate name 'Today': it is a built-in library predicate and cannot be redefined
#
# (from tests/programs/verifier/12_redefines_a_builtin.l)

Today(date: "2026-01-01");
