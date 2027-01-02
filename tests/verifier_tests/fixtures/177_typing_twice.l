# Verifier Test: two types declared of one column.
# Expected Error: invalidTyping
# Expected Message: Invalid type: 'x' is declared 'Int' and 'Str'

T(x:) :- t(x:), x ~ Int, x ~ Str;
