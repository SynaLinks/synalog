# Test: an @OrderBy item that is not a column is refused, not emitted as SQL
# Expected Message: @OrderBy(Test): 'x; DROP TABLE t' is not a column to order by
@OrderBy(Test, "x; DROP TABLE t");
Test(x:) :- x in [1, 2];
