# Test: A predicate marked couldbe is read as the rows that could be chosen. (from tests/programs/constrained/couldbe_read_directly.l)

Region(name: "north");
 Region(name: "center");
 Region(name: "south");
Color(name: "red");
 Color(name: "green");
Border(a: "north", b: "center");
 Border(a: "center", b: "south");
Paint(region:, color:) couldbe :- Region(name: region), Color(name: color);
Bad() cantbe :-
  Region(name:), Count{ c :- Paint(region: name, color: c) } != 1 |
  Border(a:, b:), Paint(region: a, color:), Paint(region: b, color:);
@OrderBy(Q, "region", "color");
Q(region:, color:) :- Paint(region:, color:);
