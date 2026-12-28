# A counter without a bound makes a new row at every step: recursing until
# nothing changes (-1) is refused, by check and by compile.
# Expect: error may never end
# Expect: compile-error N may never end
@Recursive(N, -1);
N(x: 1) distinct;
N(x: y + 1) distinct :- N(x: y);
