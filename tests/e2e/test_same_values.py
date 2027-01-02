"""What is taken out of a list or picked by an aggregate is a value of its
own type on every engine: the same text, order and nulls."""

from __future__ import annotations

import json

import pytest

import synalog

ENGINES = ("duckdb", "sqlite", "psql", "mysql", "clickhouse", "trino", "presto", "databricks", "bigquery")
on = pytest.mark.parametrize("engine", [pytest.param(e, marks=pytest.mark.engine(e)) for e in ENGINES])

FACTS = """F(i: 1, x: 1.0, t: "a", b: true);
F(i: 2, x: 2.5, t: "b", b: false);
L(l: [1.0, 2.5]);
M(l: ["b", "a"]);
"""
OF_A_LIST = (
    "ArgMin{x -> x :- x in l}", "Min{x :- x in l}", "Element(Array{x -> x :- x in l}, 0)", "Element(Sort(l), 0)",
    "Element(Unique(l), 0)", "Element(Set{x :- x in l}, 0)", "ArgMin{{a: x, b: 1} -> x :- x in l}.a",
)  # fmt: skip
OF_ROWS = {
    "ArgMin= x -> i": "1", "ArgMax= x -> i": "2.5", "Min= x": "1", "Max= x": "2.5", "Mode= x": "1", "ArgMin= t -> i": "a",
    "ArgMin= b -> i": "true", "ArgMax= b -> i": "false",
}  # fmt: skip


def one(runner_for, engine: str, source: str):
    ((value,),) = runner_for(engine).run_plan(synalog.plan(source, "Q", engine=engine))
    return value


@on
@pytest.mark.parametrize("value", OF_A_LIST)
def test_the_text_of_an_item(engine, value, runner_for):
    for source, expected in (("L", "1"), ("M", "a")):
        assert one(runner_for, engine, f"{FACTS}Q(v: ToString({value})) :- {source}(l:);") == expected
        assert one(runner_for, engine, f"{FACTS}P(v: {value}) :- {source}(l:);\nQ(v: ToString(v)) :- P(v:);") == expected


@on
@pytest.mark.parametrize("aggregate", OF_ROWS)
def test_the_text_of_a_value_picked(engine, aggregate, runner_for):
    source = f"{FACTS}P(v? {aggregate}) distinct :- F(i:, x:, t:, b:);\nQ(v: ToString(v)) :- P(v:);"
    assert one(runner_for, engine, source) == OF_ROWS[aggregate]


@on
def test_a_value_picked_in_a_subquery(engine, runner_for):
    for value, expected in (("ArgMin{x -> x :- F(i:, x:)}", "1"), ("Max{x :- F(i:, x:)}", "1")):
        assert one(runner_for, engine, f"{FACTS}K(i: 1);\nQ(v: ToString({value})) :- K(i:);") == expected


@on
def test_a_large_number_picked_keeps_its_digits(engine, runner_for):
    source = "T(i: 1, x: 9007199254740993);\nP(v? ArgMin= x -> i) distinct :- T(i:, x:);\nQ(v: ToString(v)) :- P(v:);"
    assert one(runner_for, engine, source) == "9007199254740993"


@on
@pytest.mark.parametrize("function", ["Sort", "Unique", "Set of rows", "Set of a list"])
def test_the_order_and_the_nulls(engine, function, runner_for):
    rows = "".join(f"T(x: {x});\n" for x in ("10.5", "2.5", "null", "1.0", "2.5"))
    source = {
        "Set of rows": rows + "Q(v? Set= x) distinct :- T(x:);",
        "Set of a list": "L(l: [10.5, 2.5, null, 1.0, 2.5]);\nQ(v: Set{x :- x in l}) :- L(l:);",
    }.get(function, f"L(l: [10.5, 2.5, null, 1.0, 2.5]);\nQ(v: {function}(l)) :- L(l:);")
    got = one(runner_for, engine, source)
    got = json.loads(got) if isinstance(got, str) else got
    expected = [1.0, 2.5, 2.5, 10.5, None] if function == "Sort" else [1.0, 2.5, 10.5, None]
    assert [x if x is None else float(x) for x in got] == expected


@on
def test_null_scores_and_items(engine, runner_for):
    # The item of the best row, a null too; a null score comes last.
    for rows, expected in (("T(i: null, s: 5);\nT(i: 1, s: 3);\n", None), ("T(i: 1, s: null);\nT(i: 2, s: null);\n", 2)):
        got = one(runner_for, engine, rows + "Q(v? ArgMax= i -> s) distinct :- T(i:, s:);")
        assert (got if got is None else float(got)) == expected


