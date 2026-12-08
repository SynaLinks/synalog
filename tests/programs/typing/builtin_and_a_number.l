# A number joined with &&: refused when compiling.
# Expect: compile-error T cannot match bool with number
P(name: "Ana", amount: 12.5, ok: true);
T(v: ok && amount) :- P(ok:, amount:);
