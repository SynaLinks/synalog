"""BigQuery's arrays hold no array: an inner list is in a record of its own."""

from types import SimpleNamespace

import pytest

from synalog.discover import declared_type
from synalog.runners import _bigquery_type, _inner_lists


def field(type_, mode="NULLABLE", *fields, name="x", precision=None, scale=None):
    return SimpleNamespace(name=name, field_type=type_, mode=mode, fields=fields, precision=precision, scale=scale)


@pytest.mark.parametrize(
    "value, expected",
    [
        ([{"synalog_l": [1, 2]}, {"synalog_l": []}], [[1, 2], []]),
        ({"a": [{"synalog_l": [{"synalog_l": ["x"]}]}], "b": None}, {"a": [[["x"]]], "b": None}),
        ({"synalog_l": 1, "other": 2}, {"synalog_l": 1, "other": 2}),
        ([1, None], [1, None]),
    ],
)
def test_a_list_in_a_list_is_taken_out(value, expected):
    assert _inner_lists(value) == expected


@pytest.mark.parametrize(
    "of, expected",
    [
        (field("INTEGER"), "Int"),
        (field("FLOAT", "REPEATED"), "[Float]"),
        (field("NUMERIC", precision=12, scale=2), "Decimal(12, 2)"),
        (field("NUMERIC"), "Num"),
        (field("RECORD", "REPEATED", field("STRING", name="a"), field("BOOLEAN", "REPEATED", name="b")), "[{a: Str, b: [Bool]}]"),
        (field("RECORD", "REPEATED", field("INTEGER", "REPEATED", name="synalog_l")), "[[Int]]"),
    ],
)
def test_the_type_of_a_stored_column(of, expected):
    assert declared_type(_bigquery_type(of)) == expected
