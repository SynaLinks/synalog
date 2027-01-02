# Equal lists are one key, one value counted, and join.
# Expect: rows Q = [(3, 1, 1)]
L(l: [1], v: 1);
L(l: [1.0], v: 2);
M(l: [1.0]);
Total(l:, t? += v) distinct :- L(l:, v:);
Kinds(n? Count= l) distinct :- L(l:);
Joined(n? += 1) distinct :- One(l:), M(l:);
One(l: [1]);
Q(t:, n:, joined:) :- Total(t:), Kinds(n:), Joined(n: joined);
