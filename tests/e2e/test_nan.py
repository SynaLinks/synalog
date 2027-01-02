"""A NaN is equal to itself and greater than every number, on every engine.

Trino and ClickHouse compare it otherwise: the compiler writes the comparison
there. SQLite and MySQL hold no NaN.
"""

from __future__ import annotations

import itertools
import math
import operator

import pytest

import synalog
from conftest import ENGINES
from synalog.column_types import types_held
from synalog.runners import run_plan

NAN = math.nan
VALUES = [None, NAN, 1.0, 2.0]
PAIRS = list(itertools.product(VALUES, VALUES))
WRITTEN = {None: "null", 1.0: "1.0", 2.0: "2.0"}
NAN_WRITTEN = 'ToFloat64("NaN")'
V = "".join(
    f"V(i: {i}, a: {WRITTEN.get(a, NAN_WRITTEN)}, b: {WRITTEN.get(b, NAN_WRITTEN)});\n"
    for i, (a, b) in enumerate(PAIRS)
)
WITH_NAN = [e for e in ENGINES if e not in ("sqlite", "mysql")]
COMPARISONS = {"==": operator.eq, "!=": operator.ne, "<": operator.lt, "<=": operator.le, ">": operator.gt, ">=": operator.ge}


def rank(x):
    return math.inf if x != x else x


def compared(op, a, b):
    return None if a is None or b is None else COMPARISONS[op](rank(a), rank(b))


@pytest.fixture(params=["", "@Ground(V);\n"], ids=["facts", "stored"], autouse=True)
def stored(request, monkeypatch):
    """An engine may read a condition otherwise on a stored table."""
    monkeypatch.setitem(globals(), "V", request.param + V)


def rows(engine, runner_for, rule):
    return runner_for(engine).run_plan(synalog.plan(V + rule, "Q", engine=engine))


def same(got, expected):
    if expected is None or got is None:
        return got is expected
    return rank(float(got)) == rank(float(expected))


on = pytest.mark.parametrize("engine", [pytest.param(e, marks=pytest.mark.engine(e)) for e in WITH_NAN])


@on
@pytest.mark.parametrize("op", COMPARISONS)
def test_a_comparison(engine, op, runner_for):
    rule = f"Q(i:, c: (if a {op} b then 1 else if !(a {op} b) then 0 else null)) :- V(i:, a:, b:);"
    got = {int(i): c for i, c in rows(engine, runner_for, rule)}
    for i, (a, b) in enumerate(PAIRS):
        assert same(got[i], compared(op, a, b)), (a, op, b, got[i])


@on
@pytest.mark.parametrize("op", COMPARISONS)
def test_a_condition_against_a_number(engine, op, runner_for):
    got = {int(i) for i, in rows(engine, runner_for, f"Q(i:) :- V(i:, a:), a {op} 1;")}
    assert got == {i for i, (a, _) in enumerate(PAIRS) if compared(op, a, 1.0)}


@on
def test_a_condition_against_a_float_column(engine, runner_for):
    # The other way around: the column on the right.
    got = {int(i) for i, in rows(engine, runner_for, "Q(i:) :- V(i:, a:), 1 < a, !(2 >= a);")}
    assert got == {i for i, (a, _) in enumerate(PAIRS) if compared(">", a, 2.0)}


@on
def test_a_join(engine, runner_for):
    got = {(int(i), int(j)) for i, j in rows(engine, runner_for, "Q(i:, j:) :- V(i:, a: x), V(i: j, b: x);")}
    assert got == {
        (i, j) for i, (a, _) in enumerate(PAIRS) for j, (_, b) in enumerate(PAIRS) if compared("==", a, b)
    }


# Presto's planner stops on a whole column beside a constant NaN.
@on
@pytest.mark.parametrize("op", COMPARISONS)
def test_a_whole_column_against_a_nan(engine, op, runner_for):
    got = [int(i) for i, in rows(engine, runner_for, f"W(w: 1); W(w: 2);\nQ(n? += 1) distinct :- W(w:), V(i:, a:, b: 1.0), w {op} a;") if i is not None]
    assert sum(got) == sum(compared(op, w, a) is True for w in (1, 2) for a in VALUES)


