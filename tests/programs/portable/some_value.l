# Some value of the group: the only one here.
# Expect: rows S = [("a", 1), ("b", 5)]
V(g: "a", x: 1);
V(g: "b", x: 5);
@OrderBy(S, "g");
S(g:, x? SomeValue= x) distinct :- V(g:, x:);
