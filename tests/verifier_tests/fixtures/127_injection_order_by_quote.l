# Verifier Test: @OrderBy refuses a quote.
# Expected Error: DirectiveError.invalidDirective
# Expected Message: @OrderBy(Q): 'x') --' is not a column to order by
#
# (from tests/programs/injection/order_by_quote.l)

V(x: 1);
@OrderBy(Q, "x') --");
Q(x:) :- V(x:);
