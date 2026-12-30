# A lowercase name in a value is a mistyped function, not a table.
# Expect: error Undefined function 'upper': not defined and not a built-in; did you mean 'Upper'?
@OrderBy(Loud, "name");
Loud(name: upper(name)) :- City(name:);
City(name: "Rome");
