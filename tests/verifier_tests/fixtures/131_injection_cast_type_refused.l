# Verifier Test: an unsafe Cast type name is refused.
# Expected Error: unsafeCastType
# Expected Message: Unsafe Cast type in rule 'Q': 'TEXT) AS x; DROP TABLE t; --' is not a type name
#
# (from tests/programs/injection/cast_type_statement.l)

Q(x:) :- x == Cast(1, "TEXT) AS x; DROP TABLE t; --");
