# Verifier Test: a table read by a rule that does not declare it.
# Expected Error: tableRead
# Expected Message: 'orders' is a database table: read it through 'Orders', the predicate that declares it

Orders(id:) :- orders(id:);
Q(id:) :- orders(id:), Orders(id:);