@on
def test_in_a_list(engine, runner_for):
    got = {int(i) for i, in rows(engine, runner_for, "Q(i:) :- V(i:, a:, b:), a in [b, 1.0];")}
    assert got == {i for i, (a, b) in enumerate(PAIRS) if compared("==", a, b) or a == 1.0}


@on
def test_in_a_list_as_a_value(engine, runner_for):
    got = {int(i): c for i, c in rows(engine, runner_for, "Q(i:, c: (if a in [b, 1.0] then 1 else 0)) :- V(i:, a:, b:);")}
    assert got == {i: int(bool(compared("==", a, b) or a == 1.0)) for i, (a, b) in enumerate(PAIRS)}


@on
@pytest.mark.parametrize("name, pick", [("Greatest", max), ("Least", min)])
def test_the_greatest_and_the_least(engine, name, pick, runner_for):
    rule = f"Q(i:, c: {name}(a, b)) :- V(i:, a:, b:), a is not null, b is not null;"
    for i, c in rows(engine, runner_for, rule):
        assert same(c, pick(PAIRS[int(i)], key=rank)), (PAIRS[int(i)], c)


@on
@pytest.mark.parametrize("descending", [False, True])
@pytest.mark.parametrize("nulls_first", [False, True])
def test_an_order(engine, descending, nulls_first, runner_for):
    item = f"a{' desc' if descending else ''}{' nulls first' if nulls_first else ''}"
    got = [a for a, in rows(engine, runner_for, f'@OrderBy(Q, "{item}");\nQ(a:) distinct :- V(a:);')]
    numbers = [1.0, 2.0, NAN][:: -1 if descending else 1]
    expected = [None, *numbers] if nulls_first else [*numbers, None]
    assert len(got) == 4 and all(same(g, e) for g, e in zip(got, expected)), got


@on
def test_a_window(engine, runner_for):
    rule = "W(a:) distinct :- V(a:);\nQ(a:, n: CumulativeSum(1, 1, a), alone: CumulativeSum(1, a, 1)) :- W(a:);"
    got = {"null" if a is None else rank(float(a)): (int(n), int(alone)) for a, n, alone in rows(engine, runner_for, rule)}
    assert got == {1.0: (1, 1), 2.0: (2, 1), math.inf: (3, 1), "null": (4, 1)}


@on
def test_aggregates(engine, runner_for):
    rule = (
        "Q(b:, most? Max= a, least? Min= a, argmost? ArgMax= i -> a, argleast? ArgMin= i -> a, n? Count= a) "
        "distinct :- V(i:, a:, b:), a is not null;"
    )
    got = rows(engine, runner_for, rule)
    assert len(got) == 4  # a NaN is one group
    for b, most, least, argmost, argleast, n in got:
        assert same(most, NAN) and same(least, 1.0) and int(n) == 3
        assert same(PAIRS[int(argmost)][0], NAN) and same(PAIRS[int(argleast)][0], 1.0)


@pytest.mark.parametrize("engine", [pytest.param(e, marks=pytest.mark.engine(e)) for e in WITH_NAN if e != "duckdb"])
def test_a_table_without_declared_types(engine, runner_for):
    """What `run` and `verify` do: the types are those the database has."""
    runner = runner_for(engine)
    table = "synalog.nan_values" if engine == "clickhouse" else "nan_values"
    float_ = {"psql": "DOUBLE PRECISION", "clickhouse": "Nullable(Float64)", "bigquery": "FLOAT64"}.get(engine, "DOUBLE")
    cell = lambda x: f"CAST({'NULL' if x is None else chr(39) + 'NaN' + chr(39) if x != x else x} AS {float_})"  # noqa: E731
    runner.setup(
        f"DROP TABLE IF EXISTS {table}",
        f"CREATE TABLE {table} (i INT, x {float_}){' ENGINE = MergeTree ORDER BY tuple()' if engine == 'clickhouse' else ''}",
        f"INSERT INTO {table} VALUES " + ", ".join(f"({i}, {cell(x)})" for i, x in enumerate(VALUES)),
    )
    read = f"T(i:, x:) :- {'nan_values' if engine != 'clickhouse' else '`synalog.nan_values`'}(i:, x:);\n"
    session = runner.session()
    try:
        for rule, expected in {
            "Q(i:, j:) :- T(i:, x:), T(i: j, x:);": {(1, 1), (2, 2), (3, 3)},
            "Q(i:) :- T(i:, x:), x > 1;": {(1,), (3,)},
            "Q(i: ArgMax{i -> x :- T(i:, x:), x is not null});": {(1,)},
        }.items():
            types = types_held(read + rule, engine, session)
            assert not types or [t["x"] for t in types.values()] == ["Float"]
            _, rows = run_plan(synalog.plan(read + rule, "Q", engine=engine, types=types), session)
            assert {tuple(map(int, row)) for row in rows} == expected, rule
    finally:
        session.close()
        runner.setup(f"DROP TABLE {table}")


