# Test: Clingo with couldbe and cantbe. (from tests/programs/constrained/couldbe_and_cantbe.l)
# Expected Message (sqlite, psql, bigquery, trino, presto, databricks, clickhouse, mysql): query cannot call Clingo, which has to run before it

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
@ConstrainedSearch(Models, models_limit: 100);
Models() = Clingo(["Region", "Color", "Border", "Paint", "Bad"], []);
Chosen(model_id:, region:, color:) :-
  ExtractClingoCall(region, color, predicate: "Paint", model_id:) == Models();
Answers(n: Size(Models()));
@OrderBy(Painted, "region", "color");
Alike(n? += 1) distinct :-
  Chosen(model_id:, region: "north", color:), Chosen(model_id:, region: "south", color:);
Painted(region:, color:, n? += 1) distinct :- Chosen(region:, color:);
