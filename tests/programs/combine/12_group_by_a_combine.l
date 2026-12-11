# A rule that aggregates can group by a combine of its body.
# Expect: rows R = [(0, 1), (3, 2)]
O(c: "a", a: 1);
O(c: "a", a: 2);
O(c: "b", a: 3);
O(c: "c", a: 0);
C(c: "a");
C(c: "b");
C(c: "c");
@OrderBy(R, "t");
R(t:, cases? += 1) distinct :- C(c:), t == (combine += a :- O(c:, a:));
