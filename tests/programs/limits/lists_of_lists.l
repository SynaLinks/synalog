# Lists of lists: their size, an item of an item, equality, and their rows.
# Expect: valid
# Expect: rows Size2 = [(1, 2), (2, 2), (3, 1)]
# Expect: rows Second = [(1, 3), (2, 1), (3, None)]
# Expect: rows Same = [(1, 4)]
# Expect: rows Flat = [(1, 1), (1, 2), (1, 3), (2, 1), (2, 3), (3, 7)]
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
