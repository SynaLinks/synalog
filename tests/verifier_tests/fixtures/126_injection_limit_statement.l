# Verifier Test: @Limit takes a number of rows.
# Expected Error: DirectiveError.invalidDirective
# Expected Message: @Limit(Q): the limit must be a whole number of rows, 0 or more
#
# (from tests/programs/injection/limit_statement.l)

V(x: 1);
@Limit(Q, "1; DROP TABLE t");
Q(x:) :- V(x:);
