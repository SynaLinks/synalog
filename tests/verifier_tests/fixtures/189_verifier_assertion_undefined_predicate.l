# Verifier Test: a statement about a predicate that does not exist.
# Expected Error: invalidAssertion
# Expected Message: Invalid assertion 'P.a': undefined predicate 'Pp'

P(x: 1);
@Assert(P, a: "∀ x, Pp x → x = 1");
