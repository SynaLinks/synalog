# An aggregate of the outer row's values alone is still one per outer row.
# Expect: valid
# Expect: rows Q = [(0, 1.0), (1, 2.0), (2, None)]
T(id: 0, g: 1.0);
T(id: 1, g: 2.0);
T(id: 2, g: 7.0);
P(f: 0.0);
P(f: 3.0);
@OrderBy(Q, "id");
Q(id:, a: Max{ Coalesce(g, 9) :- P(f:), f >= g }) :- T(id:, g:);
