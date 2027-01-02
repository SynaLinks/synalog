# A null list, an empty one and one of a null stay three values, on every engine.
# Expect: valid
# Expect: rows Sizes = [(0, 1, 2), (1, 0, 1), (2, None, None)]
# Expect: rows Held = [(0, 0), (1, 0), (2, 9)]
# Expect: rows Same = [(0, True, False), (1, False, False), (2, False, True)]
# Expect: rows Totals = [(0, None), (1, None), (2, None)]
# Expect: rows Either = [(0, 1), (1, 0), (2, 2)]
T(k: 0, l: [null]);
T(k: 1, l: []);
T(k: 2, l: null);

@OrderBy(Sizes, "k");
Sizes(k:, n: Size(l), more: Size(ArrayConcat(l, [7]))) :- T(k:, l:);

@OrderBy(Held, "k");
Held(k:, v: (if l is null then 9 else 0)) :- T(k:, l:);

@OrderBy(Same, "k");
Same(k:, one_null: l is [null], none: l is null) :- T(k:, l:);

# No value to add up, whatever the list.
@OrderBy(Totals, "k");
Totals(k:, s: Sum{ x :- x in l }) :- T(k:, l:);

@OrderBy(Either, "k");
Either(k:, n: Size(Coalesce(l, [1, 2]))) :- T(k:, l:);
