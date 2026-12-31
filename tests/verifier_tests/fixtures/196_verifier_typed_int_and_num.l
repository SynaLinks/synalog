# Verifier Test: a column declared a type and a wider one.
# Expected Error: invalidTyping
# Expected Message: 'x' is declared 'Int' and 'Num': keep one of them

T(x:) :- t(x:), x ~ Int, x ~ Num;
