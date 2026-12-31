# What follows `limit` is one number.
# Expect: error write what follows 'limit' without parentheses
P(x: 1);
Q(x:) limit (3) (4) :- P(x:);
