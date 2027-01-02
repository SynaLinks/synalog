"""A whole number past 64 bits is never a wrong one, on any engine, nor is a
decimal past 38 digits.

ClickHouse wraps around and SQLite goes on with floats: the compiler writes a
check there. Each engine either stops, or gives the exact result in a larger
type (a sum on DuckDB, PostgreSQL and MySQL).
"""

from __future__ import annotations

import re
from decimal import Decimal

import pytest

import synalog
from conftest import ENGINES, table_steps

MOST = 2**63 - 1
V = "V(a: {0}, b: {1}, c: 1.5);\n"

#: The expression of `a` and `b`, their values, and the exact result.
CASES = {
    "add": ("a + b", MOST, 1, MOST + 1),
    "subtract": ("0 - a - b", MOST, 2, -MOST - 2),
    "multiply": ("a * b", MOST, 3, MOST * 3),
    "multiply twice": ("a * b * b", 2**40, 2**20, 2**80),
    "within a function": ("Greatest(a + b, 0) + 1", MOST, 1, MOST + 2),
    "within a condition": ("(if a * 2 > 0 then 1 else 0)", MOST, 0, 1),
    "the most": ("a + b", MOST - 1, 1, MOST),
    "the least": ("0 - a - b", MOST, 1, -(2**63)),
    "small": ("(a + b) * a - b", 7, 5, 79),
    "a sum negated": ("-(a + b) - (a - b)", 7, 5, -14),
    "a difference taken away": ("a - (b - a) - (-b)", 7, 5, 14),
    "a sum negated past": ("-(a + b)", MOST, 5, -MOST - 5),
    "nested": ("Abs(Abs(Abs(a - b) - b) - b) + a", 7, 5, 9),
}

SUMS = {"past": (MOST, MOST, 2 * MOST), "the most": (MOST - 5, 5, MOST), "small": (3, 4, 7)}


#: What `run` gives when the engine stops at an overflow: a null is a wrong answer.
STOPPED = object()


def run(engine: str, runner_for, source: str):
    """The one value of Q, or `STOPPED`."""
    try:
        [(value,)] = runner_for(engine).run_plan(synalog.plan(source, "Q", engine=engine))
    except Exception as e:  # noqa: BLE001 — each driver has its own
        text = str(e).lower()
        assert "overflow" in text or "out of range" in text, e
        return STOPPED
    return value


def on(engines):
    return pytest.mark.parametrize("engine", [pytest.param(engine, marks=pytest.mark.engine(engine)) for engine in engines])


@on(ENGINES)
@pytest.mark.parametrize("name", CASES)
def test_arithmetic(engine, name, runner_for):
    expression, a, b, exact = CASES[name]
    value = run(engine, runner_for, V.format(a, b) + f"Q(x: {expression}) :- V(a:, b:);")
    # A step past 64 bits may stop it, whatever comes of it.
    steps = "within" in name or abs(exact) > MOST
    assert value == exact if value is not STOPPED else steps, value


@on(ENGINES)
@pytest.mark.parametrize("name", SUMS)
def test_sums(engine, name, runner_for):
    a, b, exact = SUMS[name]
    facts = f"V(a: {a}, k: 1);\nV(a: {b}, k: 2);\n"
    for rule in ("Q(x? += a) distinct :- V(a:);", f"Q(x:) :- x == (combine += a :- a in [{a}, {b}]);"):
        value = run(engine, runner_for, facts + rule)
        assert value == exact if value is not STOPPED else exact > MOST, (rule, value)


#: Decimals: the expression of a rule that aggregates, their values, and the exact result.
DECIMALS = {
    "a product past": ("Sum= d * e", ["90000000000000000000.00"], 81 * 10**38),
    "a product": ("Sum= d * e", ["-9000000000.50"], Decimal("81000000009000000000.25")),
    "a sum past": ("Sum= d * e", ["90000000000000000.00"] * 30, 243 * 10**33),
    "a sum": ("Sum= d", ["0.10", "-0.10", "0.20"], Decimal("0.20")),
    "a sum of nulls": ("Sum= d", [None], None),
}


@on(ENGINES)
@pytest.mark.parametrize("name", DECIMALS)
def test_decimals(engine, name, runner_for):
    expression, values, exact = DECIMALS[name]
    rows = ", ".join(f"({i}, {v!r}, {v!r})".replace("'", '"') for i, v in enumerate(values))
    source = f"# Table: money(id: Int, d: Decimal(31, 2), e: Decimal(31, 2)) = [{rows}]\n"
    source += "M(d:, e:) :- money(d:, e:), d ~ Decimal(31, 2), e ~ Decimal(31, 2);\n"
    source += f"Q(x? {expression}) distinct :- M(d:, e:);"
    plan = table_steps(engine, source) + synalog.plan(source, "Q", engine=engine)
    try:
        [(value,)] = runner_for(engine).run_plan(plan)
    except Exception as e:  # noqa: BLE001 — each driver has its own
        assert "past" in name and re.search("(?i)overflow|out.of.range|exceed|too large", str(e)), e
        return
    # SQLite has no decimals, but floats.
    assert value is None if exact is None else float(value) == pytest.approx(float(exact), rel=1e-12)


@on(ENGINES)
def test_floats_go_on(engine, runner_for):
    value = run(engine, runner_for, V.format(MOST, 1) + "Q(x: a * c + b) :- V(a:, b:, c:);")
    assert value == pytest.approx(MOST * 1.5)
    assert run(engine, runner_for, V.format(1, 1) + "Q(x: a * 1e300 + c) :- V(a:, c:);") == pytest.approx(1e300)
    assert run(engine, runner_for, "V(a: null + 1);\nQ(x: a + 1) :- V(a:);") is None


@on(ENGINES)
def test_a_list_keeps_every_digit(engine, runner_for):
    # MySQL reads the numbers of a list as floats, unless told they are whole.
    steps = synalog.plan(f"Q(x:) :- x in [{2**53 + 1}, {MOST}];", "Q", engine=engine)
    assert {int(x) for x, in runner_for(engine).run_plan(steps)} == {2**53 + 1, MOST}


@on(ENGINES)
@pytest.mark.parametrize("expression", ["(a * b) * c", "(a * b) * 0.1", "c + a * b"])
def test_a_float_does_not_hide_a_step(engine, expression, runner_for):
    # The step in whole numbers is past 64 bits, whatever it is multiplied by.
    plan = synalog.plan(V.format(MOST, 4) + f"Q(x: {expression}) :- V(a:, b:, c:);", "Q", engine=engine)
    with pytest.raises(Exception, match="(?i)overflow|out of range"):
        runner_for(engine).run_plan(plan)
