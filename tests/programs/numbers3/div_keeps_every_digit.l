# Whole numbers divide exactly, past 2^53 too: 9007199254740993 = 3 * 3002399751580331.
# Expect: rows Q = [(True, True, True)]
V(a: ToInt64("9007199254740993"), b: ToInt64("3"));
Q(third: ToString(Div(a, b)) == "3002399751580331", itself: ToString(Div(a, 1)) == "9007199254740993"
  , negative: ToString(Div(0 - a, b)) == "-3002399751580331") :- V(a:, b:);
