# Substr's position given as text: refused when compiling.
# Expect: compile-error T cannot match number with string
P(name: "Ana", amount: 12.5, ok: true);
T(v: Substr(name, "1", 2)) :- P(name:);
