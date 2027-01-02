# Verifier Test: Refused: undefined predicate suggestion.
# Expected Error: UndefinedError.undefinedPredicate
# Expected Message: Undefined predicate 'NN': not defined and not a built-in
#
# (from tests/programs/verifier2/error_undefined_predicate_suggestion.l)

E(a: 1, b: 2);
E(a: 2, b: 3);
N(n: 1, s: "x");
N(n: 2, s: "y");
N(n: 3, s: "z");
Q(n:) :- NN(n:);
