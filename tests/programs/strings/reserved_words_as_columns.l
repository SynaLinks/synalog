# A column has the name it is given, also where an engine reserves the word.
# Expect: rows Q = [(1, 2, 3, 4, 5, 6)]
V(nothing: 1, index: 2, copy: 3, truncate: 4, hash: 5, transaction: 6);
Q(nothing:, index:, copy:, truncate:, hash:, transaction:) :-
  V(nothing:, index:, copy:, truncate:, hash:, transaction:), nothing + index == copy;
