# 1 and 1.0 are one number, in a list too.
# Expect: rows Q = [(True, False, True, False, True)]
Q(equal: [1, 2.5] == [1.0, 2.5], different: [1, 2.5] != [1.0, 2.5]
  , same: [1, 2.5] is [1.0, 2.5], apart: [1] is not [1.0], other: [1, 2] != [1, 3]);
