"""Tests known to fail on an engine, each with its reason and its failure.

Each entry is a strict xfail (conftest.py): a test listed here must fail the
way its entry states, any other failure is one, and a test that passes is
reported, so that the list only shrinks. An entry is a
limitation of the engine, never a gap of synalog's own: the SQL it names is
what the engine documents.

A test is named by its function and its parameters without the engine:
`test_fixture_executes[06_arrays]`,
`test_program_rows[lists3/split_element_x_0-rows-0]` (a program's
expectations are numbered within it).
"""

from __future__ import annotations

import re
from collections.abc import Callable
from typing import NamedTuple

from values import RowsDiffer, same


def test_key(name: str) -> str:
    """The name an entry gives a test of the name `name` (a test item's)."""
    # pytest-xdist's group (`--dist loadgroup`) follows the parameters.
    name = re.sub(r"@\w+$", "", name)
    match = re.fullmatch(r"(\w+)\[([^-\]]+)-(.*)\]", name)
    if not match:
        return name
    function, _engine, params = match.groups()
    return f"{function}[{params}]"


# -- ClickHouse --------------------------------------------------------------
# Each is a limitation of ClickHouse (26.3) the compiler cannot write around.


class Known(NamedTuple):
    reason: str
    # Whether an exception is the failure stated.
    failure: Callable[[Exception], bool]


class KnownFailure(Exception):
    """A test failed the way its entry states."""


def refused(message: str, exception: str = "DatabaseError"):
    """The engine refuses the query with a message that holds this one."""
    return lambda error: type(error).__name__ == exception and message in str(error)


def null_read_as(*values):
    """The rows are the expected ones, but for nulls that are one of `values`."""

    def only(engine, got, want):
        if want is None:
            return got is None or any(type(got) is type(v) and got == v for v in values)
        if isinstance(want, (list, tuple)):
            return (
                isinstance(got, (list, tuple))
                and len(got) == len(want)
                and all(only(engine, g, w) for g, w in zip(got, want))
            )
        return same(engine, got, want)

    return lambda error: isinstance(error, RowsDiffer) and only(error.engine, error.got, error.want)


def wrong_rows(*rows):
    """The rows are these ones."""
    return lambda error: isinstance(error, RowsDiffer) and same(error.engine, error.got, list(rows))


NULL_LIST = Known(
    "ClickHouse: an array is never null (no Nullable(Array)): a null list is empty, its Size 0, "
    "and a List of no rows []",
    null_read_as([], 0, ""),
)
NULL_LIST_IS_EMPTY = Known(NULL_LIST.reason, wrong_rows((1, 0, 0, 0, 0), (2, 0, 0, 0, 0)))
NESTED_CORRELATION = Known(
    "ClickHouse: a subquery that reads the outer row holds no other that does",
    refused("Correlated subqueries in aggregate function argument are not supported"),
)

