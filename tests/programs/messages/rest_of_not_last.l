# `..r` before another field.
# Expect: error Field ..<rest_of> must go last
P(a: 1, b: 2);
Q(a:, ..r) :- P(..r, a:);
