# Verifier Test: a limit on a predicate that calls no solver.
# Expected Error: invalidDirective
# Expected Message: @ConstrainedSearch(P): no rule of 'P' calls Clingo

@ConstrainedSearch(P, models_limit: 5);
P(x: 1);
