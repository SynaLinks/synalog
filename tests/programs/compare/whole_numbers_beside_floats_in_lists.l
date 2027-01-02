# A list or a record of whole numbers is not one of floats near them.
# Expect: valid
# Expect: rows Lists = [(1, False, False, False, True), (2, False, True, True, False), (3, True, False, False, True)]
# Expect: rows Records = [(1, False, False, True), (2, False, True, False), (3, True, False, False)]
# Expect: rows Filtered = [(3,)]
# Expect: rows Joined = [(2,)]
# Expect: rows Sought = [(1, False, True, False, True), (2, True, False, True, True), (3, None, True, None, None)]
T(k: 1, l: [2], r: {n: 2});
T(k: 2, l: [3], r: {n: 3});
T(k: 3, l: [4], r: {n: 4});

@OrderBy(Lists, "k");
Lists(k:, same: l is [4.0], equal: l == [3.0], member: l in [[2.5], [3.0]], other: l != [3.0]) :- T(k:, l:);

@OrderBy(Records, "k");
Records(k:, same: r is {n: 4.0}, equal: r == {n: 3.0}, near: r is {n: 2.0}) :- T(k:, r:), r != {n: 2.5};

@OrderBy(Filtered, "k");
Filtered(k:) :- T(k:, l:, r:), l == [4.0], r is not {n: 2.5}, l != [3.5];

F(l: [2.5]);
F(l: [3.0]);

@OrderBy(Joined, "k");
Joined(k:) :- T(k:, l:), F(l:);

# One sought among the other, and a null among nulls.
S(k: 1, l: [2], f: [2.5]);
S(k: 2, l: [3], f: [3.0]);
S(k: 3, l: null, f: null);

@OrderBy(Sought, "k");
Sought(k:, whole: l in [[2.5], [3.0]], not_float: ~(f in [[2], [3]]), one: l in [f], two: l in [f, [2]]) :- S(k:, l:, f:);
