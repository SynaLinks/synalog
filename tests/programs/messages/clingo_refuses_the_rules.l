# The verifier refuses the rule too; run all the same, the solver says why.
# Expect: run-error Q Clingo refused the rules
X(a: 1);
Y(a:) :- X(a: b), a > b;
@ConstrainedSearch(Q, models_limit: 5);
Q() = Clingo(["X", "Y"], []);
