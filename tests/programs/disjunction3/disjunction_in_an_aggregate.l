# The message names the rule as it is written.
# Expect: error A disjunction inside a negation or a combine is not supported
A(x: 1);
B(x: 2);
Q(v:) :- v == Sum{x :- A(x:) | B(x:)};
