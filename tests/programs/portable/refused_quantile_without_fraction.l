# Quantile aggregates under a name that gives its fraction.
# Expect: error Quantile is an aggregate that takes the fraction
V(x: 1);
V(x: 2);
Q(p? Quantile= x) distinct :- V(x:);
