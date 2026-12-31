# Verifier Test: Refused: reserved today.
# Expected Error: ReservedError.reservedPredicate
# Expected Message: Reserved predicate name 'Today': it is a built-in library predicate and cannot be redefined
#
# (from tests/programs/verifier2/error_reserved_today.l)

E(a: 1, b: 2);
E(a: 2, b: 3);
N(n: 1, s: "x");
N(n: 2, s: "y");
N(n: 3, s: "z");
Today(date: "x");
Q(d:) :- Today(date: d);
