# `[]` given to a function or compared, where nothing says what it would hold.
# Expect: valid
# Expect: rows Q = [(0, 0, False, 1)]
Q(u: Size(Unique([])), s: Size(Sort([])), found: 2.5 in [], n: Size(ArrayConcat([], [2.5])));
