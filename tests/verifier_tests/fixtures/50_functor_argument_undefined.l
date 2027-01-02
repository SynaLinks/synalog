# Verifier Test: a functor argument naming an undefined predicate
# Expected Error: FunctorError.invalidFunctor
# Expected Message: Functor Fewer: undefined predicate 'Nope': not defined and not a built-in
#
# Nope is not defined: the expansion would read a table named Nope.

All(c:) :- c in [1, 2, 3];
Count(n? += 1) distinct :- All(c:);

# ERROR: Nope is not defined
Fewer := Count(All: Nope);
