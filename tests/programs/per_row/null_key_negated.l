# A negation that compares a null of its row by `is`, and another value by `>`.
# Expect: rows Q = [(2,)]
T(id: 1, k: null);
T(id: 2, k: 1);
P(k: null, v: 5);
P(k: 1, v: 1);
@OrderBy(Q, "id");
Q(id:) :- T(id:, k:), ~(P(k: j, v:), j is k, v > id);
