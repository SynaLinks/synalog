"""Nothing proved is ever violated, on the servers.

The oracle of tests/cli/test_proofs.py, on each engine that needs a server:
random programs are proved, then run on random databases.
`SYNALOG_PROOF_PROGRAMS` sets how many programs are tried.
"""

from __future__ import annotations

import os
import sys
from pathlib import Path

import pytest

import synalog
from googlesql import GoogleSqlSession
from synalog.checking import refuted_types

sys.path.insert(0, str(Path(__file__).parent.parent / "cli"))
from test_proofs import Server, try_programs

ENGINES = ["psql", "mysql", "clickhouse", "trino", "presto", "databricks", "bigquery"]


@pytest.mark.parametrize("engine", [pytest.param(engine, marks=pytest.mark.engine(engine)) for engine in ENGINES])
@pytest.mark.parametrize("fractions", [False, True], ids=["integers", "fractions"])
def test_nothing_proved_is_ever_violated(engine, fractions, runner_for):
    session = runner_for(engine).session()
    programs = int(os.environ.get("SYNALOG_PROOF_PROGRAMS", 20))
    seed = int(os.environ.get("SYNALOG_PROOF_SEED", 0))
    # The emulator wraps around past 64 bits, where BigQuery stops.
    judge = GoogleSqlSession() if engine == "bigquery" else None
    try:
        count = try_programs(seed, programs, 5, {engine: Server(engine, session, judge)}, fractions=fractions)
    finally:
        session.close()
    print(engine, count)
    assert count["runs of proved"] and count["violated"], count


def sums(engine: str, statement: str) -> dict:
    source = f"T(x:) :- proof_types(n: x);\nP(v? += x) distinct :- T(x:), x > 0;\n@Assert(P, s: '{statement}');"
    return synalog.prove(source, "P", "s", engine=engine)


@pytest.mark.parametrize("engine", [pytest.param(engine, marks=pytest.mark.engine(engine)) for engine in ENGINES])
def test_a_proof_takes_the_types_of_the_server(engine, runner_for):
    runner = runner_for(engine)
    table = "synalog.proof_types" if engine in ("clickhouse", "mysql") else "proof_types"
    name = {"clickhouse": "Nullable({})"}.get(engine, "{}").format
    double = {"psql": "DOUBLE PRECISION", "clickhouse": "Float64", "bigquery": "FLOAT64"}.get(engine, "DOUBLE")
    integer, boolean = ("Int64", "Bool") if engine == "clickhouse" else ("BIGINT", "BOOLEAN")
    options = " ENGINE = MergeTree ORDER BY tuple()" if engine == "clickhouse" else ""
    runner.setup(
        f"DROP TABLE IF EXISTS {table}",
        f"CREATE TABLE {table} (n {name(integer)}, m {name(integer)}, f {name(double)}, b {name(boolean)}){options}",
        f"INSERT INTO {table} VALUES ({2**63 - 1}, 1, 0.5, true), ({2**63 - 2}, 2, 1.5, false)",
    )
    session = runner.session()
    session.engine = engine

    def refuted(rule: str, statement: str = "∀ x, P x → x = x") -> str | None:
        proof = synalog.prove(f"T(n:, m:, f:, b:) :- {table}(n:, m:, f:, b:);\n{rule}\n@Assert(P, s: '{statement}');", "P", "s", engine=engine)
        assert proof["proved"], proof
        return refuted_types(proof, session)[0]

    try:
        assert refuted("P(x: n + 1) :- T(n:, m:), n < 5, n > 0;", "∀ x, P x → x > 1") is None
        assert refuted("P(x: b) :- T(b:), b;") is None
        assert "holds 64-bit integers" in refuted("P(x: f + 1) :- T(f:), f < 5, f > 0;", "∀ x, P x → x > 1")
        # A NaN is not equal to itself there.
        floats = refuted("P(x: f) :- T(f:), f > 1;")
        assert (floats is not None) == (engine in ("clickhouse", "trino", "presto", "bigquery")), floats
        # A sum of positive integers never wraps around to a negative one.
        assert sums(engine, "∀ v, P v → v > 0")["proved"]
    finally:
        session.close()
        runner.setup(f"DROP TABLE IF EXISTS {table}")


@pytest.mark.parametrize("engine", [pytest.param(engine, marks=pytest.mark.engine(engine)) for engine in ENGINES])
def test_verify_on_an_open_session(engine, runner_for):
    runner = runner_for(engine)
    table = "synalog.verified" if engine in ("clickhouse", "mysql") else "verified"
    integer, options = ("Int64", " ENGINE = MergeTree ORDER BY tuple()") if engine == "clickhouse" else ("BIGINT", "")
    runner.setup(f"DROP TABLE IF EXISTS {table}", f"CREATE TABLE {table} (n {integer}){options}", f"INSERT INTO {table} VALUES (1), (7)")
    session = runner.session()
    session.engine = engine
    source = f"""T(n:) :- {table}(n:);
@Assert(P, positive: "∀ x, P x → x > 0");
P(n:) :- T(n:);
@Assert(Q, positive: "∀ x, Q x → x > 0", large: "∀ x, Q x → x > 5");
Q(n:) :- P(n:), n < 10;
"""
    try:
        found = synalog.verify(source, open_session=session)
    finally:
        session.close()
        runner.setup(f"DROP TABLE IF EXISTS {table}")
    by_name = {f"{a['predicate']}.{a['name']}": a for a in found["assertions"]}
    assert {label: a["status"] for label, a in by_name.items()} == {"P.positive": "holds", "Q.positive": "proved", "Q.large": "violated"}, by_name
    assert by_name["Q.positive"]["given"] == ["P.positive"] and [int(x) for (x,) in by_name["Q.large"]["rows"]] == [1]
