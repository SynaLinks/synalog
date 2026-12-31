# Two files import each other.
# Expect: error Circular imports are not allowed: main->lib.one->lib.two->lib.one
import lib.one.A;
Q(x:) :- A(x:);
