# @OrderBy a predicate that does not exist.
# Expect: error @OrderBy(Nope): undefined predicate 'Nope'
@OrderBy(Nope, "x");
V(x:) :- x in [1, 2];
