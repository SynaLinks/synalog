# Verifier Test: a type given to a variable the rule does not have.
# Expected Error: invalidTyping
# Expected Message: Invalid type: 'y ~ Int' gives a type to a variable the rule does not have: read 'y' from a predicate, or fix its name, in: T(x:) :- t(x:), y ~ Int

T(x:) :- t(x:), y ~ Int;
