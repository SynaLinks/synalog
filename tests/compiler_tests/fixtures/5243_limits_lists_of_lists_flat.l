# Test: The items of the lists of a list. (from tests/programs/limits/lists_of_lists.l)
# Expected Message (bigquery): A list of lists is not supported on bigquery

L(i: 1, l: [[1, 2], [3]]);
L(i: 2, l: [[3], [1]]);
L(i: 3, l: [[7]]);
M(i: 4, l: [[1, 2], [3]]);
@OrderBy(Size2, "i");
Size2(i:, n: Size(l)) :- L(i:, l:);
@OrderBy(Second, "i");
Second(i:, x: Element(Element(l, 1), 0)) :- L(i:, l:);
Same(i:, j:) :- L(i:, l:), M(i: j, l: m), l == m;
@OrderBy(Flat, "i", "x");
Flat(i:, x:) :- L(i:, l:), inner in l, x in inner;
