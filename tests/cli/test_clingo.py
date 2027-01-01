# License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

"""`Clingo(predicates, facts)`: Logica's programs, their columns named, give
Logica's models."""

import itertools
import operator
import random
import re
import time
from pathlib import Path

import pytest

import synalog
from synalog import _synalog
from synalog.runners import run_plan, session


PROPOSALS = """
Person(p: "John"); Person(p: "Mary"); Person(p: "Jessica"); Person(p: "James");
Loves(a: "Mary", b: "John"); Loves(a: "John", b: "Mary"); Loves(a: "Jessica", b: "James");
Proposes(a:, b:) couldbe :- Person(p: a), Person(p: b), a != b;
Impossible() cantbe :- Person(p: a), Count{ b :- Proposes(a:, b:) } != 1;
Happy(a:) :- Loves(a:, b:), Proposes(a: b, b: a);
"""

TOUR = """
City(c: "seattle"); City(c: "los_angeles"); City(c: "new_york"); City(c: "chicago");
Distance(a: "seattle", b: "los_angeles", d: 12); Distance(a: "seattle", b: "chicago", d: 18);
Distance(a: "seattle", b: "new_york", d: 28); Distance(a: "los_angeles", b: "chicago", d: 20);
Distance(a: "los_angeles", b: "new_york", d: 28); Distance(a: "chicago", b: "new_york", d: 8);
@Recursive(Distance, 2);
Distance(a: b, b: a, d:) :- Distance(a:, b:, d:);
Route(i:, c:) couldbe :- i in Range(4), City(c:);
Route(i: 0, c: "seattle");
Bad() cantbe :- i in Range(4), Count{ c :- Route(i:, c:) } != 1 | Count{ c :- Route(i:, c:) } != 4;
Cost(c:) :- c == Sum{ d :- i in Range(3), Route(i:, c: x), Route(i: i + 1, c: y), Distance(a: x, b: y, d:) };
D() = Min{ c :- Cost(c:) } shouldbe;
"""

COLORING = """
Color(c: "red"); Color(c: "green"); Color(c: "blue");
V(x:) :- vertices(x:);
E(x:, y:) :- edges(x:, y:);
C(x:, c:) couldbe :- V(x:), Color(c:);
Colored(x:) :- C(x:, c:);
N() cantbe :-
  E(x: a, y: b), C(x: a, c: x), C(x: b, c: x) |
  C(x:, c: a), C(x:, c: b), a != b |
  V(x:), ~Colored(x:);
"""
FACTS = [("V", x) for x in "abcd"] + [("E", (x, y)) for x in "abc" for y in "abc" if x != y] + [("E", "cd")]

STRATEGIC = """
ProdBy(p: "meat", x: "Northern Butcheries", y: "Southern Grind"); ProdBy(p: "cabbage", x: "Peaceful Joe", y: "Peaceful Joe");
ProdBy(p: "spacetravel", x: "Stargazer", y: "Stargazer"); ProdBy(p: "toys", x: "Toys Unlimited", y: "Gonzaga Toys");
ProdBy(p: "shovels", x: "Open Kopai", y: "AlphaShovel");
ContrBy(c: "Northern Butcheries", x: "Southern Grind", y: "Peaceful Joe", z: "Stargazer");
ContrBy(c: "Toys Unlimited", x: "Stargazer", y: "Stargazer", z: "Stargazer");
ContrBy(c: "Gonzaga Toys", x: "Open Kopai", y: "AlphaShovel", z: "Stargazer");
Company(c:) :- ProdBy(p:, x: c, y:);
Company(c:) :- ProdBy(p:, x:, y: c);
Control(c:) couldbe :- Company(c:);
LackingProduct() cantbe :- ProdBy(p:, x:, y:), ~Control(c: x), ~Control(c: y);
LackingControl() cantbe :- ContrBy(c:, x:, y:, z:), Control(c: x), Control(c: y), Control(c: y), ~Control(c:);
"""

NUMBERS = """
T(i:, j:, v:) :- i in Range(10), j in Range(10), v == 10;
S(x:) :- x == ISum{ i -> j -> v :- T(i:, j:, v:) };
@Recursive(N, 9);
N(n: 0);
N(n: n + 1) :- N(n:), n < 9;
"""

