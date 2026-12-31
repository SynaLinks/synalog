# A predicate takes the name an imported one has.
# Expect: error Predicate from file is overridden by importer: 'Over_P'
import lib.over.P;
Over_P(x: 2);
Q(x:) :- P(x:), Over_P(x:);
