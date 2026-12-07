# Variance and standard deviation, of a population and of a sample (null
# below two values), the same on every engine: SQLite's from sums.
# Expect: rows S = [('a', 1.555556, 2.333333, 1.247219, 1.527525), ('b', 0.0, None, 0.0, None)]
V(g: "a", x: 1);
V(g: "a", x: 2);
V(g: "a", x: 4);
V(g: "b", x: 5);
W(g:, vp? VarPop= x, vs? VarSamp= x, sp? StddevPop= x, ss? StddevSamp= x) distinct :- V(g:, x:);
@OrderBy(S, "g");
S(g:, vp: Round(vp, 6), vs: Round(vs, 6), sp: Round(sp, 6), ss: Round(ss, 6)) :- W(g:, vp:, vs:, sp:, ss:);