# (program, predicates, facts, models): the number of models is Logica's.
LOGICA = {
    "extract": (PROPOSALS, ["Person", "Loves", "Proposes", "Happy", "Impossible"], [], 81),
    "salesman": (TOUR, ["City", "Distance", "Route", "Bad", "Cost", "D"], [], None),
    "coloring": (COLORING, ["Color", "C", "N", "Colored", "V", "E"], FACTS, 12),
    "strategic": (STRATEGIC, ["ProdBy", "ContrBy", "Company", "Control", "LackingProduct", "LackingControl"], [], None),
    "sum": (NUMBERS, ["T", "S"], [], 1),
    "recursive": (NUMBERS, ["N"], [], 1),
}


def clingo(source, predicates, facts):
    return _synalog.clingo("@ConstrainedSearch(M, models_limit: 100000);" + source, "M", predicates, facts)


def models(name):
    source, predicates, facts, _ = LOGICA[name]
    found = clingo(source, predicates, [{"predicate": p, "args": list(args)} for p, args in facts])
    return [sorted((f["predicate"], tuple(f["args"])) for f in model) for model in found]


@pytest.mark.parametrize("name", [n for n, case in LOGICA.items() if case[3]])
def test_the_models_are_logicas(name):
    found = models(name)
    assert len(found) == LOGICA[name][3]
    assert len({str(m) for m in found}) == len(found)


def test_the_last_model_is_the_shortest_tour():
    # Every order of the three other cities, by hand: 12 + 20 + 8 is the least.
    assert ("Cost", ("40",)) in models("salesman")[-1]


def test_a_sum_by_id_and_a_recursion():
    assert ("S", ("1000",)) in models("sum")[0]
    assert models("recursive")[0] == [("N", (str(n),)) for n in range(10)]


READ = PROPOSALS + """
@ConstrainedSearch(Worlds, models_limit: 100);
Worlds() = Clingo(["Person", "Loves", "Proposes", "Happy", "Impossible"], []);
@OrderBy(HappyIn, "p");
HappyIn(p:, worlds? Count= model_id) distinct :- ExtractClingoCall(p, predicate: "Happy", model_id:) == Worlds();
@Assert(HappyIn, loved: "∀ p n, HappyIn p n → ∃ q, Loves p q");
"""


def test_a_query_reads_the_models():
    # Each of the 4 proposes to one of 3: a given one is proposed to by a given other in a third of 81.
    expected = [("Jessica", 27), ("John", 27), ("Mary", 27)]
    assert synalog.check(READ, engine="duckdb")[0] == []
    assert synalog.execute(READ, "HappyIn", engine="duckdb")[1] == expected
    assert synalog.execute(READ, "HappyIn", engine="duckdb", assertion="loved")[1] == []


@pytest.mark.parametrize("engine", ["duckdb", "sqlite"])
def test_each_predicate_has_its_limit(engine):
    source = """@ConstrainedSearch(Few, models_limit: 7); @ConstrainedSearch(All, models_limit: 8, time_limit: 60);
    I(x: "a"); I(x: "b"); I(x: "c"); P(x:) couldbe :- I(x:);
    Few() = Clingo(["I", "P"], []); All() = Clingo(["I", "P"], []);
    N(n? Count= m.model_id) distinct :- m in All();
    F(n? Count= m.model_id) distinct :- m in Few();"""
    assert synalog.check(source)[0] == []
    assert synalog.execute(source, "N", engine=engine)[1] == [(8,)]
    with pytest.raises(Exception, match="more than 7 models"):
        synalog.execute(source, "F", engine=engine)


@pytest.mark.parametrize("directive,said", [
    ("", "'M' calls Clingo without a limit"),
    ("@ConstrainedSearch(M);", "models_limit is needed"),
    ("@ConstrainedSearch(M, 5);", "each limit is named"),
    ("@ConstrainedSearch(M, models_limit: 0);", "models_limit is needed"),
    ("@ConstrainedSearch(M, time_limit: 5);", "models_limit is needed"),
    ("@ConstrainedSearch(M, models_limit: 5, time_limit: -1);", "time_limit is a number"),
    ("@ConstrainedSearch(M, models_limit: 5, soft: true);", "'soft' is not a limit"),
    ("@ConstrainedSearch(M, models_limit: 5); @ConstrainedSearch(I, models_limit: 5);", "no rule of 'I' calls Clingo"),
])
def test_a_missing_or_wrong_limit_is_an_error(directive, said):
    errors = synalog.check(f'{directive} I(x: "a"); M() = Clingo(["I"], []);')[0]
    assert any(said in e for e in errors), errors


