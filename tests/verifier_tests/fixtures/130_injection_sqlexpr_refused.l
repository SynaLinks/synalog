# Verifier Test: Raw SQL is refused in a program.
# Expected Error: SqlExprError.unsafeSqlExpr
# Expected Message: Unsafe SqlExpr in rule 'Q': raw SQL bypasses verification and portability
#
# (from tests/programs/injection/sqlexpr_refused.l)

Q(x: SqlExpr("1; DROP TABLE t", {}));
