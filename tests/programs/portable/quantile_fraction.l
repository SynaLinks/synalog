# Quantile's fraction is a number literal from 0 to 1: any other is refused
# when compiling, a column's value as well; without one, the verifier refuses.
# Expect: compile-error Above Quantile's fraction is a number from 0 to 1
# Expect: compile-error Below Quantile's fraction is a number from 0 to 1
# Expect: compile-error Computed Quantile's fraction is a number from 0 to 1
V(x: 1);
V(x: 2);
P150(x) = Quantile(x, 1.5);
Minus(x) = Quantile(x, -0.5);
Twice(x) = Quantile(x, 0.25 * 2);
Above(p? P150= x) distinct :- V(x:);
Below(p? Minus= x) distinct :- V(x:);
Computed(p? Twice= x) distinct :- V(x:);
