# Equal outer values, -0.0 and 0.0, read the same rows.
# Expect: valid
# Expect: rows Q = [(0, 4.0), (1, 4.0), (2, 8.0)]
T(id: 0, g: -0.0);
T(id: 1, g: 0.0);
T(id: 2, g: 1.0);
P(k: 0, v: 1);
P(k: 0, v: 3);
@OrderBy(Q, "id");
Q(id:, s: Sum{ v + Sum{ g :- P(k:, v: w) } + 0.0 :- P(k:, v:) }) :- T(id:, g:);
