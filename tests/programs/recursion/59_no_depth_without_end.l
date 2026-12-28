# A recursion always has a depth: until nothing changes (-1) may never come,
# as here, where every step makes a new row.
# Expect: error the depth is a whole number of steps, 1 or more
# Expect: compile-error N the depth is a whole number of steps, 1 or more
@Recursive(N, -1);
N(x: 1) distinct;
N(x: y + 1) distinct :- N(x: y);
