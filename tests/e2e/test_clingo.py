"""`Clingo(...)` on every engine: the examples of docs/language/constrained-search.md give
the rows they give on DuckDB."""

from __future__ import annotations

import re
from pathlib import Path

import pytest

from conftest import ENGINES
from test_e2e import _normalize_value

PAGE = Path(__file__).resolve().parents[2] / "docs/language/constrained-search.md"
EXAMPLES = dict(zip(("Painted", "Order", "Bag"), re.findall(r"```synalog\n(.*?)```", PAGE.read_text(), re.S)))
# A text the engines' literals and splits must keep as it is.
EXAMPLES["Kept"] = r"""
Raw(x: "it's"); Raw(x: 'say "hi"'); Raw(x: "a\b"); Raw(x: "é ∀, (x)"); Raw(x: "");
Item(x:, n:) :- a_table(x:, n:);
Items() List= ClingoFact("Item", [x, ToString(Length(x))]) :- Raw(x:);
None() cantbe :- Item(x: "never");
@ConstrainedSearch(Kept, models_limit: 10);
@OrderBy(Kept, "n", "x");
Kept(x:, n:) :- ExtractClingoCall(x, n, predicate: "Item") == Clingo(["Item", "None"], Items());
"""


@pytest.mark.parametrize("engine", [e for e in ENGINES if e != "duckdb"])
@pytest.mark.parametrize("predicate", EXAMPLES)
def test_example(runner_for, engine, predicate):
    import synalog

    source = EXAMPLES[predicate]
    steps = synalog.plan(source, predicate, engine=engine)
    got = [_normalize_value(tuple(row)) for row in runner_for(engine).run_plan(steps)]
    expected = [_normalize_value(row) for row in synalog.execute(source, predicate, engine="duckdb")[1]]
    assert got and got == expected
