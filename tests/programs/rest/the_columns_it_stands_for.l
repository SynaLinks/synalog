# `..rest` is every column not named before it, on every engine.
# Expect: valid
# Expect: rows Others = [(1, 2, "a"), (2, 5, "b")]
# Expect: rows Counted = [(1, 2, 2, "a"), (2, 0, 5, "b")]
# Expect: rows Unmatched = [(5, "b")]
# Expect: rows Replaced = [("new", 1, "a"), ("new", 2, "b")]
# Expect: rows Through = [(1, 9, 2, "a"), (2, 9, 5, "b")]
# Expect: rows Read = [(1, 11), (2, None)]
T(k: 1, x: 2, y: "a");
T(k: 2, x: 5, y: "b");
P(k: 1, v: 3);
P(k: 1, v: 4);

@OrderBy(Others, "k");
Others(k:, ..r) :- T(k:, ..r);

# An aggregate per row, beside it.
@OrderBy(Counted, "k");
Counted(k:, n: Count{ v :- P(k:, v:) }, ..r) :- T(k:, ..r);

Unmatched(..r) :- T(k:, ..r), ~P(k:);

@OrderBy(Replaced, "k");
Replaced(x: "new", ..r) :- T(..r);

More(z: 9, ..r) :- T(..r);
@OrderBy(Through, "k");
Through(k:, ..s) :- More(k:, ..s);

# One of its columns, in a condition and in a combine.
@OrderBy(Read, "k");
Read(k:, n: Sum{ v + r.x :- P(k:, v:) }) :- T(k:, ..r), r.x > 1;
