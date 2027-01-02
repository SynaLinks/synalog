# Verifier Test: @OrderBy takes a column, not SQL.
# Expected Error: DirectiveError.invalidDirective
# Expected Message: @OrderBy(Q): 'x; DROP TABLE t; --' is not a column to order by
#
# (from tests/programs/injection/order_by_statement.l)

V(x: 1);
@OrderBy(Q, "x; DROP TABLE t; --");
Q(x:) :- V(x:);
