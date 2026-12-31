# A column is read of a predicate whose head names none.
# Expect: error 'P' has no named column
P(1);
Q(x:) :- P(x:);
