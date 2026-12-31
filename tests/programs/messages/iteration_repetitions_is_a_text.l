# @Iteration repeats "x" times.
# Expect: compile-error Q Iteration repetitions must be a number
P(x: 1);
Q(x:) :- P(x:);
@Iteration(Q, predicates: [P], repetitions: "x");
