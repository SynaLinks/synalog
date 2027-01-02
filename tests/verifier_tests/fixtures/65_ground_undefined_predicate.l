# Verifier Test: @Ground a predicate that does not exist
# Expected Error: DirectiveError.invalidDirective
# Expected Message: @Ground(Nope): undefined predicate 'Nope': not defined and not a built-in

# ERROR: Nope is not defined
@Ground(Nope);
V(x:) :- x in [1, 2];
