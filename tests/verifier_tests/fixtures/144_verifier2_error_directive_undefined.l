# Verifier Test: Refused: directive undefined.
# Expected Error: DirectiveError.invalidDirective
# Expected Message: @Limit(Zz): undefined predicate 'Zz': not defined and not a built-in
#
# (from tests/programs/verifier2/error_directive_undefined.l)

E(a: 1, b: 2);
E(a: 2, b: 3);
N(n: 1, s: "x");
N(n: 2, s: "y");
N(n: 3, s: "z");
@Limit(Zz, 1);
Q(n:) :- N(n:);
