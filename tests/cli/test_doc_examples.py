"""The Synalog examples of the documentation and README verify.

Examples are often excerpts: they reference tables and predicates defined
elsewhere, or show a fragment of a body. A fragment that does not parse is
skipped; an excerpt may leave predicates undefined. Anything else the
verifier reports is a mistake in the example, which an agent would copy.

Run with: python -m pytest tests/cli/test_doc_examples.py
"""

from __future__ import annotations

import importlib.util
import re
from pathlib import Path

import pytest

import synalog

ROOT = Path(__file__).resolve().parents[2]
SOURCES = [ROOT / "README.md", *sorted((ROOT / "docs").rglob("*.md"))]
# The README's blocks are "python synalog": GitHub has no colours for Synalog, and reads the first word.
BLOCK = re.compile(r"```(?:python )?synalog\n(.*?)```", re.S)

#: Errors that only say the excerpt leaves out what it refers to.
EXCERPT = (
    "Undefined predicate",
    "Undefined function",
    "Missing @OrderBy",
    "undefined predicate",  # in a directive, a functor or an assertion
    "Imported file not found",
)


def examples():
    for path in SOURCES:
        for i, match in enumerate(BLOCK.finditer(path.read_text())):
            yield pytest.param(match.group(1), id=f"{path.relative_to(ROOT)}#{i}")


@pytest.mark.parametrize("source", examples())
def test_example_verifies(source: str):
    try:
        errors, _ = synalog.check(source, assertions=False)
    except ValueError:
        pytest.skip("a fragment, not a program")
    mistakes = [e for e in errors if not any(text in e for text in EXCERPT)]
    assert mistakes == []


def _run_py():
    """docs/examples/run.py, which writes the logs the documentation shows."""
    spec = importlib.util.spec_from_file_location("docs_examples_run", ROOT / "docs" / "examples" / "run.py")
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


PROGRAMS = sorted((ROOT / "docs" / "examples").glob("*.l"))
PROJECTS = sorted(p.parent for p in (ROOT / "docs" / "examples").glob("*/synalog.toml"))


@pytest.mark.parametrize("path", PROGRAMS + PROJECTS, ids=lambda p: p.name)
def test_log_is_what_the_example_prints(path: Path):
    pytest.importorskip("duckdb")
    run = _run_py()
    log = run.run_project(path) if path.is_dir() else run.run_example(path)
    assert log == path.with_suffix(".log").read_text(), "run docs/examples/run.py and review the logs it writes"
