# Two files of one name in two folders, imported together.
# Expect: valid
# Expect: rows Q = [(2,)]
import north.sales.P;
import south.sales.S;
Q(x:) :- P(x:), S(x:);
