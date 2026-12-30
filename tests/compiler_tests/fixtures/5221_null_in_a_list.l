# A null in a list is no element, and a null sought in one gives null.

@OrderBy(Answer, "id");
Value(id: 1, x: 1);
Value(id: 2, x: 2);
Value(id: 3, x: null + 1);

Answer(id:, x:, found: (if x in [2, null] then 1 else 0), missing: (if !(x in [2, null]) then 1 else 0)) :- Value(id:, x:);
