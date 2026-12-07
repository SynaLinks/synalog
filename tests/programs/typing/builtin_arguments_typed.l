# The same built-ins given the types they take, on every engine.
# Expect: rows T = [("ANA", 25.0, -12.5, 12.5, "An", True, False, True)]
P(name: "Ana", amount: 12.5, ok: true);
T(up: Upper(name), twice: amount * 2, neg: -amount, round: Round(amount, 1), part: Substr(name, 1, 2), like: Like(name, "A%"), not: !ok, both: ok && amount > 10) :- P(name:, amount:, ok:);
