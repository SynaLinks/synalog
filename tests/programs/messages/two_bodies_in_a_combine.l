# A combine with two `:-`.
# Expect: error String should have been split by :- in 1 or 2 pieces
P(x: 1);
Q(x: Sum{x :- P(x:) :- P(x:)});
