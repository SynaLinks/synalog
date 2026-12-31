# Test: TryCast gives the value, or null. (from tests/programs/limits/try_cast.l)

F(i: 1, s: "12");
F(i: 2, s: "1.255");
F(i: 3, s: "abc");
F(i: 4, s: null);
F(i: 5, s: "12345");
F(i: 6, s: "9223372036854775807");
F(i: 7, s: "9223372036854775808");
@OrderBy(Q, "i");
Q(i:, n: TryCast(s, "BIGINT"), x: TryCast(s, "DECIMAL(5,2)")) :- F(i:, s:);
