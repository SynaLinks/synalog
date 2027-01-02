# Replacing by a null gives a null, also where nothing is replaced.
# Expect: rows Q = [(True, True)]
V(n: null, s: "a", e: "");
Q(absent: Replace(s, "z", n) is null, nothing: Replace(s, e, n) is null) :- V(n:, s:, e:);
