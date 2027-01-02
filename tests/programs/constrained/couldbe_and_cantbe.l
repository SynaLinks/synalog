# One color each, neighbours of different colors: two answers, in either of
# which north and south have the color center has not.
# Expect: valid
# Expect: rows Answers = [(2,)]
# Expect: rows Painted = [("center", "green", 1), ("center", "red", 1), ("north", "green", 1), ("north", "red", 1), ("south", "green", 1), ("south", "red", 1)]
# Expect: rows Alike = [(2,)]
Region(name: "north"); Region(name: "center"); Region(name: "south");
Color(name: "red"); Color(name: "green");
Border(a: "north", b: "center"); Border(a: "center", b: "south");
Paint(region:, color:) couldbe :- Region(name: region), Color(name: color);
Bad() cantbe :-
  Region(name:), Count{ c :- Paint(region: name, color: c) } != 1 |
  Border(a:, b:), Paint(region: a, color:), Paint(region: b, color:);
@ConstrainedSearch(Models, models_limit: 100);
Models() = Clingo(["Region", "Color", "Border", "Paint", "Bad"], []);
Chosen(model_id:, region:, color:) :-
  ExtractClingoCall(region, color, predicate: "Paint", model_id:) == Models();
Answers(n: Size(Models()));
@OrderBy(Painted, "region", "color");
Painted(region:, color:, n? += 1) distinct :- Chosen(region:, color:);
Alike(n? += 1) distinct :-
  Chosen(model_id:, region: "north", color:), Chosen(model_id:, region: "south", color:);
