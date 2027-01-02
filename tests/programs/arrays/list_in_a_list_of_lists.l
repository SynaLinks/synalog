# A list is in a list of lists when it equals one of them.
# Expect: rows Q = [(True, True, False)]
Q(a: [1] in [[1], [2]], b: [1] in [[1.0], [2]], c: [3] in [[1], [2]]);
