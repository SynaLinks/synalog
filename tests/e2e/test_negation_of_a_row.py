"""A negation tied to the outer row, on stored tables of each type.

ClickHouse reads some correlated subqueries wrong: the compiler writes a
negation tied to values of the outer row, computed ones included, as `NOT IN`.
"""

from __future__ import annotations

import pytest

import synalog

ROWS = [(0, 5), (1, 1), (2, 1), (3, 7), (4, 1)]
NEGATIONS = {
    "~T(i: i + 1, x:)": lambda i, x, j, y: j == i + 1 and y == x,
    "~(T(i: j, x:), j > i)": lambda i, x, j, y: j > i and y == x,
    "~(T(i: j, x:), j > i + 1)": lambda i, x, j, y: j > i + 1 and y == x,
    "~(T(x: y), y > x)": lambda i, x, j, y: y > x,
    "~(T(x: y), y == x + 2)": lambda i, x, j, y: y == x + 2,
    "~(T(x: y), y + 2 == x)": lambda i, x, j, y: y + 2 == x,
    "~(T(i: j, x: y), (j > i || y == x + 1))": lambda i, x, j, y: j > i or y == x + 1,
}


@pytest.mark.engine("clickhouse")
@pytest.mark.parametrize("engine", ["clickhouse"])
@pytest.mark.parametrize("type_", ["Int64", "Nullable(Int64)", "Float64"])
def test_a_negation(engine, type_, runner_for):
    runner = runner_for(engine)
    table = "synalog.negated"
    runner.setup(
        f"DROP TABLE IF EXISTS {table}",
        f"CREATE TABLE {table} (i {type_}, x {type_}) ENGINE = MergeTree ORDER BY tuple()",
        f"INSERT INTO {table} VALUES {', '.join(map(str, ROWS))}",
    )
    try:
        for negation, matches in NEGATIONS.items():
            source = f"T(i:, x:) :- `{table}`(i:, x:);\nQ(i:) :- T(i:, x:), {negation};"
            got = sorted(int(i) for i, in runner.run_plan(synalog.plan(source, "Q", engine=engine)))
            assert got == [i for i, x in ROWS if not any(matches(i, x, j, y) for j, y in ROWS)], negation
    finally:
        runner.setup(f"DROP TABLE {table}")
