# Test: Clingo with shouldbe. (from tests/programs/constrained/shouldbe_the_least.l)
# Expected Message (sqlite, psql, bigquery, trino, presto, databricks, clickhouse, mysql): query cannot call Clingo, which has to run before it

Item(name: "a", weight: 3);
 Item(name: "b", weight: 4);
 Item(name: "c", weight: 6);
Take(name:) couldbe :- Item(name:);
Light() cantbe :- ISum{ name -> weight :- Take(name:), Item(name:, weight:) } < 7;
Load() = Min{ name -> weight :- Take(name:), Item(name:, weight:) } shouldbe;
@ConstrainedSearch(Chosen, models_limit: 100);
Chosen(model_id:, name:) :-
  ExtractClingoCall(name, predicate: "Take", model_id:) == Clingo(["Item", "Take", "Light", "Load"], []);
Last(id? Max= model_id) distinct :- Chosen(model_id:);
@OrderBy(Best, "name");
Best(name:) :- Last(id:), Chosen(model_id: id, name:);
Weight(w? += weight) distinct :- Best(name:), Item(name:, weight:);
