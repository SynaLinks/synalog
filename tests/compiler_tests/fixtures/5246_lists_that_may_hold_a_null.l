# BigQuery returns and stores no list that holds a null: those that may are
# written apart, in the table of P and in the rows of Q, in Q's order.
T(i: 1, x: 5);
T(i: 2, x: null);

@Ground(P);
P(some? Set= x, all? Set= i) distinct :- T(i:, x:);

@OrderBy(Q, "some");
Q(some:, all:, known: [1, 2]) :- P(some:, all:);
