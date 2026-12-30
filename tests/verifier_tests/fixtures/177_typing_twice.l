# Verifier Test: two types declared of one column.
# Expected Error: invalidTyping

T(x:) :- t(x:), x ~ Int, x ~ Str;
