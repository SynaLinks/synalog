# Aggregates per row of a table that several rules define.
# Expect: valid
# Expect: rows OfATable = [(1, 7, 2), (2, None, 0), (5, 9, 1), (6, None, 0)]
# Expect: rows OfAList = [(1, 1, 1, [1]), (2, 5, 3, [2, 3]), (5, 4, 4, [4]), (6, None, None, None)]
# Expect: rows OfBoth = [(1, None), (2, None), (5, 9), (6, None)]
# Expect: rows Picked = [(1, 4, 1), (2, None, 3), (5, 9, 4), (6, None, None)]
# Expect: rows Filtered = [(2,), (5,)]
# Expect: rows OfRecords = [(1, 3), (2, None), (3, 4)]
A(k: 1, l: [1]);
A(k: 2, l: [2, 3]);
B(k: 5, l: [4]);
B(k: 6, l: []);
T(k:, l:) :- A(k:, l:);
T(k:, l:) :- B(k:, l:);
V(k: 1, v: 3);
V(k: 1, v: 4);
V(k: 5, v: 9);

@OrderBy(OfATable, "k");
OfATable(k:, s: Sum{ v :- V(k:, v:) }, n: Count{ v :- V(k:, v:) }) :- T(k:);

@OrderBy(OfAList, "k");
OfAList(k:, s: Sum{ x :- x in l }, m: Max{ x :- x in l }, a: List{ x :- x in l }) :- T(k:, l:);

@OrderBy(OfBoth, "k");
OfBoth(k:, s: Sum{ v :- V(k:, v:), x in l, v > x + 3 }) :- T(k:, l:);

@OrderBy(Picked, "k");
Picked(k:, v: ArgMax{ v -> v :- V(k:, v:) }, x: ArgMax{ x -> x :- x in l }) :- T(k:, l:);

@OrderBy(Filtered, "k");
Filtered(k:) :- T(k:, l:), Sum{ x :- x in l } > 3;

R(k: 1, l: [{m: 1}, {m: 3}]);
R(k: 2, l: []);
R(k: 2 + 1, l: [{m: 4}]);

@OrderBy(OfRecords, "k");
OfRecords(k:, m: Max{ r.m :- r in l }) :- R(k:, l:);
