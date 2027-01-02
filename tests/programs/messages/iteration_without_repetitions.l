# @Iteration does not say how many times.
# Expect: compile-error Q Iteration must specify number of repetitions
P(x: 1);
Q(x:) :- P(x:);
@Iteration(Q, predicates: [P]);
