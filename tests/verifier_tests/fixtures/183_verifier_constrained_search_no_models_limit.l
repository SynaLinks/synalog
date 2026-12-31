# Verifier Test: a search limited in time only.
# Expected Error: invalidDirective
# Expected Message: @ConstrainedSearch(M): models_limit is needed, a whole number of models, 1 or more

P(x: 1);
@ConstrainedSearch(M, time_limit: 5);
M() = Clingo(["P"], []);
