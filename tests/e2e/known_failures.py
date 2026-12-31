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


def refused(message: str):
    """ClickHouse refuses the query with a message that holds this one."""
    return lambda error: type(error).__name__ == "DatabaseError" and message in str(error)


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
SPLIT_OF_NULL = Known(
    "ClickHouse: an array is never null (no Nullable(Array)): the Split of a null text is [''], its Size 1",
    null_read_as("", 1),
)
_NO_CORRELATED_COLUMN = refused("Current query is not supported yet, because can't find correlated column")
NON_EQUI_CORRELATION = Known(
    "ClickHouse: a subquery correlated to the outer row by a comparison other than equality is not supported",
    _NO_CORRELATED_COLUMN,
)
CORRELATED_ORDER_BY = Known(
    "ClickHouse: a correlated subquery in an ORDER BY is not supported", _NO_CORRELATED_COLUMN
)
CORRELATED_AGGREGATE_ARGUMENT = Known(
    "ClickHouse: a correlated subquery in an aggregate's argument is not supported",
    refused("Correlated subqueries in aggregate function argument are not supported"),
)
# These run, and give wrong rows.
_COUNTS_WRONGLY = "ClickHouse: a subquery correlated to the outer row counts its rows more than once"
RANK_COUNTED_WRONGLY = Known(
    _COUNTS_WRONGLY, wrong_rows((1, 1), (2, 2), (3, 1), (4, 3), (5, 3), (6, 1), (7, 2))
)
PROJECTS_COUNTED_WRONGLY = Known(
    _COUNTS_WRONGLY, wrong_rows(("ann", 4), ("bob", 4), ("cid", 2), ("dee", 0), ("eve", 0), ("fay", 2))
)

