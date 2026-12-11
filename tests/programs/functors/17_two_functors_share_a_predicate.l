# Two functors substituting the same predicate share the copy of a predicate
# both depend on: its rows are not counted twice.
# Expect: rows R = [(3, 6)]
Train(x: 1, y: 2);
Train(x: 2, y: 4);
Train(x: 3, y: 7);
Inlier(x: 1, y: 2);
Inlier(x: 2, y: 4);
Pairs(x:, y:) :- Train(x:, y:);
SumX() += x :- Pairs(x:);
SumY() += y :- Pairs(y:);
SX := SumX(Train: Inlier);
SY := SumY(Train: Inlier);
R(sx: SX(), sy: SY());
