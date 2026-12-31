# The solver denies one predicate at a time.
# Expect: run-error Q Clingo can only deny one predicate
X(a: 1);
X(a: 2);
Y(a:) :- X(a:), ~(X(a: 1), X(a: 2));
@ConstrainedSearch(Q, models_limit: 5);
Q() = Clingo(["X", "Y"], []);
