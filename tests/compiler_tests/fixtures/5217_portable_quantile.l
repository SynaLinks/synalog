# Test: Quantiles, exact, by linear interpolation; the 0.5 one is the median. (from tests/programs/portable/quantile.l)
# Requires: sqlite 3.44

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
Q(g:, low? Low= x, p25? P25= x, half? Half= x, median? Median= x, p90? P90= x, high? High= x) distinct :-
  V(g:, x:);
