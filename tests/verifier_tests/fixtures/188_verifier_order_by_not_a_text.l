# Verifier Test: an order that is a number.
# Expected Error: invalidDirective
# Expected Message: @OrderBy(P): each argument is a column name, as a string

P(x: 1);
@OrderBy(P, 1);
