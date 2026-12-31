# A disjunction in a combine, checked and compiled: the same message.
# Expect: error A disjunction inside a negation or a combine is not supported
# Expect: compile-error Q A disjunction inside a negation or a combine is not supported
A(x: 1);
B(x: 2);
Q(v:) :- v == Sum{x :- A(x:) | B(x:)};
