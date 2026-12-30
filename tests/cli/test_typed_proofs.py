"""Proofs that use the declared types, against a database that has them or not."""

from __future__ import annotations

import pytest
from click.testing import CliRunner

from synalog import _synalog
from synalog.cli import main

pytestmark = pytest.mark.skipif(not _synalog.HAS_PROVER, reason="built without the prover")

PROGRAM = """T(id:, x:) :- t(id:, x:), id ~ {id}, x ~ {x};
P(id:) :- T(id:, x:);
@Assert(P, itself: "∀ id, P id → ∃ other, P other ∧ other = id");
"""


@pytest.fixture
def verify(tmp_path):
    def run(id="Required(Int)", x="Float", rows="1,1.5\n2,2.5\n"):
        (tmp_path / "t.csv").write_text("id,x\n" + rows)
        return CliRunner().invoke(main, ["-c", PROGRAM.format(id=id, x=x), "verify", "--load", f"t={tmp_path / 't.csv'}"])

    return run


def test_required_proves_it(verify):
    result = verify()
    assert result.exit_code == 0, result.output
    assert "proved for every database where" in result.output and "t.id is never null" in result.output


def test_a_null_where_none_is_declared(verify):
    result = verify(rows="1,1.5\n,2.5\n")
    assert result.exit_code == 1
    assert "is declared Required, and has nulls" in result.output
    assert "P.itself is violated" in result.output and "proved" not in result.output


def test_a_wrong_type_proves_nothing(verify):
    result = verify(x="Int")
    assert result.exit_code == 1
    assert "✓ P.itself holds" in result.output and "proved" not in result.output
