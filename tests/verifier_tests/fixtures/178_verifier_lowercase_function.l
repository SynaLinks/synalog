# Verifier Test: a function written in lower case.
# Expected Error: undefinedPredicate
# Expected Message: Undefined function 'upper': not defined and not a built-in; did you mean 'Upper'?

Q(x: upper(s)) :- s in ["a"];
