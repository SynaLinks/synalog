# A predicate's @OrderBy picks its @Limit's rows, also when another predicate
# reads it: the two largest, whatever the reader's order.
# Expect: rows Top = [(8,), (9,)]
V(x: 3);
V(x: 9);
V(x: 1);
V(x: 8);
@OrderBy(Largest, "x desc");
@Limit(Largest, 2);
Largest(x:) :- V(x:);
@OrderBy(Top, "x");
Top(x:) :- Largest(x:);