CLICKHOUSE: dict[str, Known] = {
    # NESTED_CORRELATION
    'test_program_rows[per_row/nested-rows-0]': NESTED_CORRELATION,
    # NULL_LIST
    'test_program_rows[arrays/null_list_stays_null-rows-0]': NULL_LIST_IS_EMPTY,
    'test_matches_duckdb[2729_lists3_empty_strings_joined]': NULL_LIST,
    'test_matches_duckdb[2731_lists3_empty_strings_size]': NULL_LIST,
    'test_matches_duckdb[2747_lists3_null_list_joined]': NULL_LIST,
    'test_matches_duckdb[2763_lists3_record_with_null_list]': NULL_LIST,
    'test_matches_duckdb[2765_lists3_size_of_null]': NULL_LIST,
    'test_matches_duckdb[3699_typing_null_list_and_list_in_a_record]': NULL_LIST,
    'test_matches_duckdb[3708_typing_numbers_null_at_0_direct]': NULL_LIST,
    'test_matches_duckdb[3709_typing_numbers_null_at_0_joined]': NULL_LIST,
    'test_matches_duckdb[3710_typing_numbers_null_at_0_through]': NULL_LIST,
    'test_matches_duckdb[3711_typing_numbers_null_at_1_direct]': NULL_LIST,
    'test_matches_duckdb[3712_typing_numbers_null_at_1_joined]': NULL_LIST,
    'test_matches_duckdb[3713_typing_numbers_null_at_1_through]': NULL_LIST,
    'test_matches_duckdb[3714_typing_numbers_null_at_2_direct]': NULL_LIST,
    'test_matches_duckdb[3715_typing_numbers_null_at_2_joined]': NULL_LIST,
    'test_matches_duckdb[3716_typing_numbers_null_at_2_through]': NULL_LIST,
    'test_matches_duckdb[3739_typing_texts_null_at_0_direct]': NULL_LIST,
    'test_matches_duckdb[3740_typing_texts_null_at_0_joined]': NULL_LIST,
    'test_matches_duckdb[3741_typing_texts_null_at_0_through]': NULL_LIST,
    'test_matches_duckdb[3742_typing_texts_null_at_1_direct]': NULL_LIST,
    'test_matches_duckdb[3743_typing_texts_null_at_1_joined]': NULL_LIST,
    'test_matches_duckdb[3744_typing_texts_null_at_1_through]': NULL_LIST,
    'test_matches_duckdb[3745_typing_texts_null_at_2_direct]': NULL_LIST,
    'test_matches_duckdb[3746_typing_texts_null_at_2_joined]': NULL_LIST,
    'test_matches_duckdb[3747_typing_texts_null_at_2_through]': NULL_LIST,
    'test_matches_duckdb[3845_combine4_list_set_array_of_nothing]': NULL_LIST,
    'test_matches_duckdb[3846_combine4_list_size_above_0]': NULL_LIST,
    'test_matches_duckdb[3847_combine4_list_size_above_10]': NULL_LIST,
    'test_matches_duckdb[3848_combine4_list_size_above_35]': NULL_LIST,
    'test_matches_duckdb[3849_combine4_list_size_above_6]': NULL_LIST,
    'test_matches_duckdb[3850_combine4_list_size_per_customer]': NULL_LIST,
    'test_matches_duckdb[3870_combine4_orders_of_dee_sorted]': NULL_LIST,
    'test_matches_duckdb[3873_combine4_set_size_above_0]': NULL_LIST,
    'test_matches_duckdb[3874_combine4_set_size_above_10]': NULL_LIST,
    'test_matches_duckdb[3875_combine4_set_size_above_35]': NULL_LIST,
    'test_matches_duckdb[3876_combine4_set_size_above_6]': NULL_LIST,
    'test_matches_duckdb[3877_combine4_set_size_per_customer]': NULL_LIST,
    'test_matches_duckdb[4514_lists4_join_dash]': NULL_LIST,
    'test_matches_duckdb[4515_lists4_join_nothing]': NULL_LIST,
    'test_matches_duckdb[4538_lists4_reversed_list_2]': NULL_LIST,
    'test_matches_duckdb[4545_lists4_sorted_list_2]': NULL_LIST,
    'test_matches_duckdb[4673_lists4_row_list_size_above_0]': NULL_LIST,
    'test_matches_duckdb[4674_lists4_row_list_size_above_4]': NULL_LIST,
    'test_matches_duckdb[4682_lists4_row_set_size_above_0]': NULL_LIST,
    'test_matches_duckdb[4683_lists4_row_set_size_above_4]': NULL_LIST,
    'test_matches_duckdb[4684_lists4_row_sorted_desc]': NULL_LIST,
    'test_program_rows[combine4/list_set_array_of_nothing-rows-0]': NULL_LIST,
    'test_program_rows[combine4/list_size_above_0-rows-0]': NULL_LIST,
    'test_program_rows[combine4/list_size_above_10-rows-0]': NULL_LIST,
    'test_program_rows[combine4/list_size_above_35-rows-0]': NULL_LIST,
    'test_program_rows[combine4/list_size_above_6-rows-0]': NULL_LIST,
    'test_program_rows[combine4/list_size_per_customer-rows-0]': NULL_LIST,
    'test_program_rows[combine4/orders_of_dee_sorted-rows-0]': NULL_LIST,
    'test_program_rows[combine4/set_size_above_0-rows-0]': NULL_LIST,
    'test_program_rows[combine4/set_size_above_10-rows-0]': NULL_LIST,
    'test_program_rows[combine4/set_size_above_35-rows-0]': NULL_LIST,
    'test_program_rows[combine4/set_size_above_6-rows-0]': NULL_LIST,
    'test_program_rows[combine4/set_size_per_customer-rows-0]': NULL_LIST,
    'test_program_rows[lists3/empty_strings_joined-rows-0]': NULL_LIST,
    'test_program_rows[lists3/empty_strings_size-rows-0]': NULL_LIST,
    'test_program_rows[lists3/null_list_joined-rows-0]': NULL_LIST,
    'test_program_rows[lists3/record_with_null_list-rows-0]': NULL_LIST,
    'test_program_rows[lists3/size_of_null-rows-0]': NULL_LIST,
    'test_program_rows[lists4/join_dash-rows-0]': NULL_LIST,
    'test_program_rows[lists4/join_nothing-rows-0]': NULL_LIST,
    'test_program_rows[lists4/reversed_list_2-rows-0]': NULL_LIST,
    'test_program_rows[lists4/row_list_size_above_0-rows-0]': NULL_LIST,
    'test_program_rows[lists4/row_list_size_above_4-rows-0]': NULL_LIST,
    'test_program_rows[lists4/row_set_size_above_0-rows-0]': NULL_LIST,
    'test_program_rows[lists4/row_set_size_above_4-rows-0]': NULL_LIST,
    'test_program_rows[lists4/row_sorted_desc-rows-0]': NULL_LIST,
    'test_program_rows[lists4/sorted_list_2-rows-0]': NULL_LIST,
    'test_program_rows[typing/null_list_and_list_in_a_record-rows-0]': NULL_LIST,
    'test_program_rows[typing/numbers_null_at_0_direct-rows-0]': NULL_LIST,
    'test_program_rows[typing/numbers_null_at_0_joined-rows-0]': NULL_LIST,
    'test_program_rows[typing/numbers_null_at_0_through-rows-0]': NULL_LIST,
    'test_program_rows[typing/numbers_null_at_1_direct-rows-0]': NULL_LIST,
    'test_program_rows[typing/numbers_null_at_1_joined-rows-0]': NULL_LIST,
    'test_program_rows[typing/numbers_null_at_1_through-rows-0]': NULL_LIST,
    'test_program_rows[typing/numbers_null_at_2_direct-rows-0]': NULL_LIST,
    'test_program_rows[typing/numbers_null_at_2_joined-rows-0]': NULL_LIST,
    'test_program_rows[typing/numbers_null_at_2_through-rows-0]': NULL_LIST,
    'test_program_rows[typing/texts_null_at_0_direct-rows-0]': NULL_LIST,
    'test_program_rows[typing/texts_null_at_0_joined-rows-0]': NULL_LIST,
    'test_program_rows[typing/texts_null_at_0_through-rows-0]': NULL_LIST,
    'test_program_rows[typing/texts_null_at_1_direct-rows-0]': NULL_LIST,
    'test_program_rows[typing/texts_null_at_1_joined-rows-0]': NULL_LIST,
    'test_program_rows[typing/texts_null_at_1_through-rows-0]': NULL_LIST,
    'test_program_rows[typing/texts_null_at_2_direct-rows-0]': NULL_LIST,
    'test_program_rows[typing/texts_null_at_2_joined-rows-0]': NULL_LIST,
    'test_program_rows[typing/texts_null_at_2_through-rows-0]': NULL_LIST,
    'test_matches_duckdb[4550_lists4_split_b_size]': NULL_LIST,
    'test_matches_duckdb[4556_lists4_split_comma_size]': NULL_LIST,
    'test_matches_duckdb[4559_lists4_split_semicolon_size]': NULL_LIST,
    'test_matches_duckdb[793_arrays_size_of_null_empty_and_split]': NULL_LIST,
    'test_program_rows[arrays/31_size_of_null_empty_and_split-rows-0]': NULL_LIST,
    'test_program_rows[lists4/split_b_size-rows-0]': NULL_LIST,
    'test_program_rows[lists4/split_comma_size-rows-0]': NULL_LIST,
    'test_program_rows[lists4/split_semicolon_size-rows-0]': NULL_LIST,
}