CLICKHOUSE: dict[str, Known] = {
    # CORRELATED_AGGREGATE_ARGUMENT
    'test_fixture_executes[3806_combine4_combine_of_combines]': CORRELATED_AGGREGATE_ARGUMENT,
    'test_fixture_executes[3879_combine4_share_per_customer_grouped]': CORRELATED_AGGREGATE_ARGUMENT,
    'test_matches_duckdb[3806_combine4_combine_of_combines]': CORRELATED_AGGREGATE_ARGUMENT,
    'test_matches_duckdb[3879_combine4_share_per_customer_grouped]': CORRELATED_AGGREGATE_ARGUMENT,
    'test_program_rows[combine4/combine_of_combines-rows-0]': CORRELATED_AGGREGATE_ARGUMENT,
    'test_program_rows[combine4/share_per_customer_grouped-rows-0]': CORRELATED_AGGREGATE_ARGUMENT,
    # CORRELATED_ORDER_BY
    'test_fixture_executes[2221_analytics_dense_rank_east]': CORRELATED_ORDER_BY,
    'test_fixture_executes[2222_analytics_dense_rank_north]': CORRELATED_ORDER_BY,
    'test_fixture_executes[2223_analytics_dense_rank_south]': CORRELATED_ORDER_BY,
    'test_matches_duckdb[2221_analytics_dense_rank_east]': CORRELATED_ORDER_BY,
    'test_matches_duckdb[2222_analytics_dense_rank_north]': CORRELATED_ORDER_BY,
    'test_matches_duckdb[2223_analytics_dense_rank_south]': CORRELATED_ORDER_BY,
    'test_program_rows[analytics/dense_rank_east-rows-0]': CORRELATED_ORDER_BY,
    'test_program_rows[analytics/dense_rank_north-rows-0]': CORRELATED_ORDER_BY,
    'test_program_rows[analytics/dense_rank_south-rows-0]': CORRELATED_ORDER_BY,
    # NON_EQUI_CORRELATION
    'test_fixture_executes[2256_analytics_rank_of_east_day_2]': NON_EQUI_CORRELATION,
    'test_fixture_executes[2257_analytics_rank_of_east_day_3]': NON_EQUI_CORRELATION,
    'test_fixture_executes[2258_analytics_rank_of_east_day_4]': NON_EQUI_CORRELATION,
    'test_fixture_executes[2259_analytics_rank_of_east_day_5]': NON_EQUI_CORRELATION,
    'test_fixture_executes[2260_analytics_rank_of_east_day_7]': NON_EQUI_CORRELATION,
    'test_fixture_executes[2261_analytics_rank_of_north_day_1]': NON_EQUI_CORRELATION,
    'test_fixture_executes[2262_analytics_rank_of_north_day_2]': NON_EQUI_CORRELATION,
    'test_fixture_executes[2263_analytics_rank_of_north_day_3]': NON_EQUI_CORRELATION,
    'test_fixture_executes[2264_analytics_rank_of_north_day_5]': NON_EQUI_CORRELATION,
    'test_fixture_executes[2265_analytics_rank_of_north_day_6]': NON_EQUI_CORRELATION,
    'test_fixture_executes[2266_analytics_rank_of_south_day_1]': NON_EQUI_CORRELATION,
    'test_fixture_executes[2267_analytics_rank_of_south_day_2]': NON_EQUI_CORRELATION,
    'test_fixture_executes[2268_analytics_rank_of_south_day_4]': NON_EQUI_CORRELATION,
    'test_fixture_executes[2269_analytics_rank_of_south_day_5]': NON_EQUI_CORRELATION,
    'test_matches_duckdb[2256_analytics_rank_of_east_day_2]': NON_EQUI_CORRELATION,
    'test_matches_duckdb[2257_analytics_rank_of_east_day_3]': NON_EQUI_CORRELATION,
    'test_matches_duckdb[2258_analytics_rank_of_east_day_4]': NON_EQUI_CORRELATION,
    'test_matches_duckdb[2259_analytics_rank_of_east_day_5]': NON_EQUI_CORRELATION,
    'test_matches_duckdb[2260_analytics_rank_of_east_day_7]': NON_EQUI_CORRELATION,
    'test_matches_duckdb[2261_analytics_rank_of_north_day_1]': NON_EQUI_CORRELATION,
    'test_matches_duckdb[2262_analytics_rank_of_north_day_2]': NON_EQUI_CORRELATION,
    'test_matches_duckdb[2263_analytics_rank_of_north_day_3]': NON_EQUI_CORRELATION,
    'test_matches_duckdb[2264_analytics_rank_of_north_day_5]': NON_EQUI_CORRELATION,
    'test_matches_duckdb[2265_analytics_rank_of_north_day_6]': NON_EQUI_CORRELATION,
    'test_matches_duckdb[2266_analytics_rank_of_south_day_1]': NON_EQUI_CORRELATION,
    'test_matches_duckdb[2267_analytics_rank_of_south_day_2]': NON_EQUI_CORRELATION,
    'test_matches_duckdb[2268_analytics_rank_of_south_day_4]': NON_EQUI_CORRELATION,
    'test_matches_duckdb[2269_analytics_rank_of_south_day_5]': NON_EQUI_CORRELATION,
    'test_program_rows[analytics/rank_of_east_day_2-rows-0]': NON_EQUI_CORRELATION,
    'test_program_rows[analytics/rank_of_east_day_3-rows-0]': NON_EQUI_CORRELATION,
    'test_program_rows[analytics/rank_of_east_day_4-rows-0]': NON_EQUI_CORRELATION,
    'test_program_rows[analytics/rank_of_east_day_5-rows-0]': NON_EQUI_CORRELATION,
    'test_program_rows[analytics/rank_of_east_day_7-rows-0]': NON_EQUI_CORRELATION,
    'test_program_rows[analytics/rank_of_north_day_1-rows-0]': NON_EQUI_CORRELATION,
    'test_program_rows[analytics/rank_of_north_day_2-rows-0]': NON_EQUI_CORRELATION,
    'test_program_rows[analytics/rank_of_north_day_3-rows-0]': NON_EQUI_CORRELATION,
    'test_program_rows[analytics/rank_of_north_day_5-rows-0]': NON_EQUI_CORRELATION,
    'test_program_rows[analytics/rank_of_north_day_6-rows-0]': NON_EQUI_CORRELATION,
    'test_program_rows[analytics/rank_of_south_day_1-rows-0]': NON_EQUI_CORRELATION,
    'test_program_rows[analytics/rank_of_south_day_2-rows-0]': NON_EQUI_CORRELATION,
    'test_program_rows[analytics/rank_of_south_day_4-rows-0]': NON_EQUI_CORRELATION,
    'test_program_rows[analytics/rank_of_south_day_5-rows-0]': NON_EQUI_CORRELATION,
    # NULL_LIST
    'test_program_rows[arrays/null_list_stays_null-rows-0]': NULL_LIST,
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
    # RANK_COUNTED_WRONGLY
    'test_matches_duckdb[3872_combine4_rank_in_customer]': RANK_COUNTED_WRONGLY,
    'test_program_rows[combine4/rank_in_customer-rows-0]': RANK_COUNTED_WRONGLY,
    # PROJECTS_COUNTED_WRONGLY
    'test_matches_duckdb[3156_joins3_projects_per_employee_with_zero]': PROJECTS_COUNTED_WRONGLY,
    'test_program_rows[joins3/projects_per_employee_with_zero-rows-0]': PROJECTS_COUNTED_WRONGLY,
    # SPLIT_OF_NULL
    'test_matches_duckdb[4548_lists4_split_b_first]': SPLIT_OF_NULL,
    'test_matches_duckdb[4550_lists4_split_b_size]': SPLIT_OF_NULL,
    'test_matches_duckdb[4554_lists4_split_comma_first]': SPLIT_OF_NULL,
    'test_matches_duckdb[4556_lists4_split_comma_size]': SPLIT_OF_NULL,
    'test_matches_duckdb[4557_lists4_split_semicolon_first]': SPLIT_OF_NULL,
    'test_matches_duckdb[4559_lists4_split_semicolon_size]': SPLIT_OF_NULL,
    'test_matches_duckdb[793_arrays_size_of_null_empty_and_split]': SPLIT_OF_NULL,
    'test_program_rows[arrays/31_size_of_null_empty_and_split-rows-0]': SPLIT_OF_NULL,
    'test_program_rows[lists4/split_b_first-rows-0]': SPLIT_OF_NULL,
    'test_program_rows[lists4/split_b_size-rows-0]': SPLIT_OF_NULL,
    'test_program_rows[lists4/split_comma_first-rows-0]': SPLIT_OF_NULL,
    'test_program_rows[lists4/split_comma_size-rows-0]': SPLIT_OF_NULL,
    'test_program_rows[lists4/split_semicolon_first-rows-0]': SPLIT_OF_NULL,
    'test_program_rows[lists4/split_semicolon_size-rows-0]': SPLIT_OF_NULL,
}

KNOWN_FAILURES: dict[str, dict[str, Known]] = {
    "clickhouse": CLICKHOUSE,
}
