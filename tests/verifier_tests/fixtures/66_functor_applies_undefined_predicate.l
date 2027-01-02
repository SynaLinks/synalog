# Verifier Test: a functor applying an undefined predicate
# Expected Error: FunctorError.invalidFunctor
# Expected Message: Functor OddCount: undefined predicate 'Countt': not defined and not a built-in

All(c:) :- c in [1, 2, 3];
Odd(c:) :- c in [1, 3];

# ERROR: Countt is not defined
OddCount := Countt(All: Odd);
