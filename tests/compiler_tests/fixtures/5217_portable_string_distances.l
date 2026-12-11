# Test: Levenshtein and JaroWinkler over characters, null for a null. (from tests/programs/portable/string_distances.l)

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
