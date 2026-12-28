# Nodes reached from 1 in a self_loop graph, until nothing changes.
# Expect: rows R = [(1,), (2,)]
E(a: 1, b: 1);
E(a: 1, b: 2);
@Recursive(R, 5000);
@OrderBy(R, "x");
R(x: 1) distinct;
R(x: b) distinct :- R(x: a), E(a:, b:);
