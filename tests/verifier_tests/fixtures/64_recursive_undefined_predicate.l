# Verifier Test: @Recursive about a predicate that does not exist
# Expected Error: DirectiveError.invalidDirective
# Expected Message: @Recursive(Nope): undefined predicate 'Nope': not defined and not a built-in

# ERROR: Nope is not defined
@Recursive(Nope, 5);
V(x:) :- x in [1, 2];
