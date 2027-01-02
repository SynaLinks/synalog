# A string keeps its line breaks however deep the rule that reads it: nothing
# is indented inside it.
# Expect: rows Q = [("l1\nl2", 5), ("z", 1)]
I(x: """l1
l2""");
I(x: "z");
P(x:) distinct :- I(x:);
@OrderBy(Q, "n", "desc");
Q(x:, n:) :- P(x:), n == Length(x);
