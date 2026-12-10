# A statement without its ;.
# Expect: error [ Error ] Syntax

Item(x:) :- x in [1, 2]
Total(x:) :- Item(x:);