FACTS = [("nan", 1.0, 2.0, 2.0), (2.0, "nan", 1.0, 2.0), (2.0, 1.0, 2.0, "nan"), ("nan", "nan", 1.0, None), (None, 3.0, 1.0, 2.0)]
OF_ROWS = {
    **{f"{a}=": f"Q(v? {a}= x) distinct :- F(x:);" for a in ("Max", "Min", "Avg", "Median", "Count")},
    "Quantile": "P(x) = Quantile(x, 0.5);\nQ(v? P= x) distinct :- F(x:);",
    "Quantile between": "P(x) = Quantile(x, 0.4);\nQ(v? P= x) distinct :- F(x:);",
    "ArgMax=": "Q(v? ArgMax= i -> x) distinct :- F(i:, x:), x is not null;",
    "ArgMin=": "Q(v? ArgMin= i -> x) distinct :- F(i:, x:), x is not null;",
    **{f: f"Q(i:, v: {f}(x)) :- F(i:, x:);" for f in ("Round", "Floor", "Ceil", "Trunc", "Abs", "Sign", "Sqrt", "ToString")},
    **{f: f"Q(i:, v: {f}(x, 1, i)) :- F(i:, x:);" for f in ("CumulativeMax", "CumulativeMin")},
    **{f: f"Q(i:, v: {f}(x, 1, i, 1)) :- F(i:, x:);" for f in ("WindowMax", "WindowMin")},
    "a negation": "Q(i:) :- F(i:, x:), ~F(i: i + 1, x:);",
    "is not": "Q(i:, j:) :- F(i:, x:), F(i: j, x: y), x is not y;",
    "a group": "Q(x:, n? += 1) distinct :- F(x:);",
}  # fmt: skip
OF_A_LIST = {f"{a} of a list": f"Q(v: {a}{{x :- x in l}}) :- L(l:);" for a in ("Max", "Min", "Count")} | {
    f"{a} of a list": f"Q(v: {a}{{x -> x :- x in l}}) :- L(l:);" for a in ("ArgMax", "ArgMin")
}


def plain(value):
    """A value of any driver, a NaN being equal to itself. A NaN as text is
    `NaN` on every engine: other texts stay as they are."""
    if value is None or isinstance(value, str) and value != "NaN":
        return value
    return "NaN" if value == "NaN" or value != value else round(float(value), 9)


@pytest.mark.parametrize("engine", [pytest.param(e, marks=pytest.mark.engine(e)) for e in ENGINES if e != "mysql"])
def test_the_text_of_an_infinity(engine, runner_for):
    for text in ("Infinity", "-Infinity"):
        assert rows(engine, runner_for, f'Q(v: ToString(x)) :- F(x:);\nF(x: ToFloat64("{text}"));') == [(text,)]


@pytest.mark.parametrize("engine", [pytest.param(e, marks=pytest.mark.engine(e)) for e in WITH_NAN if e != "duckdb"])
@pytest.mark.parametrize("name", [*OF_ROWS, *OF_A_LIST])
def test_the_same_as_duckdb(engine, name, runner_for):
    for values in FACTS:
        cells = ["null" if x is None else 'ToFloat64("NaN")' if x == "nan" else f"ToFloat64({x})" for x in values]
        if name in OF_ROWS:
            source = "".join(f"F(i: {i}, x: {cell});\n" for i, cell in enumerate(cells)) + OF_ROWS[name]
        else:
            source = f"L(l: [{', '.join(cells)}]);\n{OF_A_LIST[name]}"
        reference, got = (
            sorted((tuple(map(plain, row)) for row in runner_for(e).run_plan(synalog.plan(source, "Q", engine=e))), key=repr)
            for e in ("duckdb", engine)
        )
        assert got == reference, source
