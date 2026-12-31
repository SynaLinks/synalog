"""Self-checking programs: every ``.l`` file under ``tests/programs/`` states
what synalog must do with it, in ``# Expect:`` lines, and runs on an in-memory
DuckDB and SQLite with the facts it defines itself, executed by synalog
(`synalog.execute`): both engines must give the same answer. Adding a test is adding a file.

    # Expect: valid                        the verifier finds no error
    # Expect: error <text>                 an error (parse or verifier) contains <text>
    # Expect: warning <text>               a warning contains <text>
    # Expect: quiet                        the verifier gives no warning
    # Expect: rows <Pred> = <rows>         running <Pred> returns exactly <rows> (a Python literal)
    # Expect: holds <Pred>.<name>          the assertion has no counterexample, and <Pred> has rows
    # Expect: violated <Pred>.<name> <n>   the assertion has exactly <n> counterexamples
    # Expect: counterexamples <Pred>.<name> = <rows>   exactly these counterexamples
    # Expect: status <Pred>.<name> <s>     the assertion's status: pending, unchecked, unsupported
    # Expect: statement <Pred>.<name> = <text>   the assertion is reported with exactly this statement
    # Expect: dependencies <Pred> = <names>        what <Pred> depends on (a Python list, sorted)
    # Expect: same-sql <Pred>              <Pred> compiles to the same SQL without the @Assert lines
    # Expect: page <Pred> <limit> <offset> = <rows>    compile(limit=, offset=) returns <rows>
    # Expect: search <Pred> <pattern> = <rows>         search(pattern) returns <rows>
    # Expect: compile-error <Pred> <text>  compile() refuses <Pred> with an error containing <text>
    # Expect: run-error <Pred> <text>      running <Pred> fails on every engine with an error containing <text>
    # Expect: within <seconds>             each `rows` expectation runs within <seconds> on each engine
    # Table: <name>(<column>: <Type>, ...) = <rows>    a table the program reads, made first (tables.py)
    # Requires: sqlite <version>           SQLite runs it from that version: older, the program runs on DuckDB only

Run with: python -m pytest tests/cli/test_programs.py
"""

from __future__ import annotations

import ast
import contextlib
import re
import sys
import tempfile
import time
from pathlib import Path

import pytest

import synalog

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from tables import statements  # noqa: E402
from values import in_order, same  # noqa: E402

PROGRAMS = Path(__file__).resolve().parents[1] / "programs"
ENGINES = ("duckdb", "sqlite")

REQUIRES = re.compile(r"^#\s*Requires:\s*sqlite\s+(\S+)\s*$", re.MULTILINE)


def engines(source: str) -> tuple[str, ...]:
    """The engines that run ``source`` here: SQLite only from the version its
    ``# Requires: sqlite`` names (`Median=` orders inside an aggregate, SQLite
    3.44), as Python links whichever SQLite its platform has."""
    import sqlite3

    m = REQUIRES.search(source)
    if m and tuple(map(int, sqlite3.sqlite_version.split("."))) < tuple(map(int, m.group(1).split("."))):
        return tuple(e for e in ENGINES if e != "sqlite")
    return ENGINES
EXPECT = re.compile(r"^#\s*Expect:\s*([\w-]+)\s*(.*)$")


def programs() -> list[Path]:
    return sorted(PROGRAMS.rglob("*.l"))


def expectations(source: str) -> list[tuple[str, str]]:
    found = [m.groups() for line in source.splitlines() if (m := EXPECT.match(line.strip()))]
    return [(kind, rest.strip()) for kind, rest in found]


def check(source: str, root: str) -> tuple[list[str], list[str]]:
    """The verifier's (errors, warnings); a parse error is an error."""
    try:
        return synalog.check(source, import_root=[root], assertions=False)
    except ValueError as e:
        return [str(e)], []


def assertion(source: str, root: str, ref: str) -> dict:
    predicate, name = ref.split(".", 1)
    for a in synalog.assertions(source, import_root=[root]):
        if a["predicate"] == predicate and a["name"] == name:
            return a
    raise AssertionError(f"no assertion {ref} in the program")


