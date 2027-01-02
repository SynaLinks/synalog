# Verifier Test: @Limit a predicate that does not exist
# Expected Error: DirectiveError.invalidDirective
# Expected Message: @Limit(Nope): undefined predicate 'Nope': not defined and not a built-in

# ERROR: Nope is not defined
@Limit(Nope, 2);
V(x:) :- x in [1, 2];
