# Days added to a date, across a month and a leap day, and between two dates.
# Expect: rows A = [("2024-01-30", 3, "2024-02-02"), ("2024-02-28", 1, "2024-02-29"), ("2024-03-01", -1, "2024-02-29")]
# Expect: rows D = [("2024-01-01", "2024-03-01", 60), ("2024-03-01", "2024-01-01", -60)]
S(d: "2024-01-30", n: 3);
S(d: "2024-02-28", n: 1);
S(d: "2024-03-01", n: -1);
@OrderBy(A, "d");
A(d:, n:, later: DateAddDay(d, n)) :- S(d:, n:);
B(a: "2024-01-01", b: "2024-03-01");
B(a: "2024-03-01", b: "2024-01-01");
@OrderBy(D, "a");
D(a:, b:, days: DateDiffDay(b, a)) :- B(a:, b:);
