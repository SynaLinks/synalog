# The quantile, exact: between the two values around it, linearly (SQL's
# PERCENTILE_CONT, numpy's default); nulls left out; null without a value.
# The 0.5 quantile is the median.
# Requires: sqlite 3.44
# Expect: rows Q = [("a", 1.0, 2.0, 3.0, 3.0, 8.6, 10.0), ("b", 1.0, 1.75, 2.5, 2.5, 3.7, 4.0), ("c", 5.0, 5.0, 5.0, 5.0, 5.0, 5.0), ("d", None, None, None, None, None, None)]
# Expect: rows None = [(None,)]
V(g: "a", x: 10);
V(g: "a", x: 1);
V(g: "a", x: 3);
V(g: "b", x: 4);
V(g: "b", x: 1);
V(g: "b", x: 3);
V(g: "b", x: 2);
V(g: "c", x: 5);
V(g: "c", x: null);
V(g: "d", x: null);
Low(x) = Quantile(x, 0);
P25(x) = Quantile(x, 0.25);
Half(x) = Quantile(x, 0.5);
P90(x) = Quantile(x, 0.9);
High(x) = Quantile(x, 1);
@OrderBy(Q, "g");
Q(g:, low? Low= x, p25? P25= x, half? Half= x, median? Median= x, p90? P90= x, high? High= x) distinct :-
  V(g:, x:);
# Over no row: a single row, null.
None(p? P90= x) distinct :- V(x:), x > 100;