@on
def test_a_key_computed_beside_one_a_condition_sets(engine, runner_for):
    """Presto's optimizer never ended on them, grouped as they are written."""
    for rows, key in (("U(i:, x: a)", "a"), ("a in [0, 1]", "a"), ("P(a:)", "a")):
        for other in ("0", f"{key} * 0"):
            source = f"U(i: 1, x: 0);\nU(i: 2, x: 0);\nU(i: 3, x: 1);\nP(a: x) distinct :- U(x:);\nR(a:, b: {other}, n? += 1) distinct :- {rows}, {key} == 0;\nQ(v: ToString(a + b)) :- R(a:, b:);"
            assert one(runner_for, engine, source) == "0"


BIG = "B(i: 1, id: 9007199254740993);\nB(i: 2, id: 5);\n"
IN_A_RECORD = {
    "picked": BIG + "L(r? ArgMin= {id:} -> i) distinct :- B(i:, id:);\nQ(v: ToString(r.id)) :- L(r:);",
    "in an ordered list": BIG + "L(l? Array= i -> {id:}) distinct :- B(i:, id:);\nQ(v: ToString(Element(l, 0).id)) :- L(l:);",
    "in an ordered list, alone": BIG + "L(l? Array= i -> id) distinct :- B(i:, id:);\nQ(v: ToString(Element(l, 0))) :- L(l:);",
    "in lists put together": BIG + "L(l? List= {id:}) distinct :- B(i:, id:), i == 1;\nM(l: ArrayConcat(l, l)) :- L(l:);\nQ(v: ToString(Element(l, 0).id)) :- M(l:);",
    "any of them": BIG + "L(r? AnyValue= {id:}) distinct :- B(i:, id:), i == 1;\nQ(v: ToString(r.id)) :- L(r:);",
    "unless null": BIG + "L(r: {id: Nullif(id, 5)}) :- B(i:, id:), i == 1;\nQ(v: ToString(r.id)) :- L(r:);",
    "in a record": "R(r: {a: {id: 9007199254740993}});\nQ(v: ToString(r.a.id)) :- R(r:);",
    "of two rules": "R(r: {id: 9007199254740993});\nR(r: {id: 5});\nQ(v: ToString(Max{r.id :- R(r:)}));",
    "of a recursion": "R(n: 0, r: {id: 9007199254740990}) distinct;\nR(n: n + 1, r: {id: r.id + 1}) distinct :- R(n:, r:), n < 3;\n"
    "@Recursive(R, 5);\nQ(v: ToString(r.id)) :- R(n: 3, r:);",
}


@on
@pytest.mark.parametrize("where", IN_A_RECORD)
def test_a_large_number_in_a_record_keeps_its_digits(engine, where, runner_for):
    assert one(runner_for, engine, IN_A_RECORD[where]) == "9007199254740993"


@on
def test_records_of_whole_numbers_beside_records_of_fractions(engine, runner_for):
    for source in (
        "R(r: {id: 2});\nR(r: {id: 1.5});\nQ(v: \"ok\") :- Sum{r.id * 2 :- R(r:)} == 7;",
        "B(i: 1, id: 2);\nL(r? ArgMin= {id:} -> i) distinct :- B(i:, id:);\nR(r:) :- L(r:);\nR(r: {id: 1.5});\nQ(v: \"ok\") :- Sum{r.id * 2 :- R(r:)} == 7;",
        "B(i: 1, id: 2);\nL(l? Array= i -> {id:}) distinct :- B(i:, id:);\nR(l:) :- L(l:);\nR(l: [{id: 1.5}]);\nQ(v: \"ok\") :- Sum{r.id * 2 :- R(l:), r in l} == 7;",
        # Larger than what ClickHouse puts beside a fraction by itself.
        "B(i: 1, id: 5000000000);\nL(l? Array= i -> id) distinct :- B(i:, id:);\nR(l:) :- L(l:);\nR(l: [1.5]);\nQ(v: \"ok\") :- Sum{x * 2 :- R(l:), x in l} == 10000000003;",
        "R(l: [{id: 2}, {id: 1.5}]);\nQ(v: \"ok\") :- R(l:), Element(l, 0).id * 2 + Element(l, 1).id * 2 == 7;",
        "B(i: 1);\nR(r: (if i == 1 then {id: 2} else {id: 1.5})) :- B(i:);\nQ(v: \"ok\") :- R(r:), r.id * 3.5 == 7;",
    ):
        assert one(runner_for, engine, source) == "ok"
