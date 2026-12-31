# Test: the marks of a constrained search

Item(name: "a", weight: 3);
Take(name:) couldbe :- Item(name:);
Bad() cantbe :- Take(name: "a"), Take(name: "b");
Best() = Min{ weight :- Take(name:), Item(name:, weight:) } shouldbe;
