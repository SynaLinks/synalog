# Test: @Limit takes a number of rows
# Expected Message: @Limit(Test): the limit must be a whole number of rows, 0 or more
@Limit(Test, "two");
Test(x:) :- x in [1, 2];
