# A list's strings, one row each: `{1}` is where the row's name goes.
# Expect: rows Q = [("{0}",), ("{1}",)]
@OrderBy(Q, "x");
Q(x:) :- x in ["{1}", "{0}"];
