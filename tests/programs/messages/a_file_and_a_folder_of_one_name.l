# A file whose whole path ends another's: no folder tells its predicates apart.
# Expect: error Import paths equal modulo _ and /: rename one of the files.
import north.sales.P;
import sales.S;
Q(x:) :- P(x:), S(x:);
