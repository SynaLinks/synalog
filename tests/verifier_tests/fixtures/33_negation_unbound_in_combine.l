# Verifier Test: Unbound Variable In Negated Subquery
# Expected Error: SafetyError.unsafeNegation
# Expected Message: Unsafe negation: variable 'y' only appears negated in: Test(x) :- A(x), ~B(x, y)
#
# Variable 'y' is used inside a negated combine but not bound positively.


A(x) :- x in Range(10);
B(x, y) :- x in Range(5), y == x * 2;

# ERROR: 'y' in negation is not bound by positive predicate
Test(x) :- A(x), ~B(x, y);
