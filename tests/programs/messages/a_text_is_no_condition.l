# A text alone in a body.
# Expect: error Write a predicate 'P(x:)', a comparison 'x > 1', or 'x in [1, 2]'
P(x: 1);
Q(x:) :- P(x:), "a";
