"""What decides between values that compare equal: the same on every engine.

Of items of one score in a list, `ArgMax` takes the greatest and `ArgMin` the
least, as over rows. -0.0 is 0.0 where values are matched or counted.
"""

from __future__ import annotations

import pytest

import synalog
from synalog.column_types import types_held

ENGINES = ("duckdb", "sqlite", "psql", "mysql", "clickhouse", "trino", "presto", "databricks", "bigquery")
on = pytest.mark.parametrize("engine", [pytest.param(e, marks=pytest.mark.engine(e)) for e in ENGINES])


def rows(got) -> list:
    return sorted((tuple(v if v is None or isinstance(v, str) else float(v) for v in row) for row in got), key=repr)


TIES = {
    "ArgMax{i -> Element(l, i) :- i in Range(Size(l))}": {"[2, 5, 5, 1]": 2, "[5]": 0},
    "ArgMin{i -> Element(l, i) :- i in Range(Size(l))}": {"[2, 1, 1, 5]": 1},
    "ArgMax{i -> 1 :- i in l}": {"[1, 3, 2]": 3, '["b", "c", "a"]': "c", "[3, null, 5]": 5, "[1.5, 2.5]": 2.5},
    "ArgMin{i -> 1 :- i in l}": {"[3, 1, 2]": 1, '["b", "c", "a"]': "a", "[3, null, 2]": 2, "[2.5, 1.5]": 1.5},
    "ArgMax{i -> 0 - i :- i in l}": {"[3, 1, 2]": 1},
    "ArgMax{i -> 2 :- i in l}": {"[1.5, 10.5, 2.5]": 10.5},
    "Element(Array{1 -> i :- i in l}, 0)": {"[7]": 7},
    "ArgMax{{a: i} -> 1 :- i in l}.a": {"[1, 3, 2]": 3},
}


@on
@pytest.mark.parametrize("pick", TIES)
def test_a_tie_in_a_list(engine, pick, runner_for):
    for items, expected in TIES[pick].items():
        source = f"L(l: {items});\nQ(v: {pick}) :- L(l:);"
        ((got,),) = runner_for(engine).run_plan(synalog.plan(source, "Q", engine=engine))
        assert (got if isinstance(expected, str) else float(got)) == expected, source


@on
def test_a_tie_of_rows(engine, runner_for):
    # MySQL reads `ORDER BY 1` as the first column.
    source = "T(i: 1.5);\nT(i: 10.5);\nT(i: 2.5);\nQ(a? ArgMax= i -> 1, b? ArgMin= i -> 1) distinct :- T(i:);"
    assert rows(runner_for(engine).run_plan(synalog.plan(source, "Q", engine=engine))) == [(10.5, 1.5)]


@pytest.mark.parametrize("engine", [pytest.param(e, marks=pytest.mark.engine(e)) for e in ENGINES if e not in ("sqlite", "mysql")])
def test_a_tie_of_nan(engine, runner_for):
    source = 'L(l: [1.0, ToFloat64("NaN"), 2.0]);\nQ(a: ArgMax{x -> 1 :- x in l}, b: ArgMin{x -> 1 :- x in l}) :- L(l:);'
    ((greatest, least),) = runner_for(engine).run_plan(synalog.plan(source, "Q", engine=engine))
    assert float(greatest) != float(greatest)
    assert float(least) == 1


@on
def test_a_tie_of_records_that_hold_a_null(engine, runner_for):
    source = "L(l: [1, 2]);\nQ(v: ArgMax{{a: i, b: null} -> 1 :- i in l}.a) :- L(l:);"
    ((got,),) = runner_for(engine).run_plan(synalog.plan(source, "Q", engine=engine))
    assert float(got) == 2


