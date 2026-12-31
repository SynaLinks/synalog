# Verifier Test: a statement that calls a built-in.
# Expected Error: invalidAssertion
# Expected Message: 'Abs' is a function, not a predicate

P(x: 1);
@Assert(P, a: "∀ x, P x → Abs(x) = 1");
