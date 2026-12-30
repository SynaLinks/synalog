# A functor argument naming an undefined predicate.
# Expect: error Functor Fewer: undefined predicate 'Nope'
All(c:) :- c in [1, 2, 3];
Count(n? += 1) distinct :- All(c:);
Fewer := Count(All: Nope);
