# TryCast gives the value, or null where the text is none of the type: 12345
# has too many digits for DECIMAL(5,2), and 1.255 is rounded away from zero.
# Expect: valid
# Expect: rows Q = [(1, 12, 12), (2, 1, 1.26), (3, None, None), (4, None, None), (5, 12345, None), (6, 9223372036854775807, None), (7, None, None)]
F(i: 1, s: "12");
F(i: 2, s: "1.255");
F(i: 3, s: "abc");
F(i: 4, s: null);
F(i: 5, s: "12345");
F(i: 6, s: "9223372036854775807");
F(i: 7, s: "9223372036854775808");
@OrderBy(Q, "i");
Q(i:, n: TryCast(s, "BIGINT"), x: TryCast(s, "DECIMAL(5,2)")) :- F(i:, s:);
