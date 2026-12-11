# Of tied scores, ArgMax keeps the greatest item and ArgMin the least,
# whatever order the rows come in; ArgMaxK and ArgMinK order ties the same way.
# Expect: rows A = [("c", "d")]
# Expect: rows K = [("c", "b", "d", "e")]
V(n: "a", s: 9);
V(n: "c", s: 9);
V(n: "b", s: 9);
V(n: "f", s: 1);
V(n: "d", s: 1);
V(n: "e", s: 1);
A(hi? ArgMax= n -> s, lo? ArgMin= n -> s) distinct :- V(n:, s:);
Top2(x) = ArgMaxK(x, 2);
Low2(x) = ArgMinK(x, 2);
T(hi? Top2= n -> s, lo? Low2= n -> s) distinct :- V(n:, s:);
K(hi1: Element(hi, 0), hi2: Element(hi, 1), lo1: Element(lo, 0), lo2: Element(lo, 1)) :- T(hi:, lo:);
