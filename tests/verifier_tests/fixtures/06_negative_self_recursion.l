# Verifier Test: Negative Self-Recursion
# Expected Error: StratificationError
# Expected Message: Negative recursion cycle: P
#
# Predicate P depends negatively on itself.


Base(x) :- x in Range(10);

# ERROR: P depends negatively on itself
P(x) :- Base(x), ~P(x);

Test(x) :- P(x);
