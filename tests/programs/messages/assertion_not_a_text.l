# A statement that is a number.
# Expect: error Malformed @Assert: 's' must be a string
P(x: 1);
@Assert(P, s: 1);
