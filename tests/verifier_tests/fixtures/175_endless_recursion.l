# Verifier Test: Refused: a recursion until nothing changes that never ends.
# Expected Error: RecursionError.endlessRecursion

@Recursive(N, -1);
N(x: 1) distinct;
N(x: y + 1) distinct :- N(x: y);
