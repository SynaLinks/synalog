# Verifier Test: A function may not take a built-in function's name.
# Expected Error: ReservedError.reservedPredicate
# Expected Message: Reserved predicate name 'Size': it is a built-in function and cannot be redefined
#
# (from tests/programs/records3/function_named_size.l)

Size(l) = 0;
Q(v: Size([1]));
