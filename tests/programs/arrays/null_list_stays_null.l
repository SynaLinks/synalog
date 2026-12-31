# Sorting a null list, removing its repeats or looking in it gives a null.
# Expect: rows Q = [(1, False, False, False, False), (2, True, True, True, True)]
V(k: 1, s: "b,a");
V(k: 2, s: null);
@OrderBy(Q, "k");
Q(k:, sorted: Sort(Split(s, ",")) is null, unique: Unique(Split(s, ",")) is null
  , joined: Join(Split(s, ","), "-") is null, inside: ("a" in Split(s, ",")) is null) :- V(k:, s:);
