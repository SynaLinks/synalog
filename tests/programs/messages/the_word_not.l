# `not` for a negation.
# Expect: error For 'not', write '~' before a predicate
P(x: 1);
Q(x:) :- P(x:), not P(x:);
