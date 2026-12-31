# Test: An aggregating head needs distinct. (from tests/programs/verifier/24_aggregate_without_distinct.l)
# Expected Message: Aggregation appears in a non-distinct predicate
V(x:) :- x in [1, 2];
Total(t? += x) :- V(x:);
