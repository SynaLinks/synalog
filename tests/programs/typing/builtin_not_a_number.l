# The negation of a number: refused when compiling.
# Expect: compile-error T cannot match bool with number
P(name: "Ana", amount: 12.5, ok: true);
T(v: !amount) :- P(amount:);
