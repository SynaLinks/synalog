# Two functors substituting the same predicate share the copy of a distinct
# predicate both depend on.
# Expect: rows R = [(2.0, 0.5)]
Train(x: 1, y: 2);
Train(x: 2, y: 4);
Train(x: 3, y: 7);
Inlier(x: 1, y: 2);
Inlier(x: 2, y: 4);
Means(mx? Avg= x, my? Avg= y) distinct :- Train(x:, y:);
Coef() = c :- Means(mx:, my:), c == my / mx;
Intercept() = i :- Means(mx:, my:), i == my - 2 * mx;
CoefTrimmed := Coef(Train: Inlier);
InterceptTrimmed := Intercept(Train: Inlier);
R(c: CoefTrimmed(), i: InterceptTrimmed() + 0.5);