def execute(source: str, root: str, engine: str, predicate: str, **options):
    """`synalog.execute`, on a database of its own that holds the program's tables."""
    if not (made := statements(engine, source)):
        return synalog.execute(source, predicate, engine=engine, import_root=[root], **options)
    import sqlite3

    import duckdb

    with tempfile.TemporaryDirectory() as project:
        with contextlib.closing({"duckdb": duckdb, "sqlite": sqlite3}[engine].connect(f"{project}/data.db")) as db:
            for statement in made:
                db.execute(statement)
            db.commit()
        Path(project, "synalog.toml").write_text(f'[connection]\nengine = "{engine}"\npath = "data.db"\n')
        return synalog.execute(source, predicate, engine=engine, project=project, import_root=[root], **options)


def rows(source: str, root: str, predicate: str, **options) -> list[tuple]:
    """The rows of ``predicate``, executed by synalog (``options`` as
    ``synalog.execute``'s), the same on every engine."""
    found = {}
    run_on = engines(source)
    for engine in run_on:
        result = execute(source, root, engine, predicate, **options)
        found[engine] = [tuple(row) for row in result[1]]
    first, *others = run_on
    for engine in others:
        # Engines agree on the rows; their order is the expectation's to check.
        assert same(engine, in_order(found[engine]), in_order(found[first])), (
            f"{predicate}: {engine} {found[engine]} != {first} {found[first]}"
        )
    return found[first]


def counterexamples(source: str, root: str, ref: str) -> list[tuple]:
    """The counterexamples of an assertion, the same on every engine."""
    predicate, name = ref.split(".", 1)
    found = {}
    for engine in ENGINES:
        result = execute(source, root, engine, predicate, assertion=name)
        found[engine] = in_order(result[1])
    first, *others = ENGINES
    for engine in others:
        assert same(engine, found[engine], found[first]), f"{ref}: {engine} {found[engine]} != {first} {found[first]}"
    return found[first]


