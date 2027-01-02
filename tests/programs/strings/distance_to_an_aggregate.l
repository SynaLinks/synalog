# A text compared to one computed in braces.
# Expect: rows Q = [(1, 1, True), (2, 0, True)]
V(k: 1, s: "ab", l: ["b", "ac"]);
V(k: 2, s: "x", l: ["x", "y"]);
@OrderBy(Q, "k");
Q(k:, d: Levenshtein(s, Min{x :- x in l}), j: JaroWinkler(Min{x :- x in l}, s) > 0.5) :- V(k:, s:, l:);
