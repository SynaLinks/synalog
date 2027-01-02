# @Iteration does not say what to repeat.
# Expect: compile-error Q Iteration must specify list of predicates
P(x: 1);
Q(x:) :- P(x:);
@Iteration(Q, repetitions: 3);
