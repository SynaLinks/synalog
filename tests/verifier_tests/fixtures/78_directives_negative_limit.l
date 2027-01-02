# Verifier Test: A negative limit.
# Expected Error: DirectiveError.invalidDirective
# Expected Message: @Limit(V): the limit must be a whole number of rows, 0 or more
#
# (from tests/programs/directives/16_negative_limit.l)

@Limit(V, -1);
V(x:) :- x in [1, 2];
