# Every list of L is in M.
# Expect: rows Q = []
L(l: [1]);
M(l: [1.0]);
Q(k: 1) :- L(l:), ~M(l:);
