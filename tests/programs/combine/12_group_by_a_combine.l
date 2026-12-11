# A rule that aggregates can group by a combine: in its head, of its body,
# or of a value computed from one.
# Expect: rows R = [(0, 1), (3, 2)]
# Expect: rows H = [(0, 1), (3, 2)]
# Expect: rows U = [(1, 1), (4, 2)]
# Expect: rows D = [(0,), (3,)]
O(c: "a", a: 1);
O(c: "a", a: 2);
O(c: "b", a: 3);
O(c: "c", a: 0);
C(c: "a");
C(c: "b");
C(c: "c");
@OrderBy(R, "t");
R(t:, cases? += 1) distinct :- C(c:), t == (combine += a :- O(c:, a:));
@OrderBy(H, "t");
H(t: (combine += a :- O(c:, a:)), cases? += 1) distinct :- C(c:);
@OrderBy(U, "u");
U(u:, cases? += 1) distinct :- C(c:), t == (combine += a :- O(c:, a:)), u == t + 1;
@OrderBy(D, "t");
D(t:) distinct :- C(c:), t == (combine += a :- O(c:, a:));
