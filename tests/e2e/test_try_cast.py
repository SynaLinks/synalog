"""`TryCast`: the value, or null where there is none, the same on every engine."""

from __future__ import annotations

import pytest

import synalog

ENGINES = ("duckdb", "sqlite", "psql", "mysql", "clickhouse", "trino", "presto", "databricks", "bigquery")
CASES = {
    "BIGINT": {
        '"12"': 12, '" 12 "': 12, '"1.5"': 2, '"-2.5"': -3, '"1e3"': 1000, '"9007199254740993"': 9007199254740993,
        '"abc"': None, '""': None, '"9223372036854775808"': None, "2.5": 3, "7": 7, "null": None,
    },
    "INTEGER": {'"5"': 5, '"3000000000"': None},
    "DOUBLE": {'"1.5"': 1.5, '" 2 "': 2, '"abc"': None, "3": 3},
    "DECIMAL(5,2)": {'"1.255"': 1.26, '"abc"': None, '"12345"': None, "1.5": 1.5},
    "DATE": {'"2024-01-31"': "2024-01-31", '"2024-13-01"': None, '"2024-02-31"': None, '"abc"': None},
}  # fmt: skip


@pytest.mark.parametrize("type_", CASES)
@pytest.mark.parametrize("engine", [pytest.param(e, marks=pytest.mark.engine(e)) for e in ENGINES])
def test_try_cast(engine, type_, runner_for):
    named = "DOUBLE PRECISION" if (engine, type_) == ("psql", "DOUBLE") else type_
    for value, expected in CASES[type_].items():
        # Read from a rule, and written in the call.
        for program in (f'F(s: {value});\nQ(v: TryCast(s, "{named}")) :- F(s:);', f'Q(v: TryCast({value}, "{named}"));'):
            [(got,)] = runner_for(engine).run_plan(synalog.plan(program, "Q", engine=engine))
            got = None if got is None else str(got) if type_ == "DATE" else type(expected or 0)(got)
            assert got == expected, (program, got)
