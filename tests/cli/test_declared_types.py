"""The types proofs take for granted: a declared type holds every value of the
column it is said to fit.

`declared_type` is compared with the values DuckDB gives of each of its types,
`_fits` with random types and values of them.
"""

from __future__ import annotations

import datetime
import decimal
import math
import random
import re

import duckdb
import pytest

from synalog.checking import _kind
from synalog.column_types import _fits
from synalog.discover import declared_type, split_fields

DECIMAL = re.compile(r"Decimal\((\d+), (\d+)\)")
SCALARS = {"Str": str, "Bool": bool, "Time": (datetime.date, datetime.time)}


def fields_of(type_: str) -> dict[str, str]:
    return dict(f.split(": ", 1) if f != "..." else (f, f) for f in split_fields(type_[1:-1]))


def holds(type_: str, value) -> bool:
    """Whether a value is one of a declared type."""
    if value is None:
        return True
    if type_.startswith("["):
        return isinstance(value, list) and all(holds(type_[1:-1], x) for x in value)
    if type_.startswith("{"):
        fields = fields_of(type_)
        others = fields.pop("...", None)
        if not isinstance(value, dict):  # a tuple: no field has a name
            return bool(others) and not fields
        names = {name.lower() for name in value}
        return (names >= fields.keys() if others else names == fields.keys()) and all(
            holds(fields.get(name.lower(), "..."), x) for name, x in value.items()
        )
    if type_ == "...":
        return True
    if size := DECIMAL.fullmatch(type_):
        digits, places = map(int, size.groups())
        return isinstance(value, decimal.Decimal) and value.as_tuple().exponent >= -places and value.adjusted() < digits - places
    if type_ == "Num":
        return isinstance(value, (int, float, decimal.Decimal)) and not isinstance(value, bool)
    if type_ == "Int":  # an unsigned one is read as a signed one
        return type(value) is int and -(2**63) <= value < 2**64
    if type_ == "Float":
        return type(value) is float
    # DuckDB gives the text of a time Python has not (24:00:00, the year 290309).
    return isinstance(value, SCALARS[type_]) or (type_ == "Time" and bool(re.match(r"\d+[-:]\d\d[-:]\d\d", str(value))))


@pytest.fixture(scope="module")
def every_type() -> list[tuple[str, list]]:
    """Each type of DuckDB, with its least and greatest values."""
    found = []
    with duckdb.connect() as conn:
        for column, type_, *_ in conn.execute("DESCRIBE SELECT * FROM test_all_types()").fetchall():
            if declared_type(type_) or type_.endswith("]"):
                found.append((type_, [v for (v,) in conn.execute(f'SELECT "{column}" FROM test_all_types()').fetchall()]))
    return found


def test_a_declared_type_holds_the_values_of_the_column(every_type):
    compared = {type_: declared_type(type_) for type_, _ in every_type if declared_type(type_)}
    wrong = [(type_, compared[type_], v) for type_, values in every_type if type_ in compared for v in values if not holds(compared[type_], v)]
    assert not wrong
    assert {re.sub(r"\(.*", "", type_) for type_ in compared.values()} >= {"Int", "Num", "Float", "Decimal", "Str", "Bool", "Time", "[Int]"}


def test_a_proof_tells_the_kinds_of_the_columns_apart(every_type):
    """What a proof that needs integers, numbers or booleans is given."""
    taken = {
        "integer": lambda v: type(v) is int and -(2**63) <= v < 2**63,
        "large integer": lambda v: type(v) is int,
        "float": lambda v: type(v) is float,
        "decimal": lambda v: isinstance(v, decimal.Decimal),
        "large decimal": lambda v: isinstance(v, decimal.Decimal),
        "boolean": lambda v: type(v) is bool,
        "plain": lambda v: not isinstance(v, (int, float, decimal.Decimal, list, dict)),
        "text": lambda v: True,  # nothing is proved of it without the data
    }
    kinds = {type_: _kind(type_.lower(), "duckdb") for type_, _ in every_type}
    assert [(type_, v) for type_, values in every_type for v in values if v is not None and not taken[kinds[type_]](v)] == []
    assert kinds["INTEGER[]"] == kinds["INTEGER[3]"] == "text"


@pytest.mark.parametrize(
    "stored",
    ["INTEGER[3]", "FLOAT[3]", "INTEGER[3][]", "bigint[][3]", "timestamp_kind", "integer_code", '"string"', '"string"[]', "int multirange",
     "ENUM('int', 'text')", "MAP(INTEGER, VARCHAR)", "SimpleAggregateFunction(sum, Int64)"],
)  # fmt: skip
def test_a_type_that_only_starts_like_one_known_is_none(stored):
    assert declared_type(stored) is None


@pytest.mark.parametrize(
    ("stored", "declared"),
    [
        ("int(10) unsigned zerofill", "Int"), ("decimal(10,2) unsigned", "Decimal(10, 2)"), ("numeric(3,-2)", "Num"),
        ("timestamp(3) without time zone", "Time"), ("DateTime64(3, 'Europe/Paris')", "Time"), ("timestamp_ntz", "Time"),
        ("character varying(20)[]", "[Str]"), ("double precision[]", "[Float]"), ("string collate UTF8_BINARY", "Str"),
        ("struct<a: string not null comment 'x, y', b: int not null>", "{a: Str, b: Int}"),
    ],
)  # fmt: skip
def test_what_an_engine_adds_to_a_type(stored, declared):
    assert declared_type(stored) == declared


def a_type(rng: random.Random, depth: int = 2) -> str:
    kind = rng.random()
    if depth and kind < 0.2:
        return f"[{a_type(rng, depth - 1)}]"
    if depth and kind < 0.45:
        fields = [f"{name}: {a_type(rng, depth - 1)}" for name in rng.sample("ab", rng.randint(1, 2))]
        return f"{{{', '.join(fields + ['...'] * (rng.random() < 0.4))}}}"
    digits = rng.randint(1, 4)
    return rng.choice(["Num", "Int", "Float", f"Decimal({digits}, {rng.randint(0, digits)})", "Str", "Bool", "Time"])


def values_of(type_: str) -> list:
    """Values of a type that no smaller type holds."""
    if type_.startswith("["):
        return [[x] for x in values_of(type_[1:-1])]
    if type_.startswith("{"):
        columns = {name: values_of(of) if of != "..." else [0] for name, of in fields_of(type_).items()}
        return [{name: of[i % len(of)] for name, of in columns.items()} for i in range(math.lcm(*map(len, columns.values())))]
    if size := DECIMAL.fullmatch(type_):
        return [decimal.Decimal(10 ** int(size[1]) - 1).scaleb(-int(size[2]))]
    return {
        "Num": [1, 0.5, decimal.Decimal("0.123456")], "Int": [2**63 - 1], "Float": [0.5], "Str": ["x"], "Bool": [True],
        "Time": [datetime.date(2024, 1, 2)],
    }[type_]  # fmt: skip


def test_a_type_fits_when_it_holds_every_value():
    rng = random.Random(0)
    fit = 0
    for _ in range(20_000):
        declared, actual = a_type(rng), a_type(rng)
        expected = all(holds(declared, value) for value in values_of(actual))
        assert _fits(declared, actual) is expected, (declared, actual)
        assert _fits(actual, actual), actual
        fit += expected
    assert fit > 500
