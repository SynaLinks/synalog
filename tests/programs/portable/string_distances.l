# Levenshtein and JaroWinkler: over characters (`café` is one edit from `cafe`), the
# transpositions halved rounding down (`abcxxx`), the prefix bonus only above 0.7 (`ab`),
# two empty texts identical, null for a null; the same on every engine.
# Expect: rows Q = [(1, 3, 0.746031746031746), (2, 0, 1.0), (3, 3, 0.0), (4, 3, 0.0), (5, 1, 0.8833333333333333), (6, 2, 0.9611111111111111), (7, 4, 0.8133333333333332), (8, 2, 0.9444444444444445), (9, 1, 0.6666666666666666), (10, 0, 1.0), (11, 1, 0.9111111111111111), (12, 1, 0.6666666666666666), (13, 2, 0.8400000000000001), (14, None, None), (15, None, None)]
# Expect: rows M = [(2,), (5,), (10,), (11,)]
P(k: 1, a: "kitten", b: "sitting");
P(k: 2, a: "", b: "");
P(k: 3, a: "abc", b: "");
P(k: 4, a: "", b: "abc");
P(k: 5, a: "café", b: "cafe");
P(k: 6, a: "martha", b: "marhta");
P(k: 7, a: "dixon", b: "dicksonx");
P(k: 8, a: "abcxxx", b: "bcaxxx");
P(k: 9, a: "ab", b: "ac");
P(k: 10, a: "same", b: "same");
P(k: 11, a: "日本語", b: "日本");
P(k: 12, a: "Ab", b: "ab");
P(k: 13, a: "dwayne", b: "duane");
P(k: 14, a: null, b: "a");
P(k: 15, a: "a", b: null);
@OrderBy(Q, "k");
Q(k:, d: Levenshtein(a, b), s: JaroWinkler(a, b)) :- P(k:, a:, b:);
@OrderBy(M, "k");
M(k:) :- P(k:, a:, b:), Levenshtein(a, b) <= 1, JaroWinkler(a, b) > 0.8;
