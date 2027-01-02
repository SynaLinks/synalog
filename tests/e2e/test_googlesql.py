"""The judge of BigQuery's queries (googlesql.py) reads every value as it is,
fails the query BigQuery fails, and judges nothing it cannot run."""

import datetime
from decimal import Decimal

import pytest

from googlesql import GoogleSqlSession, Unjudged

pytestmark = pytest.mark.engine("bigquery")


@pytest.mark.parametrize(
    "sql, value",
    [
        ("9007199254740993", 9007199254740993),
        ("-1.5", -1.5),
        ("CAST('inf' AS FLOAT64)", float("inf")),
        ("CAST('123456789012345678901234567.5' AS BIGNUMERIC)", Decimal("123456789012345678901234567.5")),
        ("CAST('-2.5' AS NUMERIC)", Decimal("-2.5")),
        ("FALSE", False),
        (r"""'é"\\\n{\n'""", 'é"\\\n{\n'),
        ("''", ""),
        ("CAST(NULL AS STRING)", None),
        ("DATE '1969-12-31'", datetime.date(1969, 12, 31)),
        ("TIMESTAMP '2024-01-02 03:04:05.5+00'", datetime.datetime(2024, 1, 2, 3, 4, 5, 500000, datetime.timezone.utc)),
        ("CAST([] AS ARRAY<INT64>)", []),
        ("STRUCT(1 AS first_k, CAST(NULL AS STRING) AS m)", {"first_k": 1, "m": None}),
        ("[STRUCT([1, 2] AS synalog_l), STRUCT([3] AS synalog_l)]", [[1, 2], [3]]),
    ],
)
def test_a_value(sql, value):
    columns, rows = GoogleSqlSession().run(f"SELECT 1 AS a_b, {sql} AS v;")
    assert (columns, rows) == (["a_b", "v"], [(1, value)])
    assert type(rows[0][1]) is type(value)


def test_no_row():
    assert GoogleSqlSession().run("SELECT 1 AS x FROM UNNEST([1]) WHERE FALSE") == (["x"], [])


def test_a_query_that_fails():
    with pytest.raises(RuntimeError, match="Bad int64 value: a"):
        GoogleSqlSession().run("SELECT CAST(x AS INT64) AS n FROM UNNEST(['a']) AS x")


@pytest.mark.parametrize("sql", ["CREATE TABLE synalog_home.T AS SELECT 1 AS x", "SELECT x FROM synalog_home.T", "SELECT [1, NULL] AS l", "SELECT 1 AS `a b`"])
def test_what_it_does_not_judge(sql):
    with pytest.raises(Unjudged):
        GoogleSqlSession().run(sql)
