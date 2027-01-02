# A list column beside a written list that holds a null.
# Expect: valid
# Expect: rows Lists = [(0, False), (1, True)]
L(k: 0, l: ["b", ""]);
L(k: 1, l: [null]);
@OrderBy(Lists, "k");
Lists(k:, same: ([null] is l)) :- L(k:, l:);
