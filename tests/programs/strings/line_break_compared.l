# The value a rule compares to is the one the facts hold.
# Expect: rows Q = [("it's\n  \"two\"\n\nlines",)]
I(x: """it's
  "two"

lines""");
P(x:) distinct :- I(x:), x == """it's
  "two"

lines""";
Q(x:) :- P(x:), y in [1], x in ["""it's
  "two"

lines"""];
