# The function to define starts with a capital.
# Expect: error Undefined function 'foo': not defined and not a built-in; define it ('Foo(x) = ...;')
@OrderBy(Q, "y");
Q(y: foo(x)) :- V(x:);
V(x: 1);
