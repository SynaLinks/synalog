# Hyperbolic functions, the same on every engine: those an engine lacks are
# written from EXP and LN.
# Expect: rows H = [(-2, -3.62686, 3.762196, -0.964028, -1.443635), (0.5, 0.521095, 1.127626, 0.462117, 0.481212), (3, 10.017875, 10.067662, 0.995055, 1.818446)]
# Expect: rows A = [(1, 0.0), (2.5, 1.566799)]
# Expect: rows T = [(-0.5, -0.549306), (0, 0.0), (0.9, 1.472219)]
X(x: -2);
X(x: 0.5);
X(x: 3);
@OrderBy(H, "x");
H(x:, sh: Sinh(x), ch: Cosh(x), th: Tanh(x), ash: Asinh(x)) :- X(x:);
Y(x: 1);
Y(x: 2.5);
@OrderBy(A, "x");
A(x:, ach: Acosh(x)) :- Y(x:);
Z(x: -0.5);
Z(x: 0);
Z(x: 0.9);
@OrderBy(T, "x");
T(x:, ath: Atanh(x)) :- Z(x:);