@pytest.mark.parametrize("engine", ["duckdb", "sqlite"])
def test_a_run_without_a_limit_is_refused(engine):
    with pytest.raises(Exception, match="without a limit"):
        synalog.execute('I(x: "a"); M() = Clingo(["I"], []); N(m:) :- m in M();', "N", engine=engine)


def test_data_cannot_add_a_rule():
    source = 'I(x:) :- a_table(x:); P(x:) couldbe :- I(x:);'
    evil = 'a"). p_P("forged"). #script(lua) \\\n'
    (without, with_) = clingo(source, ["I", "P"], [{"predicate": "I", "args": [evil]}])
    assert without == [{"predicate": "I", "args": [evil]}]
    assert {f["predicate"] for f in with_} == {"I", "P"} and all(f["args"] == [evil] for f in with_)


def test_the_examples_of_the_page_give_what_it_says():
    page = (Path(__file__).resolve().parents[2] / "docs/language/constrained-search.md").read_text()
    painted, order, bag = re.findall(r"```synalog\n(.*?)```", page, re.S)[:3]
    rows = {p: synalog.execute(source, p, engine="duckdb")[1] for source, p in ((painted, "Painted"), (order, "Order"), (bag, "Bag"))}
    assert {m: [c for i, _, c in rows["Painted"] if i == m] for m in (0, 1)} in (
        {0: ["green", "red", "red"], 1: ["red", "green", "green"]}, {1: ["green", "red", "red"], 0: ["red", "green", "green"]})
    assert rows["Order"] == [("PAINT",), ("SAND",)]
    assert rows["Bag"] == [("food",), ("tent",)]


def test_facts_are_added_and_stand_for_a_rule_clingo_cannot_read():
    added = clingo('E(x: "a");', ["E"], [{"predicate": "E", "args": ["b"]}])
    assert sorted(f["args"] for f in added[0]) == [["a"], ["b"]]
    source = "I(x:) :- a_table(x:); P(x:) couldbe :- I(x:);"
    assert len(clingo(source, ["I", "P"], [{"predicate": "I", "args": ["1"]}])) == 2
    with pytest.raises(ValueError, match="as facts"):
        clingo(source, ["I", "P"], [])


def test_sqlite_gives_the_rows_of_duckdb():
    # Clingo runs before the query there, not in it.
    for source, predicate in ((READ, "HappyIn"), (TWICE, "Second")):
        assert synalog.execute(source, predicate, engine="sqlite") == synalog.execute(source, predicate, engine="duckdb")
    assert synalog.execute(TWICE, "Second", engine="sqlite")[1] == [("a",), ("b",)]


# The facts of a call are computed from the models of another.
TWICE = """
I(x: "a"); I(x: "b"); I(x: "c");
P(x:) couldbe :- I(x:);
C() cantbe :- P(x: "c");
@ConstrainedSearch(First, models_limit: 10); @ConstrainedSearch(Then, models_limit: 10);
First() = Clingo(["I", "P", "C"], []);
Found() List= ClingoFact("Q", [x]) :- G(x:);
G(x:) distinct :- ExtractClingoCall(x, predicate: "P") == First();
Q(x:) :- I(x:), x == "none";
Then() = Clingo(["I", "Q"], Found());
@OrderBy(Second, "x");
Second(x:) distinct :- ExtractClingoCall(x, predicate: "Q") == Then();
"""


@pytest.mark.parametrize("source,said", [
    ('@ConstrainedSearch(O, models_limit: 5); G(id: "a"); O(id:) :- G(id:), m in Clingo(["G"], [ClingoFact("G", [id])]);', "once per row"),
    ("""@ConstrainedSearch(O, models_limit: 5); @Recursive(O, 5); G(id: "a"); F() List= ClingoFact("G", [id]) :- O(id:);
     O(id:) distinct :- G(id:); O(id:) distinct :- ExtractClingoCall(id, predicate: "G") == Clingo(["G"], F());""", "recursion goes through Clingo"),
    ('@ConstrainedSearch(O, models_limit: 5); G(id: "a\u001eb"); O(id:) :- ExtractClingoCall(id, predicate: "G") == Clingo(["G"], []);', "control character"),
])
def test_what_only_duckdb_runs_is_refused(source, said):
    with pytest.raises(ValueError, match=said):
        synalog.execute(source, "O", engine="sqlite")


