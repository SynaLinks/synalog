# A quotient is a float: one of decimals is not rounded to 0, nor is their mean.
# Table: q(part: Decimal(30, 8), total: Decimal(30, 8)) = [("0.00000001", "1000000000000.00000000")]
# Expect: valid
# Expect: rows Share = [(True, True)]
Q(part:, total:) :- q(part:, total:), part ~ Decimal(30, 8), total ~ Decimal(30, 8);
A(mean? Avg= part / total) distinct :- Q(part:, total:);
Share(positive: part / total > 0, on_average: mean > 0) :- Q(part:, total:), A(mean:);
