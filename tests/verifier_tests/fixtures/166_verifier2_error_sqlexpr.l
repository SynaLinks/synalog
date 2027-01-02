# Verifier Test: Refused: sqlexpr.
# Expected Error: SqlExprError.unsafeSqlExpr
# Expected Message: Unsafe SqlExpr in rule 'Q': raw SQL bypasses verification and portability
#
# (from tests/programs/verifier2/error_sqlexpr.l)

E(a: 1, b: 2);
E(a: 2, b: 3);
N(n: 1, s: "x");
N(n: 2, s: "y");
N(n: 3, s: "z");
Q(v: SqlExpr("1", {})) :- N(n:);