FACTS = 'F(i: 0, x: 0.0);\nF(i: 1, x: ToFloat64("-0.0"));\nF(i: 2, x: 1.0);\n'
DIVIDED = "N(i: 0, a: 0, b: 5);\nN(i: 1, a: 0, b: -5);\nN(i: 2, a: 5, b: 5);\nF(i:, x: a / b) :- N(i:, a:, b:);\n"
STORED = "F(i:, x:) :- `{table}`(i:, x:);\n"
PAIRS = [(0, 0), (0, 1), (1, 0), (1, 1), (2, 2)]
ZEROS = {
    "a join": ("Q(i:, j:) :- F(i:, x:), F(i: j, x:);", PAIRS),
    "is": ("Q(i:, j:) :- F(i:, x:), F(i: j, x: y), x is y;", PAIRS),
    "a join with integers": ("Z(y: 0);\nZ(y: 1);\nQ(i:, y:) :- F(i:, x:), Z(y:), x == y;", [(0, 0), (1, 0), (2, 1)]),
    "a negation": ("G(y:) :- F(i: 0, x: y);\nQ(i:) :- F(i:, x:), ~G(y: x);", [(2,)]),
    "a negation of -0.0": ("G(y:) :- F(i: 1, x: y);\nQ(i:) :- F(i:, x:), ~G(y: x);", [(2,)]),
    "a negation of integers": ("Z(y: 0);\nZ(y: 7);\nQ(y:) :- Z(y:), ~F(x: y);", [(7,)]),
    "a group": ("Q(x:, n? += 1) distinct :- F(x:);", [(0, 2), (1, 1)]),
    "distinct": ("Q(x:) distinct :- F(x:);", [(0,), (1,)]),
    "Count": ("Q(n? Count= x) distinct :- F(x:);", [(2,)]),
    "Set": ("P(s? Set= x) distinct :- F(x:);\nQ(n: Size(s)) :- P(s:);", [(2,)]),
    "Unique": ("P(s? List= x) distinct :- F(x:);\nQ(n: Size(Unique(s))) :- P(s:);", [(2,)]),
    "Mode": ("Q(m? Mode= x) distinct :- F(x:);", [(0,)]),
    "Count of a list": ("P(s? List= x) distinct :- F(x:);\nQ(n: Count{x :- x in s}) :- P(s:);", [(2,)]),
    "in": ("Q(i:) :- F(i:, x:), x in [0.0];", [(0,), (1,)]),
}  # fmt: skip


@on
@pytest.mark.parametrize("name", ZEROS)
@pytest.mark.parametrize("held", ["facts", "divided", "stored"])
def test_a_zero_is_a_zero(engine, name, held, runner_for):
    if held == "stored" and engine in ("duckdb", "sqlite"):
        pytest.skip("its setup is of a connection of its own")
    rule, expected = ZEROS[name]
    runner = runner_for(engine)
    if held != "stored":
        got = runner.run_plan(synalog.plan((DIVIDED if held == "divided" else FACTS) + rule, "Q", engine=engine))
        assert rows(got) == rows(expected)
        return
    table = {"trino": "memory.default.zeros", "presto": "memory.default.zeros", "psql": "public.zeros", "databricks": "default.zeros"}.get(
        engine, "synalog.zeros"
    )
    double = {"clickhouse": "Nullable(Float64)", "psql": "double precision", "bigquery": "FLOAT64"}.get(engine, "DOUBLE")
    minus = "CAST('-0.0' AS " + double + ")"
    create = f"CREATE TABLE {table} (i {'Int64' if engine == 'clickhouse' else 'INT'}, x {double})"
    runner.setup(
        f"DROP TABLE IF EXISTS {table}",
        create + (" ENGINE = MergeTree ORDER BY tuple()" if engine == "clickhouse" else ""),
        f"INSERT INTO {table} VALUES (0, CAST('0.0' AS {double})), (1, {minus}), (2, CAST('1.0' AS {double}))",
    )
    try:
        source = STORED.format(table=table) + rule

        class Session:
            def run(self, sql):
                return None, runner.run(sql)

        types = types_held(source, engine, Session())
        assert rows(runner.run_plan(synalog.plan(source, "Q", engine=engine, types=types))) == rows(expected), types
    finally:
        runner.setup(f"DROP TABLE {table}")
