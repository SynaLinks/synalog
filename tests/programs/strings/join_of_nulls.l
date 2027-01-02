# Join skips the nulls: of nulls alone, an empty text; by a null, a null. A column is a separator too.
# Expect: rows Q = [("", True, "a+b")]
V(n: null, s: "a", by: "+");
Q(empty: Join([n, n], "-"), null_by: Join([s, s], n) is null, by_column: Join([s, "b"], by)) :- V(n:, s:, by:);
