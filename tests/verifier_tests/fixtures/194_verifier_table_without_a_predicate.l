# Verifier Test: a table no predicate declares.
# Expected Error: tableRead
# Expected Message: read it through a predicate that declares it

P(x: 1);
R(x:) :- P(x:), orders(id: x);
