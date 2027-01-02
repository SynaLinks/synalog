"""Columns no rule declares, whose types `run` takes from the database: a text
made a number, an error if it writes none, and unsigned integers."""

from __future__ import annotations

import pytest

import synalog
from synalog.column_types import types_held
from synalog.runners import DuckDbSession, SqliteSession, run_plan

# The table, and the type of its column.
STORED = {
    "duckdb": ("stored_text", "VARCHAR"),
    "sqlite": ("stored_text", "TEXT"),
    "psql": ("public.stored_text", "TEXT"),
    "mysql": ("synalog.stored_text", "VARCHAR(40)"),
    "clickhouse": ("synalog.stored_text", "Nullable(String)"),
    "trino": ("memory.default.stored_text", "VARCHAR"),
    "presto": ("memory.default.stored_text", "VARCHAR"),
    "databricks": ("default.stored_text", "STRING"),
    "bigquery": ("synalog.stored_text", "STRING"),
}




def tables(runner_for, engine, columns, values):
    """A session where the table holds those columns."""
    runner, (table, _) = runner_for(engine), STORED[engine]
    options = " ENGINE = Memory" if engine == "clickhouse" else ""
    make = [f"CREATE TABLE {table} ({columns}){options}", f"INSERT INTO {table} VALUES {values}"]
    if engine in ("duckdb", "sqlite"):  # each session is a database
        with {"duckdb": DuckDbSession, "sqlite": SqliteSession}[engine]() as session:
            for statement in make:
                session.conn.execute(statement)
            yield engine, table, session
        return
    runner.setup(f"DROP TABLE IF EXISTS {table}", *make)
    session = runner.session()
    try:
        yield engine, table, session
    finally:
        session.close()
        runner.setup(f"DROP TABLE {table}")


@pytest.fixture(params=[pytest.param(e, marks=pytest.mark.engine(e)) for e in STORED])
def stored(request, runner_for):
    texts = ["12", " 12 ", "06", "+5", "-2.5", "2.5", "1.5", "1e3", "9007199254740993", "abc", "", "12abc", "9223372036854775808"]
    values = ", ".join(f"({i}, '{text}')" for i, text in enumerate(texts))
    yield from tables(runner_for, request.param, f"i INT, s {STORED[request.param][1]}", f"{values}, (99, NULL)")


def rows(stored, rule):
    engine, table, session = stored
    source = rule.replace("STORED", f"`{table}`")
    plan = synalog.plan(source, "Q", engine=engine, types=types_held(source, engine, session))
    return sorted(run_plan(plan, session)[1], key=repr)


def test_a_text_to_a_number(stored):
    """Rounded as a number is, half away from zero; every digit kept."""
    read = "Q(i:, v: {}(s)) :- STORED(i:, s:), (i < 9 || i == 99);"
    whole = [12, 12, 6, 5, -3, 3, 2, 1000, 9007199254740993]
    assert dict(rows(stored, read.format("ToInt64"))) == {**dict(enumerate(whole)), 99: None}
    floats = [12, 12, 6, 5, -2.5, 2.5, 1.5, 1000, 9007199254740992]
    assert dict(rows(stored, read.format("ToFloat64"))) == {**dict(enumerate(floats)), 99: None}


@pytest.mark.parametrize("cast, i", [("ToInt64", 9), ("ToInt64", 10), ("ToInt64", 11), ("ToInt64", 12), ("ToFloat64", 9), ("ToFloat64", 10), ("ToFloat64", 11)])
def test_a_text_that_is_no_number_is_an_error(stored, cast, i):
    # Each driver has its own exceptions.
    with pytest.raises(Exception) as raised:  # noqa: PT011
        rows(stored, f"Q(v: {cast}(s)) :- STORED(i: {i}, s:);")
    assert not isinstance(raised.value, AssertionError)
    if stored[0] == "sqlite":
        assert cast in str(raised.value)


def test_a_text_written_in_the_program(stored):
    assert rows(stored, 'Q(v: ToInt64(" 1.5")) :- STORED(i: 0);') == [(2,)]
    with pytest.raises(Exception):  # noqa: B017, PT011
        rows(stored, 'Q(v: ToInt64("abc")) :- STORED(i: 0);')


