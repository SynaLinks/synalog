# Round given text: refused when compiling.
# Expect: compile-error T cannot match number with string
P(name: "Ana", amount: 12.5, ok: true);
T(v: Round(name, 1)) :- P(name:);
