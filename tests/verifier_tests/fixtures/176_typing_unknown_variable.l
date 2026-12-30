# Verifier Test: a type given to a variable the rule does not have.
# Expected Error: invalidTyping

T(x:) :- t(x:), y ~ Int;
