# @Iteration repeats an empty list.
# Expect: compile-error Q Iteration must specify list of predicates
P(x: 1);
Q(x:) :- P(x:);
@Iteration(Q, predicates: [], repetitions: 3);
