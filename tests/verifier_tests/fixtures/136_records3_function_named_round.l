# Verifier Test: A function may not take a built-in function's name.
# Expected Error: ReservedError.reservedPredicate
# Expected Message: Reserved predicate name 'Round': it is a built-in function and cannot be redefined
#
# (from tests/programs/records3/function_named_round.l)

Round(x) = Floor(x + 0.5);
Q(v: Round(2.5));
