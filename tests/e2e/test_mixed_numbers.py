"""Whole numbers and floats together, in one expression, one list or the rules
of one predicate, and an aggregation with no key, whose one row is always there."""

from __future__ import annotations

import json

import pytest

import synalog

ENGINES = ("duckdb", "sqlite", "psql", "mysql", "clickhouse", "trino", "presto", "databricks", "bigquery")
on = pytest.mark.parametrize("engine", [pytest.param(e, marks=pytest.mark.engine(e)) for e in ENGINES])


def plain(v):
    if isinstance(v, str) and v[:1] == "[":
        v = json.loads(v)
    return tuple(plain(x) for x in v) if isinstance(v, (list, tuple)) else v if v is None else float(v)


def answer(runner_for, engine, source) -> list:
    return sorted((plain(tuple(r)) for r in runner_for(engine).run_plan(synalog.plan(source, "Q", engine=engine))), key=repr)


F = "F(i: 1, n: ToInt64(3), x: ToFloat64(2.5));\nF(i: 2, n: ToInt64(4), x: null);\nF(i: 3, n: null, x: ToFloat64(1.5));\n"
R = "R(v: n) :- F(n:);\nR(v: x) :- F(x:);\n"
MIXED = {
    "Coalesce": ("P(v: Coalesce(x, n)) distinct :- F(n:, x:);\nQ(v:) :- P(v:);", [(1.5,), (2.5,), (4,)]),
    "if": ("P(v: (if i > 1 then n else x)) distinct :- F(i:, n:, x:);\nQ(v:) :- P(v:);", [(2.5,), (4,), (None,)]),
    "Greatest": ("P(v: Greatest(x, n)) distinct :- F(n:, x:);\nQ(v:) :- P(v:);", [(3,), (None,)]),
    "Least": ("P(v: Least(x, n, 3)) distinct :- F(n:, x:);\nQ(v:) :- P(v:);", [(2.5,), (None,)]),
    "two rules": (R + "Q(v:, c? += 1) distinct :- R(v:);", [(1.5, 1), (2.5, 1), (3, 1), (4, 1), (None, 2)]),
    "a sum of two rules": (R + "Q(s? += v, m? Max= v) distinct :- R(v:);", [(11, 4)]),
    "|": ("Q(v:) distinct :- F(n: v) | F(x: v);", [(1.5,), (2.5,), (3,), (4,), (None,)]),
    "a list": ("Q(v:) distinct :- F(i: 1, n:, x:), v in [n, x];", [(2.5,), (3,)]),
    "rules of lists": ("R(v: [n]) :- F(i: 1, n:);\nR(v: [x]) :- F(i: 1, x:);\nQ(v:) distinct :- R(v:);", [((2.5,),), ((3,),)]),
    # A count, a size or an absolute value is unsigned on ClickHouse.
    "Abs": ("R(v: Abs(n)) :- F(n:);\nR(v: 0 - n) :- F(n:);\nQ(v:) distinct :- R(v:);", [(-4,), (-3,), (3,), (4,), (None,)]),
    "a sum of Abs": ("A(c? += Abs(n)) distinct :- F(n:);\nR(v: c) :- A(c:);\nR(v: n) :- F(i: 1, n:);\nQ(v:) distinct :- R(v:);", [(3,), (7,)]),
    "Count": ("A(c? Count= i) distinct :- F(i:);\nR(v: c) :- A(c:);\nR(v: n) :- F(i: 2, n:);\nQ(v:) distinct :- R(v:);", [(3,), (4,)]),
    "Size, Length, Strpos": ("Q(v:) distinct :- F(i: 1, n:), v in [n, Size([n]), Length(\"ab\"), Strpos(\"abcde\", \"e\")];", [(1,), (2,), (3,), (5,)]),
    # So is a number written out, and what is computed from it.
    "numbers written out": ("T(x: 5000000000);\nT(x: 3);\nQ(v: (if x > 4 then x else 0 - x)) distinct :- T(x:);", [(-3,), (5000000000,)]),
    "a product": ("T(x: 4000000000);\nR(v: x * 2) :- T(x:);\nR(v: 0 - x) :- T(x:);\nQ(v:) distinct :- R(v:);", [(-4000000000,), (8000000000,)]),
    "a product of small ones": ("R(v: 2 * 2 * 2 * 2 * 2);\nR(v: ToInt64(-1));\nQ(v:) distinct :- R(v:);", [(-1,), (32,)]),
    # A quotient is a float, and so is a fraction written out.
    "a quotient": ("R(v: n / 2) :- F(i: 1, n:);\nR(v: n * 2) :- F(i: 1, n:);\nQ(v:) distinct :- R(v:);", [(1.5,), (6,)]),
    "a fraction written out": ("Q(v: (if i > 1 then n else 0.5)) distinct :- F(i:, n:);", [(0.5,), (4,), (None,)]),
    "Greatest of Abs": ("Q(v: Greatest(n, Abs(n), Size([n]))) :- F(i: 1, n:);", [(3,)]),
    "ArrayConcat": ("P(v: ArrayConcat([n], [x])) :- F(i: 1, n:, x:);\nQ(n: Size(Unique(v))) :- P(v:);", [(2,)]),
}


@on
@pytest.mark.parametrize("read", MIXED)
def test_whole_numbers_and_floats(engine, read, runner_for):
    rules, expected = MIXED[read]
    assert answer(runner_for, engine, F + rules) == sorted((plain(row) for row in expected), key=repr)


NONE = 'T(a: 3);\nP(k? += a) distinct :- T(a:), a > 5;\nN(k? += a) distinct :- T(a:), ~T(a:);\n'


@on
@pytest.mark.parametrize("of", ["P", "N"])
def test_an_aggregation_over_no_rows_is_a_row(engine, of, runner_for):
    assert answer(runner_for, engine, NONE + f"Q(x: 1) :- ~{of}();") == []
    assert answer(runner_for, engine, NONE + f"Q(x? Max= 1) distinct :- {of}();") == [(1,)]
    assert answer(runner_for, engine, NONE + f"Q(x: 1) distinct :- {of}();") == [(1,)]
