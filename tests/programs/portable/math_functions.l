# Trigonometry, logarithms, rounding up, remainder and NULLIF: the same on
# every engine.
# Expect: rows M = [(0.5, 1.047198, 0.523599, 0.463648, 0.244979, 0.546302, -0.693147, -0.30103)]
# Expect: rows N = [(7, 2.0, 1, None, 3)]
X(x: 0.5);
M(x:, acos: Round(Acos(x), 6), asin: Round(Asin(x), 6), atan: Round(Atan(x), 6), atan2: Round(Atan2(x, 2), 6), tan: Round(Tan(x), 6), ln: Round(Ln(x), 6), log10: Round(Log10(x), 6)) :- X(x:);
N(x: 7, up: Ceiling(1.2), rem: Mod(7, 3), none: Nullif(4, 4), kept: Nullif(3, 4));
