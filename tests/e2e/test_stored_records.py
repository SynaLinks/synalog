"""A record stored in a table may hold fields the program does not name: it is
compared by all of them, whether the program runs, when the database says which
they are, or is only compiled."""

from __future__ import annotations

import pytest

import synalog
from synalog.column_types import types_held
from synalog.runners import run_plan

# The table, the type of its column, and a record of a (or null) and b.
STORED = {
    "psql": ("public.stored_records", "stored_pair", "ROW({a}, {b})::stored_pair"),
    "mysql": ("synalog.stored_records", "JSON", "JSON_OBJECT('a', {a}, 'b', {b})"),
    "clickhouse": ("synalog.stored_records", "Tuple(a Nullable(Int64), b Nullable(Int64))", "tuple({a}, {b})"),
    "trino": ("memory.default.stored_records", "row(a bigint, b bigint)", "CAST(ROW({a}, {b}) AS ROW(a bigint, b bigint))"),
    "presto": ("memory.default.stored_records", "row(a bigint, b bigint)", "CAST(ROW({a}, {b}) AS ROW(a bigint, b bigint))"),
    "bigquery": ("synalog.stored_records", "STRUCT<a INT64, b INT64>", "STRUCT(CAST({a} AS INT64), CAST({b} AS INT64))"),
    "databricks": ("default.stored_records", "STRUCT<a: BIGINT, b: BIGINT>", "named_struct('a', CAST({a} AS BIGINT), 'b', CAST({b} AS BIGINT))"),
}
# 1 and 2 differ by b alone; 3 and 4 are equal, with a null.
RECORDS = [(1, 1, 1), (2, 1, 2), (3, 2, "NULL"), (4, 2, "NULL")]
READ = "T(i:, r:, a: r.a) :- `{table}`(i:, r:);\n"
CASES = {
    "==": ("Q(i:, j:) :- T(i:, r:, a:), T(i: j, r: s), r == s, a > 0;", {(1, 1), (2, 2), (3, 3), (3, 4), (4, 3), (4, 4)}),
    "!=": ("Q(i:, j:) :- T(i:, r:, a:), T(i: j, r: s), r != s, a > 0, i < j;", {(1, 2), (1, 3), (1, 4), (2, 3), (2, 4)}),
    "Set=": ("P(s? Set= r) distinct :- T(r:);\nQ(n: Size(s)) :- P(s:);", {(3,)}),
    "a group": ("P(r:, n? += 1) distinct :- T(r:);\nQ(n:, m? += 1) distinct :- P(n:);", {(1, 2), (2, 1)}),
}


@pytest.mark.parametrize("known", [False, True], ids=["compiled", "run"])
@pytest.mark.parametrize("engine", [pytest.param(e, marks=pytest.mark.engine(e)) for e in STORED])
def test_a_stored_record_is_compared_whole(engine, known, runner_for):
    runner = runner_for(engine)
    table, type_, record = STORED[engine]
    drop = [f"DROP TABLE IF EXISTS {table}"] + ["DROP TYPE IF EXISTS stored_pair"] * (engine == "psql")
    values = " UNION ALL ".join(f"SELECT {i}, {record.format(a=a, b=b)}" for i, a, b in RECORDS)
    options = " ENGINE = MergeTree ORDER BY i" if engine == "clickhouse" else ""
    runner.setup(
        *drop,
        *["CREATE TYPE stored_pair AS (a bigint, b bigint)"] * (engine == "psql"),
        f"CREATE TABLE {table} (i INT, r {type_}){options}",
        f"INSERT INTO {table} {values}",
    )
    session = runner.session()
    try:
        for name, (rule, expected) in CASES.items():
            source = READ.format(table=table) + rule
            types = types_held(source, engine, session) if known else None
            _, rows = run_plan(synalog.plan(source, "Q", engine=engine, types=types), session)
            assert {tuple(map(int, row)) for row in rows} == expected, name
    finally:
        session.close()
        runner.setup(*drop)
