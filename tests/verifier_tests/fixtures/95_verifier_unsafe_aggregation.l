# Verifier Test: v is aggregated but bound by nothing.
# Expected Error: SafetyError.unsafeAggregation
# Expected Message: Unsafe aggregation: variable 'v' not bound outside aggregate in: Total(t? += v) distinct :- Item(x:)
#
# (from tests/programs/verifier/04_unsafe_aggregation.l)

Item(x:) :- x in [1, 2];
Total(t? += v) distinct :- Item(x:);
