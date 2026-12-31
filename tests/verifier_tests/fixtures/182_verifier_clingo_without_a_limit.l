# Verifier Test: a call of Clingo without a limit.
# Expected Error: invalidDirective
# Expected Message: 'M' calls Clingo without a limit, and the models may be endless

P(x: 1);
M() = Clingo(["P"], []);
