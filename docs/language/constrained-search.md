# Constrained search

A rule derives every row that follows from the facts. Some questions ask for *some* of the possible rows instead: which color each region gets, who works when, in which order to visit cities. As in Logica, mark the rules of such a problem and give them to [Clingo](https://potassco.org/clingo/), a solver built into Synalog:

| Rule | Meaning |
|------|---------|
| `P(...) couldbe :- body;` | Each of these rows may be in the answer, or not |
| `C() cantbe :- body;` | No answer may satisfy `body` |
| `B() = Min{ c :- Cost(c:) } shouldbe;` | The best answer makes this least (`Max`: greatest) |

```synalog
Region(name: "north"); Region(name: "center"); Region(name: "south");
Color(name: "red"); Color(name: "green");
Border(a: "north", b: "center"); Border(a: "center", b: "south");

Paint(region:, color:) couldbe :- Region(name: region), Color(name: color);
Bad() cantbe :-
  Region(name:), Count{ c :- Paint(region: name, color: c) } != 1 |
  Border(a:, b:), Paint(region: a, color:), Paint(region: b, color:);

@ConstrainedSearch(Models, models_limit: 100);
Models() = Clingo(["Region", "Color", "Border", "Paint", "Bad"], []);

@OrderBy(Painted, "model_id", "region");
Painted(model_id:, region:, color:) :-
  ExtractClingoCall(region, color, predicate: "Paint", model_id:) == Models();
```

`Painted` holds the two ways to color the map, told apart by `model_id`.

- `Clingo(predicates, facts)` returns every answer (*model*). List each predicate the solver has to know, also those the others read.
- `@ConstrainedSearch(Models, models_limit: 100)` bounds the search, and is required: see [Limits](#limits).
- `ExtractClingoCall(a, b, predicate:, model_id:) == models` reads the rows of a predicate, up to 8 columns, in the order its first rule declares them.
- `RenderClingoModel(m.model, " ")`, with `m in models`, is a model as one text.

Outside `Clingo(...)` the marks mean nothing: `Paint` read directly is every row that could be chosen, and an `@Assert` about it is checked on those. State assertions about the predicate that reads the models (`Painted`).

The solver runs on your machine, not in the database: run the program with [`synalog.execute`](../python-api.md#execute) or `synalog ... run`; the SQL alone (`compile`) does not hold the answer. On DuckDB the query calls the solver. On every other engine each call runs once, before the query, and its models are sent with it. So only DuckDB runs a call given a value of the row (`Clingo(["E"], graph) :- Graph(id:, graph:)`), one inside a recursion, or one under a functor; elsewhere these are errors.

## Give the rows of a table

The solver sees the rules, not the database. Give it rows as facts. They are added to those its rules give; a rule the solver cannot read, of a table, is left to the facts given for its predicate.

```synalog
Task(name: "paint"); Task(name: "sand");
Job(name: Upper(name)) :- Task(name:);

First(name:) couldbe :- Job(name:);
One() cantbe :- Count{ n :- First(name: n) } != 1;

Jobs() List= ClingoFact("Job", [name]) :- Job(name:);

@ConstrainedSearch(Order, models_limit: 100);
@OrderBy(Order, "name");
Order(name:) distinct :- ExtractClingoCall(name, predicate: "First") == Clingo(["Job", "First", "One"], Jobs());
```

A fact's values are texts, and so are all values that come back: convert a number with `ToInt64(ToFloat64(x))`. A text of the data is always a value for the solver, never a rule.

## The best answer

With a `shouldbe` rule the models are found in order, each better than the one before: the last is the best.

```synalog
Item(name: "tent", weight: 5, value: 10); Item(name: "stove", weight: 3, value: 7);
Item(name: "rope", weight: 4, value: 3); Item(name: "food", weight: 6, value: 9);

Pick(name:) couldbe :- Item(name:);
Weight(total:) :- total == ISum{ name -> w :- Pick(name:), Item(name:, weight: w) };
Value(total:) :- total == ISum{ name -> v :- Pick(name:), Item(name:, value: v) };
Heavy() cantbe :- Weight(total:), total > 11;
Best() = Max{ v :- Value(total: v) } shouldbe;

@ConstrainedSearch(Bags, models_limit: 100);
Bags() = Clingo(["Item", "Pick", "Weight", "Value", "Heavy", "Best"], []);
Last(id? Max= m.model_id) distinct :- m in Bags();

@OrderBy(Bag, "name");
Bag(name:) :- ExtractClingoCall(name, predicate: "Pick", model_id: id) == Bags(), Last(id:);
```

!!! warning "The solver counts differently"
    - `Sum{ v :- ... }` adds equal values **once**: write `ISum{ id -> v :- ... }`, which adds `v` once per `id`.
    - Numbers are whole, and past 2147483647 a sum wraps around **without an error**: count in thousands if totals may come near. `/` drops the remainder.

## What the solver reads

Predicates with their columns named, `~P(...)`, comparisons, `in` of a list written out or of `Range(n)`, `+ - * / %`, and `Count`, `Sum`, `ISum`, `Min`, `Max` compared with a value. For anything else, the error says so: compute it in a rule outside, and give the rows as facts. A recursion is run by the solver until nothing changes, whatever its declared depth.

## Limits

The number of models can explode: `couldbe` over 30 rows without a `cantbe` has a billion. So a predicate whose rule calls `Clingo` says how many it may find, as a recursion says how deep it may go:

```synalog
@ConstrainedSearch(Models, models_limit: 1000, time_limit: 10);
```

Past `models_limit`, the run fails: it never goes on with part of the models. `time_limit`, in seconds, is optional, and depends on the machine: a run that passes on one may fail on another.
