# BigQuery returns and stores no list that holds a null: those that may are
# written apart, in the table of P and in the rows of Q, in Q's order.
T(i: 1, x: 5);
T(i: 2, x: null);

@Ground(P);
P(some? List= x, all? List= i) distinct :- T(i:, x:);

@OrderBy(Q, "r");
Q(r: {some:, all:}, known: [1, 2]) :- P(some:, all:);
