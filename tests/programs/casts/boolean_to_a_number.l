# A boolean is 1 or 0 as a number, a null none.
# Expect: rows Q = [(0, 0, 0, 0), (1, 1, 1, 1), (None, None, None, None)]
B(k: 1, b: false);
B(k: 2, b: true);
B(k: 3, b: null);
@OrderBy(Q, "whole");
Q(whole: ToInt64(b), float: ToFloat64(b), cast: Cast(b, "INTEGER"), tried: TryCast(b, "INTEGER")) :- B(b:);
