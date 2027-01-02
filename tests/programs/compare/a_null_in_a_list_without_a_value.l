# Lists that are empty or hold nulls alone, and a null sought in them.
# Expect: valid
# Expect: rows In = [(1, True, False, False), (2, None, None, None), (3, False, False, False)]
# Expect: rows Out = [(1,), (2,), (3,)]
# Expect: rows Among = []
# Expect: rows Counted = [(1, 0), (2, 0), (3, 0)]
T(k: 1, x: 5, l: [5]);
T(k: 2, x: null, l: [null]);
T(k: 3, x: 7, l: []);

@OrderBy(In, "k");
In(k:, column: x in l, empty: x in [], no_value: x in [null]) :- T(k:, x:, l:);

@OrderBy(Out, "k");
Out(k:) :- T(k:, x:), ~(x in [null]), ~(x in []);

@OrderBy(Among, "k");
Among(k:) :- T(k:, x:), x in [null];

@OrderBy(Counted, "k");
Counted(k:, n: Count{y :- y in [null], y == x}) :- T(k:, x:);
