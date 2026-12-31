# Verifier Test: a built-in with an argument too many.
# Expected Error: arityMismatch
# Expected Message: 'Range' takes 1 argument, not 2

Q(x:) :- x in Range(3, 5);
