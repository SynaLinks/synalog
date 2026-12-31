# A whole number is its own floor, ceiling and rounding, past 2^53 too.
# Expect: rows Q = [(True, True, True, True)]
V(a: ToInt64("9007199254740993"));
Q(f: ToString(Floor(a)) == "9007199254740993", c: ToString(Ceil(a)) == "9007199254740993"
  , r: ToString(Round(a)) == "9007199254740993", t: ToString(Trunc(a)) == "9007199254740993") :- V(a:);
