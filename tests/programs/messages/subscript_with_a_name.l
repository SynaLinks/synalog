# An index with a name.
# Expect: error Array subscription must only have positional arguments
P(l: [1, 2]);
Q(x: l[a: 1]) :- P(l:);
