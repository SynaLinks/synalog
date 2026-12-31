# `(` is not closed by `>`: this `)` would close the cast.
# Expect: error is not a type name
Q(x: Cast(1, "INT <) , 5 AS b, (3>"));
