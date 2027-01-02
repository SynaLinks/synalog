# A negated disjunction, compiled without the check: the same message.
# Expect: compile-error Q A disjunction inside a negation or a combine is not supported
A(x: 1);
B(x: 2);
Q(x:) :- A(x:), ~(A(x:) | B(x:));
