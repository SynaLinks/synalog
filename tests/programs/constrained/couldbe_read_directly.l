# Outside Clingo(...) `couldbe` means nothing: every row that could be chosen.
# Expect: valid
# Expect: rows Q = [("center", "green"), ("center", "red"), ("north", "green"), ("north", "red"), ("south", "green"), ("south", "red")]
Region(name: "north"); Region(name: "center"); Region(name: "south");
Color(name: "red"); Color(name: "green");
Border(a: "north", b: "center"); Border(a: "center", b: "south");
Paint(region:, color:) couldbe :- Region(name: region), Color(name: color);
Bad() cantbe :-
  Region(name:), Count{ c :- Paint(region: name, color: c) } != 1 |
  Border(a:, b:), Paint(region: a, color:), Paint(region: b, color:);
@OrderBy(Q, "region", "color");
Q(region:, color:) :- Paint(region:, color:);