@pytest.mark.parametrize("engine", ["psql", "sqlite", "mysql"])
def test_a_script_cannot_call_clingo(engine):
    with pytest.raises(ValueError, match="synalog.execute"):
        synalog.compile(READ, "HappyIn", engine=engine)


def test_the_types_of_the_database_stay_for_the_query():
    # Off duckdb the plan is made again once the models are known.
    (step,) = _synalog.plan(READ, "HappyIn", engine="sqlite", types={"t": {"x": "Float", "n": ("Int", "BIGINT")}})
    assert step["plan"]["types"] == {"t": {"x": "Float", "n": ("Int", "BIGINT")}}


@pytest.mark.parametrize("engine", ["duckdb", "sqlite"])
def test_a_search_that_fails_is_run_once(engine, monkeypatch):
    # DuckDB calls a function that fails several times: each took the time limit.
    calls = []
    search = _synalog.clingo
    monkeypatch.setattr(_synalog, "clingo", lambda *args, **options: (calls.append(args), search(*args, **options))[1])
    source = """@ConstrainedSearch(W, models_limit: 1, time_limit: 0.2);
    Pigeon(p:) :- p in Range(12); Hole(h:) :- h in Range(11);
    In(p:, h:) couldbe :- Pigeon(p:), Hole(h:);
    Out() cantbe :- Pigeon(p:), Count{ h :- In(p:, h:) } != 1;
    Shared() cantbe :- In(p: a, h:), In(p: b, h:), a < b;
    W() = Clingo(["Pigeon", "Hole", "In", "Out", "Shared"], []);
    Q(n: Size(w)) :- w == W();"""
    with pytest.raises(Exception, match="did not finish within 0.2 seconds"):  # DuckDB has its own exception
        synalog.execute(source, "Q", engine=engine)
    assert len(calls) == 1


# --- The rows of tables ------------------------------------------------------

BAG = """
Item(name:, weight:) :- items(name:, weight:);
Items() List= ClingoFact("Item", [name, ToString(weight)]) :- Item(name:, weight:);
Pick(name:) couldbe :- Item(name:);
Light(name:) :- Item(name:, weight:), weight < 5;
Double(name:) :- Item(name:, weight:), weight * 2 > 10;
Ten(name:) :- Item(name:, weight:), Known(weight:);
Known(weight: 10);
Total(total:) :- total == ISum{ name -> w :- Pick(name:), Item(name:, weight: w) };
Heavy() cantbe :- Total(total:), total > 12;
@ConstrainedSearch(Bags, models_limit: 100);
Bags() = Clingo(["Item", "Pick", "Light", "Double", "Ten", "Known", "Total", "Heavy"], Items());
Bag(models? Count= m.model_id) distinct :- m in Bags();
@OrderBy(In, "p", "name");
In(p:, name:) distinct :- p in ["Light", "Double", "Ten"], ExtractClingoCall(name, predicate: p) == Bags();
"""


def on_table(engine: str, table: str, source: str, *predicates: str):
    with session(engine) as s:
        for statement in table.split(";"):
            s.run(statement)
        return [run_plan(synalog.plan(source, p, engine=engine), s)[1] for p in predicates]


@pytest.mark.parametrize("engine", ["duckdb", "sqlite"])
def test_a_number_of_a_table_is_compared_as_one(engine):
    # As texts, "10" is less than "5", and no text has a double or a sum.
    table = "CREATE TABLE items AS SELECT 'tent' AS name, 10 AS weight UNION ALL SELECT 'rope', 3 UNION ALL SELECT 'food', 6"
    models, rows = on_table(engine, table, BAG, "Bag", "In")
    assert models == [(5,)]  # of the 8 bags, those of 13, 16 and 19 are too heavy
    assert rows == [("Double", "food"), ("Double", "tent"), ("Light", "rope"), ("Ten", "tent")]


