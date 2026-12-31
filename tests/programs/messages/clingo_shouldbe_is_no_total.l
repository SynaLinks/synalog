# `shouldbe` marks a rule that computes no total.
# Expect: run-error Q A 'shouldbe' rule is a total to make least or greatest
X(a: 1);
X(a: 2);
B(a:) shouldbe :- X(a:);
@ConstrainedSearch(Q, models_limit: 5);
Q() = Clingo(["X", "B"], []);
