# A text function given a number: refused when compiling, not by the database.
# Expect: compile-error T cannot match number with string
P(name: "Ana", amount: 12.5, ok: true);
T(v: Upper(amount)) :- P(amount:);