def test_a_text_and_a_number_are_left_to_the_database(stored):
    """Those that compare them still do: the type is no error of the program."""
    if stored[0] != "mysql":
        pytest.skip("compares no text to a number, or fails at a text that is none")
    assert (0, "12") in rows(stored, "Q(i:, s:) :- STORED(i:, s:), s == 12;")


UNSIGNED = {
    "duckdb": "u UBIGINT, w UINTEGER, n BIGINT",
    "mysql": "u BIGINT UNSIGNED, w INT UNSIGNED, n BIGINT",
    "clickhouse": "u UInt64, w Nullable(UInt32), n Int64",
}


@pytest.fixture(params=[pytest.param(e, marks=pytest.mark.engine(e)) for e in UNSIGNED])
def unsigned(request, runner_for):
    yield from tables(runner_for, request.param, UNSIGNED[request.param], "(3, 3, -3), (18446744073709551615, NULL, 0)")


def test_an_unsigned_integer_is_an_integer(unsigned):
    """Those of the other engines are all signed."""
    read = "T(u:, w:, n:) :- STORED(u:, w:, n:), n < 0;\n"
    assert rows(unsigned, read + "R(v: u) :- T(u:);\nR(v: w) :- T(w:);\nR(v: n) :- T(n:);\nQ(v:) distinct :- R(v:);") == [(-3,), (3,)]
    assert rows(unsigned, read + "Q(a: u - 5, b: w - 5, c: w - w - w, d: u * n) :- T(u:, w:, n:);") == [(-2, -2, -3, -9)]
    assert rows(unsigned, read + "Q(v: Greatest(u, n)) :- T(u:, n:), u > n, u == w;") == [(3,)]
    assert [tuple(map(int, r)) for r in rows(unsigned, read + "Q(s? += w - 5) distinct :- T(w:);")] == [(-2,)]


def test_an_unsigned_integer_past_64_bits_is_an_error(unsigned):
    with pytest.raises(Exception):  # noqa: B017, PT011
        rows(unsigned, "Q(u:) :- STORED(u:, n: 0);")


def test_an_unsigned_column_is_compared_as_stored(unsigned):
    """A conversion would keep an index from finding it."""
    engine, table, session = unsigned
    source = f"Q(n:) :- `{table}`(u:, n:), u == 3;"
    [*_, step] = [str(s) for s in synalog.plan(source, "Q", engine=engine, types=types_held(source, engine, session))]
    assert not any(cast in step for cast in ("accurateCast", "-(-", "AS BIGINT"))


# A list, a record and a list of records of unsigned integers.
NESTED = {
    "duckdb": ("i INT, l UBIGINT[], r STRUCT(a UBIGINT, b VARCHAR), rs STRUCT(a UINTEGER)[]", "(1, [3], {'a': 3, 'b': 'x'}, [{'a': 3}])"),
    "clickhouse": ("i Int32, l Array(UInt64), r Tuple(a UInt64, b String), rs Array(Tuple(a UInt32))", "(1, [3], (3, 'x'), [tuple(3)])"),
}


@pytest.mark.parametrize("engine", [pytest.param(e, marks=pytest.mark.engine(e)) for e in NESTED])
def test_unsigned_integers_in_lists_and_records(engine, runner_for):
    columns, values = NESTED[engine]
    for stored in tables(runner_for, engine, columns, values):
        read = "T(l:, r:, rs:) :- STORED(l:, r:, rs:);\nM(v: ToInt64(-3));\n"
        for value in ("r.a", "Element(l, 0)", "Element(rs, 0).a"):
            assert rows(stored, read + f"R(v: {value}) :- T(l:, r:, rs:);\nR(v:) :- M(v:);\nQ(v:) distinct :- R(v:);") == [(-3,), (3,)]
            assert rows(stored, read + f"Q(v: {value} - 5) :- T(l:, r:, rs:);") == [(-2,)]
        same = "Q(b: r.b) :- T(l:, r:, rs:), l == [ToInt64(3)], ToInt64(3) in l, Size(ArrayConcat(l, [ToInt64(-1)])) == 2;"
        assert rows(stored, read + same) == [("x",)]
