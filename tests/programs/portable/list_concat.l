# The lists of a group, concatenated (`++=`): every element of each, in no
# particular order, so their number is what is compared.
# Expect: rows N = [("a", 5), ("b", 1)]
V(g: "a", xs: [1, 2]);
V(g: "a", xs: [3, 4, 5]);
V(g: "b", xs: [6]);
C(g:, l? ++= xs) distinct :- V(g:, xs:);
@OrderBy(N, "g");
N(g:, n: Size(l)) :- C(g:, l:);
