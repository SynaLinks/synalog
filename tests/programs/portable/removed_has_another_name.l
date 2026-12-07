# A function synalog has under another name is not a built-in: `/` is
# SafeDivide (null for a zero divisor).
# Expect: error Undefined function 'SafeDivide'
T(v: SafeDivide(1, 0));