@pytest.mark.parametrize("path", programs(), ids=lambda p: str(p.relative_to(PROGRAMS)))
def test_program(path: Path):
    source = path.read_text()
    root = str(path.parent)
    expected = expectations(source)
    assert expected, f"{path.name} states no '# Expect:' line"
    within = next((float(rest) for kind, rest in expected if kind == "within"), None)
    errors, warnings = check(source, root)
    for kind, rest in expected:
        if kind == "valid":
            assert errors == [], f"expected no error, got {errors}"
        elif kind == "error":
            assert any(rest in e for e in errors), f"no error containing {rest!r} in {errors}"
        elif kind == "warning":
            assert any(rest in w for w in warnings), f"no warning containing {rest!r} in {warnings}"
        elif kind == "quiet":
            assert warnings == [], f"expected no warning, got {warnings}"
        elif kind == "rows":
            predicate, literal = (part.strip() for part in rest.split("=", 1))
            assert errors == [], f"the program does not verify: {errors}"
            started = time.monotonic()
            got = rows(source, root, predicate)
            elapsed = time.monotonic() - started
            want = [tuple(row) for row in ast.literal_eval(literal)]
            assert same(ENGINES[0], got, want), f"{predicate}: got {got}, expected {want}"
            if within is not None:
                # `rows` runs the predicate on every engine.
                assert elapsed <= within * len(ENGINES), f"{predicate}: {elapsed:.1f}s, past {within}s per engine"
        elif kind == "holds":
            assert errors == [], f"the program does not verify: {errors}"
            assert assertion(source, root, rest)["status"] == "unchecked"
            found = counterexamples(source, root, rest)
            assert found == [], f"{rest} has counterexamples {found}"
            predicate = rest.split(".", 1)[0]
            assert rows(source, root, predicate), f"{rest} holds only because {predicate} is empty"
        elif kind == "violated":
            ref, count = rest.rsplit(" ", 1)
            assert errors == [], f"the program does not verify: {errors}"
            found = counterexamples(source, root, ref)
            assert len(found) == int(count), f"{ref}: {len(found)} counterexamples {found}, expected {count}"
        elif kind == "counterexamples":
            ref, literal = (part.strip() for part in rest.split("=", 1))
            assert errors == [], f"the program does not verify: {errors}"
            found = counterexamples(source, root, ref)
            want = in_order(ast.literal_eval(literal))
            assert same(ENGINES[0], found, want), f"{ref}: got {found}, expected {want}"
        elif kind == "page":
            spec, literal = (part.strip() for part in rest.split("=", 1))
            predicate, limit, offset = spec.split()
            assert errors == [], f"the program does not verify: {errors}"
            got = rows(source, root, predicate, limit=int(limit), offset=int(offset))
            want = [tuple(row) for row in ast.literal_eval(literal)]
            assert same(ENGINES[0], got, want), f"{spec}: got {got}, expected {want}"
        elif kind == "search":
            spec, literal = (part.strip() for part in rest.split("=", 1))
            predicate, pattern = spec.split(" ", 1)
            assert errors == [], f"the program does not verify: {errors}"
            got = rows(source, root, predicate, pattern=pattern)
            want = [tuple(row) for row in ast.literal_eval(literal)]
            assert same(ENGINES[0], got, want), f"{spec}: got {got}, expected {want}"
        elif kind == "compile-error":
            predicate, text = rest.split(" ", 1)
            with pytest.raises(ValueError) as refused:
                synalog.compile(source, predicate, engine="duckdb", import_root=[root])
            assert text in str(refused.value), f"{refused.value}"
        elif kind == "run-error":
            predicate, text = rest.split(" ", 1)
            for engine in ENGINES:
                with pytest.raises(Exception) as failed:  # noqa: B017, PT011 — each engine has its own error
                    execute(source, root, engine, predicate)
                assert text in str(failed.value), f"{engine}: {failed.value}"
        elif kind == "same-sql":
            bare = "\n".join(line for line in source.splitlines() if not line.lstrip().startswith("@Assert"))
            with_assertions = synalog.compile(source, rest, engine="duckdb", import_root=[root])
            assert with_assertions == synalog.compile(bare, rest, engine="duckdb", import_root=[root])
        elif kind == "status":
            ref, status = rest.rsplit(" ", 1)
            assert assertion(source, root, ref)["status"] == status
        elif kind == "statement":
            ref, text = (part.strip() for part in rest.split("=", 1))
            assert assertion(source, root, ref)["statement"] == text
        elif kind == "dependencies":
            predicate, literal = (part.strip() for part in rest.split("=", 1))
            got = synalog.dependencies(source, import_root=[root]).get(predicate)
            assert got == ast.literal_eval(literal), f"{predicate} depends on {got}"
        elif kind == "within":
            pass  # checked by each `rows` expectation
        else:
            raise AssertionError(f"unknown expectation {kind!r}")


def test_there_are_programs():
    assert len(programs()) >= 100


# What the compiler writes itself, never in a program.
COMPILER_INTERNALS = {
    "Aggr", "Container", "MagicalEntangle", "SynalogAscending", "SynalogDescending", "SynalogHeld", "SynalogItem", "SynalogOrderKey",
    "SynalogPicked", "ValueOfUnnested",
}  # fmt: skip
#: Built-ins a program runs by an operator, which the parser names so.
OPERATORS = {"Agg+": "+=", "Agg++": "++="}


def test_every_builtin_runs_in_a_program():
    """Every built-in a program can call is called by one of tests/programs,
    which run on every engine: one that is not interchangeable fails there."""
    text = "\n".join(p.read_text() for p in PROGRAMS.rglob("*.l"))
    named = [n for n in synalog.builtin_functions() if re.match(r"^[A-Z]", n)]
    def runs(name: str) -> bool:
        if name in OPERATORS:
            return OPERATORS[name] in text
        return re.search(rf"\b{re.escape(name)}\s*(\(|=)", text) is not None

    missing = [n for n in named if n not in COMPILER_INTERNALS and not runs(n)]
    assert not missing, f"built-ins no program runs: {missing}"
