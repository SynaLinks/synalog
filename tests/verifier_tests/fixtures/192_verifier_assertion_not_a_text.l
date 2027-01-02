# Verifier Test: a statement that is a number.
# Expected Error: malformedAssertion
# Expected Message: Malformed @Assert: 'a' must be a string

P(x: 1);
@Assert(P, a: 1);