NESTED_ON_PRESTO = Known(
    "Presto: a subquery that reads the outer row holds no other that does",
    refused("Given correlated subquery is not supported", "PrestoUserError"),
)
AGGREGATE_OF_BOTH = "an aggregate in a subquery is not of a value computed of both the outer row and its own"

PRESTO: dict[str, Known] = {
    'test_program_rows[per_row/nested-rows-0]': NESTED_ON_PRESTO,
    'test_program_rows[per_row/null_in_the_sum-rows-0]': Known(
        f"Presto: {AGGREGATE_OF_BOTH}", refused("Given correlated subquery is not supported", "PrestoUserError")
    ),
}

TRINO: dict[str, Known] = {
    'test_program_rows[per_row/nested-rows-0]': Known(
        "Trino: a subquery that reads the outer row holds no other that does",
        refused("Given correlated subquery is not supported", "TrinoUserError"),
    ),
    # Its planner fails, instead of refusing the query.
    'test_program_rows[per_row/null_in_the_sum-rows-0]': Known(
        f"Trino: {AGGREGATE_OF_BOTH}", refused("Cannot resolve symbol", "TrinoQueryError")
    ),
}

DATABRICKS: dict[str, Known] = {
    'test_program_rows[per_row/null_in_the_sum-rows-0]': Known(
        f"Spark: {AGGREGATE_OF_BOTH}", refused("AGGREGATE_FUNCTION_MIXED_OUTER_LOCAL_REFERENCES", "OperationalError")
    ),
}

KNOWN_FAILURES: dict[str, dict[str, Known]] = {
    "clickhouse": CLICKHOUSE,
    "presto": PRESTO,
    "trino": TRINO,
    "databricks": DATABRICKS,
}
