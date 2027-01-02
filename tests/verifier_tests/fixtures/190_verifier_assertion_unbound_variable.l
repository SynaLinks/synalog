# Verifier Test: a statement about every number.
# Expected Error: invalidAssertion
# Expected Message: variable 'x' is not bound by a predicate, so it has no values to check

P(x: 1);
@Assert(P, a: "∀ x, x > 0");
