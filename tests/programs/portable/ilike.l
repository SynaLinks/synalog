# LIKE whatever the case, as a condition and as a value.
# Expect: rows T = [("Abc",), ("aBz",)]
# Expect: rows M = [("Abc", True), ("aBz", True), ("x", False)]
P(s: "Abc");
P(s: "x");
P(s: "aBz");
@OrderBy(T, "s");
T(s:) :- P(s:), ILike(s, "a%");
@OrderBy(M, "s");
M(s:, m: ILike(s, "A%")) :- P(s:);
