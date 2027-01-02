# Verifier Test: SqlExpr is refused.
# Expected Error: SqlExprError.unsafeSqlExpr
# Expected Message: Unsafe SqlExpr in rule 'Now2': raw SQL bypasses verification and portability
#
# (from tests/programs/verifier/10_raw_sql.l)

Now2(t:) :- t == SqlExpr("now()", {});