@pytest.mark.parametrize("engine", ["duckdb", "sqlite"])
def test_a_table_without_a_row_has_its_models(engine):
    table = "CREATE TABLE edges (a TEXT, b TEXT)"
    coloring = """
    Node(n: "x"); Node(n: "y"); Color(c: "red"); Color(c: "blue");
    Edge(a:, b:) :- edges(a:, b:);
    Edges() List= ClingoFact("Edge", [a, b]) :- Edge(a:, b:);
    Paint(n:, c:) couldbe :- Node(n:), Color(c:);
    Bad() cantbe :- Node(n:), Count{ c :- Paint(n:, c:) } != 1 | Edge(a:, b:), Paint(n: a, c:), Paint(n: b, c:);
    @ConstrainedSearch(Worlds, models_limit: 100);
    Worlds() = Clingo(["Node", "Color", "Edge", "Paint", "Bad"], Edges());
    N(n? Count= m.model_id) distinct :- m in Worlds();
    """
    assert on_table(engine, table, coloring, "N") == [[(4,)]]
    assert on_table(engine, f"{table}; INSERT INTO edges VALUES ('x', 'y')", coloring, "N") == [[(2,)]]


@pytest.mark.parametrize("engine", ["duckdb", "sqlite"])
def test_a_table_whose_facts_are_not_given_is_an_error(engine):
    with pytest.raises(Exception, match="Clingo cannot read 'items'"):
        on_table(engine, "CREATE TABLE items (name TEXT, weight INT)", BAG.replace('"Heavy"], Items()', '"Heavy"], []'), "Bag")


@pytest.mark.parametrize("engine", ["duckdb", "sqlite"])
@pytest.mark.parametrize("row,said", [
    ("CAST(NULL AS VARCHAR), 3", "holds a null"),
    ("'tent', 2.5", "which the rules use as a number"),
    ("'tent', 3000000000", "whole numbers up to 2147483647"),
])
def test_a_fact_that_is_not_of_the_rules_types_is_an_error(engine, row, said):
    with pytest.raises(Exception, match=said):
        on_table(engine, f"CREATE TABLE items AS SELECT {row.replace(',', ' AS name,')} AS weight", BAG, "Bag")


@pytest.mark.parametrize("source,facts,said", [
    ("I(x:) :- t(x:);", [("J", "a")], "'J', which is not in the list given to Clingo"),
    ("I(x:) :- t(x:);", [("I", ("a", "b"))], r'ClingoFact\("I", \["a", "b"\]\) has 2 values, and \'I\' has 1 columns \(x\)'),
    ("I(x:) :- t(x:); P(x:) couldbe :- I(x:), x in Split(x, \",\");", [("I", "a")], "'in' of a list written out"),
    ("I(x:) :- t(x:); P(x:) couldbe :- I(x:), ~(I(x: y), y != x);", [("I", "a")], "can only deny one predicate"),
    ("I(x:) :- t(x:); P() = Count{ x :- I(x:) } shouldbe;", [("I", "a")], "is a 'Min' or a 'Max', not a 'Count'"),
    ("I(x: 0); P(y:) :- I(x:), y == 1 / x;", [], "could not compute a value"),
])
def test_what_clingo_is_not_given_right_is_an_error(source, facts, said):
    with pytest.raises(ValueError, match=said):
        clingo(source, ["I", *(["P"] if "P(" in source else [])], [{"predicate": p, "args": list(args)} for p, args in facts])


def test_a_model_without_a_row_is_refused_off_duckdb():
    source = """@ConstrainedSearch(M, models_limit: 5); P(x: 1) couldbe; M() = Clingo(["P"], []);
    N(n? Count= m.model_id) distinct :- m in M();"""
    assert synalog.execute(source, "N", engine="duckdb")[1] == [(2,)]
    with pytest.raises(ValueError, match="a model without any row"):
        synalog.execute(source, "N", engine="sqlite")


@pytest.mark.parametrize("engine", ["duckdb", "sqlite"])
def test_a_search_without_end_stops_in_time(engine):
    source = """N(n: 0); N(n: n + 1) :- N(n:); @Recursive(N, 5);
    @ConstrainedSearch(M, models_limit: 5, time_limit: 0.5); M() = Clingo(["N"], []); C(n? Count= m.model_id) distinct :- m in M();"""
    started = time.monotonic()
    with pytest.raises(Exception, match="within 0.5 seconds, listing the rows"):
        synalog.execute(source, "C", engine=engine)
    assert time.monotonic() - started < 10


# --- Against every subset, by hand -------------------------------------------

