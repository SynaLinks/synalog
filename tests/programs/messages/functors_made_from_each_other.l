# Two functor results each need the other first.
# Expect: error Could not resolve Make order for: A, B
P(x: 1);
F(x:) :- P(x:);
A := F(P: B);
B := F(P: A);
