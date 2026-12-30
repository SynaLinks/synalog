# @Ground of an undefined predicate.
# Expect: error @Ground(Nope): undefined predicate 'Nope'
@Ground(Nope);
V(x:) :- x in [1, 2];
