"""Tests the BigQuery emulator (docker-compose.yml here) fails by its own faults,
not BigQuery's nor synalog's, and that Google's implementation (googlesql.py),
which judges the others, cannot run: stored tables, JavaScript.

A fault with a message of its own is known by it (`MESSAGES`). One that gives
wrong rows is listed by test (`TESTS`), and strictly: a listed test that passes
is reported, so that the lists only shrink. A test is named without its engine:
`test_program_rows[lists3/split_element_x_0-rows-0]`.
"""

from __future__ import annotations

import re


class EmulatorFault(Exception):
    """A test failed by a fault of the emulator."""


MESSAGES: dict[str, str] = {
    "no such function: googlesqlite_unary_minus": "it has no `-x` of a calculated value",
    "ARRAY_AGG: input value must be not null": "its ARRAY_AGG refuses a null",
    "invalid memory address or nil pointer dereference": "it crashes, as on ARRAY_TO_STRING of a null",
}

#: Programs the emulator does not run: it takes minutes, or stops answering.
#: Only Google's implementation does, when it can.
TOO_LONG = ("-load/", "-recursion3/collatz_27")

#: The tests of each fault.
TESTS: dict[str, list[str]] = {
    "its MOD computes in floats": [
        "test_program_rows[types/powers_and_remainders_of_decimals-rows-0]",
        "test_program_rows[types/remainders_of_decimals_and_integers-rows-1]",
        "test_program_rows[types/remainders_of_decimals_and_integers-rows-2]",
    ],
    "it has no NaN": [
        "test_a_comparison[stored-!=]",
        "test_a_comparison[stored-<=]",
        "test_a_comparison[stored-<]",
        "test_a_comparison[stored-==]",
        "test_a_comparison[stored->=]",
        "test_a_comparison[stored->]",
        "test_a_condition_against_a_float_column[stored]",
        "test_a_condition_against_a_number[stored-!=]",
        "test_a_condition_against_a_number[stored->=]",
        "test_a_condition_against_a_number[stored->]",
        "test_a_join[stored]",
        "test_a_table_without_declared_types[facts]",
        "test_a_table_without_declared_types[stored]",
        "test_a_whole_column_against_a_nan[stored-!=]",
        "test_a_whole_column_against_a_nan[stored-<=]",
        "test_a_whole_column_against_a_nan[stored-<]",
        "test_a_window[stored]",
        "test_aggregates[stored]",
        "test_an_order[stored-False-False]",
        "test_an_order[stored-False-True]",
        "test_an_order[stored-True-False]",
        "test_an_order[stored-True-True]",
        "test_in_a_list[stored]",
        "test_in_a_list_as_a_value[stored]",
        "test_the_greatest_and_the_least[stored-Least-min]",
    ],
    "its CAST of a text to BIGNUMERIC or FLOAT64 takes any text, and loses digits": [
        "test_a_text_that_is_no_number_is_an_error[ToFloat64-10]",
        "test_a_text_that_is_no_number_is_an_error[ToInt64-10]",
        "test_a_text_that_is_no_number_is_an_error[ToInt64-11]",
        "test_a_text_that_is_no_number_is_an_error[ToInt64-12]",
        "test_a_text_that_is_no_number_is_an_error[ToInt64-9]",
        "test_a_text_to_a_number",
        "test_a_text_written_in_the_program",
    ],
}


def test_key(name: str) -> str:
    """The name of a test item without its engine, nor pytest-xdist's group."""
    name = re.sub(r"@\w+$", "", name)
    return re.sub(r"\bbigquery-|-bigquery\b|\[bigquery\]", "", name)


_REASONS = {test: reason for reason, tests in TESTS.items() for test in tests}


def listed(name: str) -> str | None:
    """The fault a test is listed for."""
    return _REASONS.get(test_key(name))


def fault_of(name: str, error: Exception) -> str | None:
    """The fault of the emulator that made a test fail with `error`."""
    text = str(error)
    return next((reason for message, reason in MESSAGES.items() if message in text), None) or listed(name)
