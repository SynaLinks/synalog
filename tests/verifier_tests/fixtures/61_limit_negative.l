# Verifier Test: a negative @Limit
# Expected Error: DirectiveError.invalidDirective
# Expected Message: @Limit(V): the limit must be a whole number of rows, 0 or more

# ERROR: the limit is 0 or more
@Limit(V, -1);
V(x:) :- x in [1, 2];
