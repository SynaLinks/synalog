# Verifier Test: A misspelt predicate.
# Expected Error: UndefinedError.undefinedPredicate
# Expected Message: Undefined predicate 'Itme': not defined and not a built-in
#
# (from tests/programs/verifier/09_undefined_predicate.l)

Item(x:) :- x in [1, 2];
Total(x:) :- Itme(x:);
