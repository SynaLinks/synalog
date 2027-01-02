# Verifier Test: @OrderBy a predicate that does not exist
# Expected Error: DirectiveError.invalidDirective
# Expected Message: @OrderBy(Nope): undefined predicate 'Nope': not defined and not a built-in

# ERROR: Nope is not defined
@OrderBy(Nope, "x");
V(x:) :- x in [1, 2];
