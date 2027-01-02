# Verifier Test: a limit that does not exist.
# Expected Error: invalidDirective
# Expected Message: @ConstrainedSearch(M): 'tries' is not a limit

P(x: 1);
@ConstrainedSearch(M, models_limit: 5, tries: 3);
M() = Clingo(["P"], []);
