"""Comparing the rows of an engine with those expected."""

from __future__ import annotations

import json
import math
from decimal import Decimal

#: A comparison is a number there: `x > 1` comes back as 0 or 1 (on ClickHouse too,
#: whose Bool is a type of stored columns: a comparison is a UInt8).
NUMERIC_COMPARISONS = {"sqlite", "mysql", "clickhouse"}

# An engine adds floats in its own order and has its own Exp, Log or Sin: the
# last of a double's 15 digits differ, and what cancels out may leave 1e-16.
RELATIVE = 1e-9
ABSOLUTE = 1e-12


def _decoded(value):
    """A list or a record SQLite returns as JSON text."""
    if isinstance(value, str) and value.startswith(("[", "{")):
        try:
            return json.loads(value)
        except ValueError:
            return value
    return value


def same(engine: str, got, want) -> bool:
    """Whether `got`, from `engine`, is `want`: integers to the last digit,
    floats up to a rounding error, a boolean no number where a comparison gives
    booleans, lists and records value by value."""
    if isinstance(want, (list, tuple, dict)):
        got = _decoded(got)
    if isinstance(got, dict) and isinstance(want, dict):
        return got.keys() == want.keys() and all(same(engine, got[k], want[k]) for k in want)
    if isinstance(got, (list, tuple)) and isinstance(want, (list, tuple)):
        return len(got) == len(want) and all(same(engine, g, w) for g, w in zip(got, want))
    if engine not in NUMERIC_COMPARISONS and isinstance(got, bool) != isinstance(want, bool):
        return False
    if engine == "bigquery" and want is None and got == []:
        return True  # BigQuery writes a null list of its rows as an empty one
    numbers = isinstance(got, (int, float, Decimal)) and isinstance(want, (int, float, Decimal))
    if numbers and (isinstance(got, float) or isinstance(want, float)):
        got, want = float(got), float(want)
        return math.isclose(got, want, rel_tol=RELATIVE, abs_tol=ABSOLUTE) or (got != got and want != want)
    return got == want


def in_order(rows, unordered_lists: bool = False) -> list:
    """Rows in an order that does not depend on the engine's types or on a
    float's last digits, to compare those of a program that orders none."""

    def key(v):
        v = _decoded(v)
        if isinstance(v, (int, float, Decimal)):
            return f"{float(v):.6g}"
        if isinstance(v, dict):
            return repr([(k, key(v[k])) for k in sorted(v)])
        if isinstance(v, (list, tuple)):
            return repr([key(x) for x in v])
        return repr(v)

    if unordered_lists:
        rows = [tuple(sorted(v, key=key) if isinstance(v, list) else v for v in map(_decoded, row)) for row in rows]
    return sorted(rows, key=key)


class RowsDiffer(AssertionError):
    def __init__(self, what: str, engine: str, got, want):
        super().__init__(f"{what}: got {got}, expected {want}")
        self.engine, self.got, self.want = engine, got, want


def check(what: str, engine: str, got, want) -> None:
    """Fail unless the rows `got` on an engine are the rows `want`."""
    if not same(engine, got, want):
        raise RowsDiffer(what, engine, got, want)
