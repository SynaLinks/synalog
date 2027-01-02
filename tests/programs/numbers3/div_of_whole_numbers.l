# Toward zero, whatever the signs; null by zero.
# Expect: rows Q = [(3, -3, -3, 3, 0, None)]
V(a: ToInt64("7"), b: ToInt64("2"), z: ToInt64("0"));
Q(x: Div(a, b), y: Div(0 - a, b), s: Div(a, 0 - b), t: Div(0 - a, 0 - b), u: Div(b, a), n: Div(a, z)) :- V(a:, b:, z:);
