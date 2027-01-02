# A predicate has the name it is given, also where an engine reserves the word.
# Expect: rows Q = [(21,)]
Show(a: 1); Similar(b: 2); Pivot(c: 3); Merge(d: 4); Replace(e: 5); Raise(f: 6);
Q(x: a + b + c + d + e + f) :- Show(a:), Similar(b:), Pivot(c:), Merge(d:), Replace(e:), Raise(f:);
