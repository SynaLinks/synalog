# Substr takes where to start and how many characters.
# Expect: error 'Substr' takes 3 arguments, not 1: write 'Substr(s, start, length)', in: Q(y: Substr(name)) :- City(name:)
@OrderBy(Q, "y");
Q(y: Substr(name)) :- City(name:);
City(name: "Rome");
