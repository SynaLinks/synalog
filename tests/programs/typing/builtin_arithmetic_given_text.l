# Arithmetic on text: refused when compiling.
# Expect: compile-error T cannot match number with string
P(name: "Ana", amount: 12.5, ok: true);
T(v: name * 2) :- P(name:);
