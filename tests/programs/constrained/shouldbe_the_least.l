# Items of weight 3, 4 and 6 to carry at least 7 of: {3, 4} weighs 7, {3, 6} 9,
# {4, 6} 10 and all 13. The lightest is {3, 4}.
# Expect: valid
# Expect: rows Best = [("a",), ("b",)]
# Expect: rows Weight = [(7,)]
Item(name: "a", weight: 3); Item(name: "b", weight: 4); Item(name: "c", weight: 6);
Take(name:) couldbe :- Item(name:);
Light() cantbe :- ISum{ name -> weight :- Take(name:), Item(name:, weight:) } < 7;
Load() = Min{ name -> weight :- Take(name:), Item(name:, weight:) } shouldbe;
@ConstrainedSearch(Chosen, models_limit: 100);
Chosen(model_id:, name:) :-
  ExtractClingoCall(name, predicate: "Take", model_id:) == Clingo(["Item", "Take", "Light", "Load"], []);
# Each answer is better than the one before it: the last is the best.
Last(id? Max= model_id) distinct :- Chosen(model_id:);
@OrderBy(Best, "name");
Best(name:) :- Last(id:), Chosen(model_id: id, name:);
Weight(w? += weight) distinct :- Best(name:), Item(name:, weight:);
