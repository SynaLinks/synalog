# A limit that does not exist.
# Expect: error 'tries' is not a limit
P(x: 1);
@ConstrainedSearch(M, models_limit: 5, tries: 3);
M() = Clingo(["P"], []);
