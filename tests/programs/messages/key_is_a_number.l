# @Key takes the names of columns.
# Expect: error @Key(P): each argument is a column name, as a string
P(x: 1);
@Key(P, 1);
