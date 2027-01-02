# The mean of decimals has more digits than they have.
# Table: p(price: Decimal(12, 2)) = [("0.10",), ("0.20",), ("0.20",)]
# Expect: valid
# Expect: rows Mean = [(True,)]
P(price:) :- p(price:), price ~ Decimal(12, 2);
A(mean? Avg= price) distinct :- P(price:);
Mean(close: Abs(mean * 3 - 0.5) < 0.0001) :- A(mean:);
