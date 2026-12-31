# Verifier Test: @OrderBy refuses an expression.
# Expected Error: DirectiveError.invalidDirective
# Expected Message: @OrderBy(Q): 'x desc, (SELECT 1)' is not a column to order by
#
# (from tests/programs/injection/order_by_subquery.l)

V(x: 1);
@OrderBy(Q, "x desc, (SELECT 1)");
Q(x:) :- V(x:);
