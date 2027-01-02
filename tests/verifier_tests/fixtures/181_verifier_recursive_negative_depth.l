# Verifier Test: a recursion of fewer than one step.
# Expected Error: invalidDirective
# Expected Message: @Recursive(R): the depth is a whole number of steps, 1 or more

E(a: 1, b: 2);
@Recursive(R, -1);
R(x: 1) distinct;
R(x: b) distinct :- R(x: a), E(a:, b:);
