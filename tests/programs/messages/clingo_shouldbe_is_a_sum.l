# A total to make best is a Min or a Max.
# Expect: run-error Q A 'shouldbe' rule is a 'Min' or a 'Max', not a 'Sum'
X(a: 1);
X(a: 2);
B() = Sum{ a :- X(a:) } shouldbe;
@ConstrainedSearch(Q, models_limit: 5);
Q() = Clingo(["X", "B"], []);
