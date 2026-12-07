# The rows where a condition holds (`Countif=`), whether it holds on all
# (`LogicalAnd=`) or some (`LogicalOr=`) of them; a null counts for neither.
# Expect: rows C = [("a", 2, False, True), ("b", 0, False, False), ("c", 1, True, True)]
V(g: "a", x: 1);
V(g: "a", x: 5);
V(g: "a", x: 7);
V(g: "b", x: 2);
V(g: "c", x: 9);
V(g: "c", x: null);
@OrderBy(C, "g");
C(g:, n? Countif= x > 3, all? LogicalAnd= x > 3, some? LogicalOr= x > 3) distinct :- V(g:, x:);
