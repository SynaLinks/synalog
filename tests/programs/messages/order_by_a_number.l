# @OrderBy takes the names of columns.
# Expect: error @OrderBy(P): each argument is a column name, as a string
P(x: 1);
@OrderBy(P, 1);
