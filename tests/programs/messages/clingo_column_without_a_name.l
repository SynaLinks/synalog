# The solver reads columns by their names.
# Expect: run-error Q 'X' has no named columns
X(1);
Z(b: 1) :- X(1);
@ConstrainedSearch(Q, models_limit: 5);
Q() = Clingo(["X", "Z"], []);
