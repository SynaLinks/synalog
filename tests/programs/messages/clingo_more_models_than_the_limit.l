# Each of 12 rows may be in the answer: 4096 answers, 5 allowed.
# Expect: run-error Q Clingo found more than 5 models
N(i:) :- i in Range(12);
T(i:) couldbe :- N(i:);
@ConstrainedSearch(Q, models_limit: 5);
Q() = Clingo(["N", "T"], []);
