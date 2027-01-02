# Empty lists and nulls inside lists of records, lists of lists and records.
# Expect: valid
# Expect: rows Sizes = [(1, 1, 1), (2, 0, 0), (3, None, 2), (4, 1, 1)]
# Expect: rows Empty = [(1, False), (2, True), (3, False), (4, False)]
# Expect: rows InARecord = [(1, False), (2, True), (3, False), (4, False)]
# Expect: rows InAList = [(1, False), (2, True), (3, False), (4, False)]
# Expect: rows Fields = [(1, 1), (2, None), (3, None), (4, None)]
# Expect: rows Concatenated = [(1, 1), (2, 0), (3, None), (4, 1)]
# Expect: rows Written = [(1, True), (2, False), (3, False), (4, False)]
T(k: 1, l: [{n: "a", m: 1}]);
T(k: 2, l: []);
T(k: 3, l: null);
T(k: 4, l: [null]);

@OrderBy(Sizes, "k");
Sizes(k:, n: Size(l), or: Size(Coalesce(l, [null, null]))) :- T(k:, l:);

@OrderBy(Empty, "k");
Empty(k:, e: l is []) :- T(k:, l:);

@OrderBy(InARecord, "k");
InARecord(k:, e: {a: l, b: [[1], []]} is {a: [], b: [[1], []]}) :- T(k:, l:);

@OrderBy(InAList, "k");
InAList(k:, e: [[]] is [l]) :- T(k:, l:);

@OrderBy(Fields, "k");
Fields(k:, m: Max{ r.m :- r in l }) :- T(k:, l:);

@OrderBy(Concatenated, "k");
Concatenated(k:, n: Size(ArrayConcat(l, []))) :- T(k:, l:);

@OrderBy(Written, "k");
Written(k:, e: [[1], null, []] is [[k], null, []]) :- T(k:);

# Records that are null, or hold whole numbers and are compared with floats.
# Expect: rows Equal = [(1, True, True), (2, False, False), (3, None, False)]
# Expect: rows Same = [(1, False, False), (2, False, False), (3, False, True)]
# Expect: rows Filtered = [(1, 1, 1), (2, None, None), (3, None, None)]
R(k: 1, r: {n: 1, l: [1]}, s: [{m: 1}]);
R(k: 2, r: {n: 2, l: []}, s: []);
R(k: 3, r: null, s: [null]);

@OrderBy(Equal, "k");
Equal(k:, e: r == {n: 1.0, l: [1.0]}, f: s == [{m: 1.0}]) :- R(k:, r:, s:);

@OrderBy(Same, "k");
Same(k:, e: r is {n: 2.5, l: []}, f: s is [null]) :- R(k:, r:, s:);

@OrderBy(Filtered, "k");
Filtered(k:, m: Max{ x.m :- x in s, x.m > 0 }, n: (if k == 1 then r.n else null)) :- R(k:, r:, s:);