COMPARE = {"<": operator.lt, "<=": operator.le, ">": operator.gt, ">=": operator.ge, "==": operator.eq, "!=": operator.ne}
#: A total of the pairs (name, weight) picked: as Clingo adds, equal values once in `Sum`; none of no row.
TOTALS = {
    "Count{ n :- Pick(n:), Item(n:, w:) }": lambda rows: len({n for n, _ in rows}),
    "ISum{ n -> w :- Pick(n:), Item(n:, w:) }": lambda rows: sum(w for _, w in rows),
    "Sum{ w :- Pick(n:), Item(n:, w:) }": lambda rows: sum({w for _, w in rows}),
    "Max{ w :- Pick(n:), Item(n:, w:) }": lambda rows: max((w for _, w in rows), default=None),
    "Min{ w :- Pick(n:), Item(n:, w:) }": lambda rows: min((w for _, w in rows), default=None),
}


def test_random_programs_have_the_models_of_every_subset():
    rng = random.Random(0)
    several = 0
    for _ in range(400):
        items = sorted({(rng.choice("abcd"), rng.randint(-2, 12)) for _ in range(rng.randint(0, 5))})
        names = sorted({n for n, _ in items})
        rules, denied = [], []
        for i in range(rng.randint(1, 3)):
            sign, bound = rng.choice(list(COMPARE)), rng.randint(-3, 15)
            holds = lambda v, sign=sign, bound=bound: v is not None and COMPARE[sign](v, bound)  # noqa: E731
            kind = rng.randrange(5)
            if kind < 2:
                total, value = rng.choice(list(TOTALS.items()))
                left = f"{total} {sign} {bound}" if kind else f"t == {total}, t {sign} {bound}"
                rules.append(left)
                denied.append(lambda rows, holds=holds, value=value: holds(value(rows)))
            elif kind == 2:
                rules.append(f"Pick(n:), Item(n:, w:), w * 2 - 1 {sign} {bound}")
                denied.append(lambda rows, holds=holds: any(holds(w * 2 - 1) for _, w in rows))
            elif kind == 3:
                rules.append(f"Item(n:, w:), ~Pick(n:), w {sign} {bound}")
                denied.append(lambda rows, holds=holds: any(holds(w) for n, w in items if n not in {m for m, _ in rows}))
            else:
                rules.append(f"Pick(n: a), Pick(n: b), a < b, Item(n: a, w: x), Item(n: b, w: y), x + y {sign} {bound}")
                denied.append(lambda rows, holds=holds: any(holds(x + y) for a, x in rows for b, y in rows if a < b))
        as_facts = [item for item in items if rng.random() < 0.7]
        source = "Item(n:, w:) :- items(n:, w:);\nPick(n:) couldbe :- Item(n:);\n"
        source += "".join(f'Item(n: "{n}", w: {w});\n' for n, w in items if (n, w) not in as_facts)
        source += "".join(f"Bad() cantbe :- {rule};\n" for rule in rules)
        # Facts stand for the table's rows: one is given, even where the table has none.
        source += 'F() List= ClingoFact("Item", [n, ToString(w)]) :- Item(n:, w:);\nM() = Clingo(["Item"], F());'
        found = clingo(source, ["Item", "Pick", "Bad"], [{"predicate": "Item", "args": [n, str(w)]} for n, w in as_facts])
        subsets = [set(c) for size in range(len(names) + 1) for c in itertools.combinations(names, size)]
        expected = [s for s in subsets if not any(deny([(n, w) for n, w in items if n in s]) for deny in denied)]
        got = [{f["args"][0] for f in model if f["predicate"] == "Pick"} for model in found]
        assert sorted(map(sorted, got)) == sorted(map(sorted, expected)), source
        several += 0 < len(expected) < len(subsets)
    assert several > 100  # neither every subset nor none


@pytest.mark.parametrize("engine", ["duckdb", "sqlite"])
def test_a_text_of_several_lines_is_kept(engine):
    source = '''Kept(x: """one
two
  three""");
    @ConstrainedSearch(M, models_limit: 5); M() = Clingo(["Kept"], []);
    Read(x:, same: x == """one
two
  three""") :- ExtractClingoCall(x, predicate: "Kept") == M();'''
    assert synalog.execute(source, "Read", engine=engine)[1] in ([("one\ntwo\n  three", True)], [("one\ntwo\n  three", 1)])
