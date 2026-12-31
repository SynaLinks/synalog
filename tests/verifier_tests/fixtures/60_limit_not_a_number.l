# Verifier Test: @Limit with a string
# Expected Error: DirectiveError.invalidDirective
# Expected Message: @Limit(V): the limit must be a whole number of rows, 0 or more

# ERROR: the limit is a number of rows
@Limit(V, "two");
V(x:) :- x in [1, 2];
