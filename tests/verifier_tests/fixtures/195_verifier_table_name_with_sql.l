# Verifier Test: a table whose name holds a statement.
# Expected Error: unsafeSqlExpr
# Expected Message: Invalid table name in rule 'Q'

Q(id:) :- `orders; DROP TABLE t`(id:);
