"""End-to-end tests: compile every fixture with the synalog Python API and
execute the generated SQL on a real engine.

Two layers:
  1. Execution — the SQL is valid for the dialect and runs without error.
  2. Cross-engine consistency — every engine returns the same rows as DuckDB
     (the in-process reference engine), compared by `values.check`.
"""

from __future__ import annotations

import functools

import pytest

from conftest import ENGINES, fixture_names, plan_fixture, same_program_as_duckdb
from runners import BigQueryRunner
from values import check, in_order

# ---------------------------------------------------------------------------
# Layer 1: every fixture executes on its engine
# ---------------------------------------------------------------------------

def _params():
    return [pytest.param(engine, name, id=f"{engine}-{name}") for engine in ENGINES for name in fixture_names(engine)]


@functools.cache
def _engine_rows(engine: str, name: str, judging: bool) -> list[tuple]:
    """The rows of a fixture on an engine, run once per test process: both
    layers read them (a fixture's script can be long on the JVM engines).
    `judging` (`BigQueryRunner.judging`) keeps those of Google's implementation apart."""
    from runners import make_runner

    return make_runner(engine).run_plan(plan_fixture(engine, name))


@pytest.mark.parametrize(("engine", "name"), _params())
def test_fixture_executes(runner_for, engine, name):
    runner_for(engine)  # skips when the engine is unavailable
    assert isinstance(_engine_rows(engine, name, BigQueryRunner.judging), list)


# ---------------------------------------------------------------------------
# Layer 2: results agree with DuckDB
# ---------------------------------------------------------------------------

# Fixtures aggregating arrays without an element order (++= / ArrayConcatAgg):
# each engine concatenates in its own order, so arrays are compared as sorted
# multisets instead of sequences.
UNORDERED_ARRAYS = {"23_combine"}


@functools.cache
def _reference_rows(name: str) -> list[tuple]:
    from runners import make_runner

    return make_runner("duckdb").run_plan(plan_fixture("duckdb", name))


def _cross_engine_params():
    # A fixture whose .l program differs from DuckDB's gives other rows by design.
    duckdb = set(fixture_names("duckdb"))
    return [
        pytest.param(engine, name, id=f"{engine}-{name}")
        for engine in ENGINES
        if engine != "duckdb"
        for name in fixture_names(engine)
        if name in duckdb and same_program_as_duckdb(engine, name)
    ]


@pytest.mark.parametrize(("engine", "name"), _cross_engine_params())
def test_matches_duckdb(runner_for, engine, name):
    runner_for(engine)  # skips when the engine is unavailable
    unordered = name in UNORDERED_ARRAYS
    rows, expected = in_order(_engine_rows(engine, name, BigQueryRunner.judging), unordered), in_order(_reference_rows(name), unordered)
    check(f"{name} on {engine}, against duckdb", engine, rows, expected)


# ---------------------------------------------------------------------------
# Layer 3: regex search (synalog.search) executes on every live engine
# ---------------------------------------------------------------------------

# Self-contained program (facts only) so it compiles and runs on every engine
# without external tables.
SEARCH_PROGRAM = """\
@OrderBy(Customer, "name");
Customer(name:, city:) :- Raw(name:, city:);
Raw(name: "Acme Corp", city: "Paris");
Raw(name: "Globex", city: "Berlin");
Raw(name: "Initech", city: "Acmeville");
"""

# "Acme" matches "Acme Corp" by name and "Initech" by its city "Acmeville".
# A plain literal (no inline flags) keeps the pattern portable across every
# engine's regex flavor (POSIX ~, REGEXP, regexp_matches, REGEXP_LIKE).
SEARCH_EXPECTED = [("Acme Corp", "Paris"), ("Initech", "Acmeville")]


@pytest.mark.parametrize("engine", ENGINES)
def test_search_executes_and_filters(runner_for, engine):
    """search() must produce SQL that runs on each engine and OR-matches the
    regex across all columns — exercising the per-dialect string cast
    (TEXT/VARCHAR/STRING) and regex operator, and the preamble placement."""
    import synalog

    runner = runner_for(engine)
    sql = synalog.search(SEARCH_PROGRAM, "Customer", "Acme", engine=engine)
    assert runner.run(sql) == SEARCH_EXPECTED
