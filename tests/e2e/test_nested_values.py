"""Lists of lists, and lists and records that hold a null: equal and in order
the same way on every engine, by what they hold, a null the greatest."""

from __future__ import annotations

import json

import pytest

import synalog

ENGINES = ("duckdb", "sqlite", "psql", "mysql", "clickhouse", "trino", "presto", "databricks", "bigquery")
on = pytest.mark.parametrize("engine", [pytest.param(e, marks=pytest.mark.engine(e)) for e in ENGINES])

# The values of T(i:, x:) for i of 1, 2 and 3, and the i in the order of x.
VALUES = {
    "numbers": (("[2, 1]", "[10]", "[2.5]"), [1, 3, 2]),
    "a null in a list": (("[2, null]", "[2, 5]", "[1, 9]"), [3, 2, 1]),
    "records of lists": (("{a: 10, b: [2, 1]}", "{a: 2, b: [10]}", "{a: 10, b: [2.5]}"), [2, 1, 3]),
    "a null in a record": (("{a: 1, b: null}", "{a: 1, b: 5}", "{a: null, b: 0}"), [2, 1, 3]),
    "lists of lists": (("[[2, 1]]", "[[10]]", "[[2, 1], [0]]"), [1, 3, 2]),
    "texts": (('["b", "a"]', '["ab"]', '["a", "zz"]'), [3, 2, 1]),
}
values = pytest.mark.parametrize("held", VALUES)


def facts(held) -> str:
    return "".join(f"T(i: {i}, x: {x});\n" for i, x in enumerate(VALUES[held][0], 1))


def plain(value):
    if isinstance(value, str) and value[:1] in ("[", "{"):
        value = json.loads(value)
    if isinstance(value, dict):
        value = list(value.values())
    if isinstance(value, (list, tuple)):
        return tuple(plain(x) for x in value)
    return value if value is None or isinstance(value, str) else float(value)


def answer(runner_for, engine, source) -> list:
    return sorted((plain(tuple(r)) for r in runner_for(engine).run_plan(synalog.plan(source, "Q", engine=engine))), key=repr)


LISTED = "P(l? List= x) distinct :- T(x:);\n"
AT = "k in Range(3), T(i:, x: Element(s, k));\n"
ORDERS = {
    "Set=": "P(s? Set= x) distinct :- T(x:);\nQ(i:, k:) :- P(s:), " + AT,
    "Set": LISTED + "M(s: Set{x :- x in l}) :- P(l:);\nQ(i:, k:) :- M(s:), " + AT,
    "Sort": LISTED + "M(s: Sort(l)) :- P(l:);\nQ(i:, k:) :- M(s:), " + AT,
    "Unique": LISTED + "M(s: Unique(l)) :- P(l:);\nQ(i:, k:) :- M(s:), " + AT,
    "ties": "K(x) = ArgMinK(x, 3);\nP(s? K= {i:, x:} -> 1) distinct :- T(i:, x:);\n"
    "Q(i: r.i, k:) :- P(s:), k in Range(3), r == Element(s, k);\n",
    "scores": "K(x) = ArgMinK(x, 3);\nP(s? K= i -> x) distinct :- T(i:, x:);\nQ(i: Element(s, k), k:) :- P(s:), k in Range(3);\n",
}


@on
@values
@pytest.mark.parametrize("read", ORDERS)
def test_their_order(engine, held, read, runner_for):
    order = [1, 2, 3] if read == "ties" else VALUES[held][1]
    assert answer(runner_for, engine, facts(held) + ORDERS[read]) == sorted((float(i), float(k)) for k, i in enumerate(order))


ENDS = {
    "Max=": "P(a? Min= x, b? Max= x) distinct :- T(x:);\nQ(i:, j:) :- P(a:, b:), T(i:, x: a), T(i: j, x: b);\n",
    "ArgMax=": "Q(i? ArgMin= i -> x, j? ArgMax= i -> x) distinct :- T(i:, x:);\n",
    "Max": LISTED
    + "M(a: Min{x :- x in l}, b: Max{x :- x in l}) :- P(l:);\nQ(i:, j:) :- M(a:, b:), T(i:, x: a), T(i: j, x: b);\n",
    "ArgMax of ties": LISTED
    + "M(a: ArgMin{x -> 1 :- x in l}, b: ArgMax{x -> 1 :- x in l}) :- P(l:);\n"
    + "Q(i:, j:) :- M(a:, b:), T(i:, x: a), T(i: j, x: b);\n",
    "ArgMax of scores": LISTED
    + "M(a: ArgMin{x -> x :- x in l}, b: ArgMax{x -> x :- x in l}) :- P(l:);\n"
    + "Q(i:, j:) :- M(a:, b:), T(i:, x: a), T(i: j, x: b);\n",
    "@OrderBy": '@OrderBy(A, "x");\n@Limit(A, 1);\nA(i:, x:) :- T(i:, x:);\n'
    '@OrderBy(B, "x", "DESC");\n@Limit(B, 1);\nB(i:, x:) :- T(i:, x:);\nQ(i:, j:) :- A(i:), B(i: j);\n',
}


@on
@values
@pytest.mark.parametrize("read", ENDS)
def test_the_least_and_the_greatest(engine, held, read, runner_for):
    order = VALUES[held][1]
    assert answer(runner_for, engine, facts(held) + ENDS[read]) == [(float(order[0]), float(order[2]))]


PAIR = "Q(i:, j:) :- T(i:, x:), T(i: j, x: y), "
SAME = [(i, i) for i in (1.0, 2.0, 3.0)]
EQUALITIES = {
    "==": (PAIR + "x == y;", SAME),
    "is": (PAIR + "x is y;", SAME),
    "!=": (PAIR + "x != y;", [(i, j) for i in (1.0, 2.0, 3.0) for j in (1.0, 2.0, 3.0) if i != j]),
    "a negation": ("G(x:) :- T(i: 1, x:);\nQ(i:) :- T(i:, x:), ~G(x:);", [(2.0,), (3.0,)]),
    "a group": ("P(x:, n? += 1) distinct :- T(x:) | T(x:);\nQ(n:, i:) :- P(x:, n:), T(i:, x:);", [(2.0, i) for i in (1.0, 2.0, 3.0)]),
}


@on
@values
@pytest.mark.parametrize("read", EQUALITIES)
def test_they_are_equal(engine, held, read, runner_for):
    source, expected = EQUALITIES[read]
    assert answer(runner_for, engine, facts(held) + source) == expected


UNEVEN = "L(l: [[1, 2], [3]]);\n"
ALONE = {
    "a list of lists": ("Q(v: [[1, 2], [3]]);", ((1, 2), (3,))),
    "three deep": ("Q(v: [[[1], [2, 3]], [[4]]]);", (((1,), (2, 3)), ((4,),))),
    "Size": ("Q(v: Size([[1, 2], [3, 4]]));", 2),
    "an empty list": ("Q(v: Size([[], [1]]));", 2),
    "Element": ("Q(v: Element(Element([[1, 2], [3]], 0), 1));", 2),
    "x in l": (UNEVEN + "Q(v? += y) distinct :- L(l:), x in l, y in x;", 6),
    "a list in l": ("Q(v: 1) :- [1, 2] in [[1, 2], [3]];", 1),
    "ArrayConcat": ("Q(v: ArrayConcat([[1]], [[2, 3]]));", ((1,), (2, 3))),
    "ArrayConcat is a list": ("L(l: [1]);\nQ(v: 1) :- L(l:), ArrayConcat(l, [2]) == [1, 2];", 1),
    "a combine": (UNEVEN + "Q(v: Max{Size(x) :- x in l}) :- L(l:);", 2),
    "Array=": ("T(i: 2, x: [3]);\nT(i: 1, x: [1, 2]);\nQ(v? Array= i -> x) distinct :- T(i:, x:);", ((1, 2), (3,))),
    "the order fields are written in": ("Q(v: 1) :- x == {a: 1, b: 2}, x == {b: 2, a: 1};", 1),
    "nulls alone": ("L(l: [null, null]);\nQ(v: ArgMax{x -> 1 :- x in l} is null) :- L(l:);", 1),
    "the Max of nulls alone": ("L(l: [null, null]);\nQ(v: Max{x :- x in l} is null) :- L(l:);", 1),
}


@on
@pytest.mark.parametrize("read", ALONE)
def test_a_value(engine, read, runner_for):
    source, expected = ALONE[read]
    assert answer(runner_for, engine, source) == [(plain(expected),)]


FACTS = "T(i: 1, x: 5);\nT(i: 2, x: null);\nE(a: 1, b: 2);\nE(a: 2, b: 3);\n"
#: Lists that hold a null, which BigQuery returns and stores in no list: a
#: program and its rows, in order.
WITH_A_NULL = {
    "written": ("Q(l: [1, null]);", [((1, None),)]),
    "collected": ("Q(l? Set= x) distinct :- T(x:);", [((5, None),)]),
    "in a record": ("Q(r: {a: 1, l: [1, null]});", [((1, (1, None)),)]),
    "in a list": ("Q(l: [[1, null], [2]]);", [(((1, None), (2,)),)]),
    "of texts": ('Q(l: ["a", null]);', [(("a", None),)]),
    "in order": (
        '@OrderBy(Q, "l", "DESC");\nQ(l: [1, 2]);\nQ(l: [1, null]);\nQ(l: [3, 0]);',
        [((3, 0),), ((1, None),), ((1, 2),)],
    ),
    "the first": ('@OrderBy(Q, "l");\n@Limit(Q, 1);\nQ(l: [1, null]);\nQ(l: [0, null]);', [((0, None),)]),
    "null lists": ("@OrderBy(Q, \"k\");\nQ(k: 1, l: null);\nQ(k: 2, l: []);\nQ(k: 3, l: [1]);", [(1, None), (2, ()), (3, (1,))]),
    "a null list in a list": ("Q(l: [[1], null, []]);", [(((1,), None, ()),)]),
    "of no row": ("Q(l:) :- l List= (a :- E(a:), a > 5);", [(None,)]),
    "null lists stored": (
        '@Ground(P);\nP(k: 1, l: null);\nP(k: 2, l: []);\nP(k: 3, l: [1]);\n@OrderBy(Q, "k");\nQ(k:, l:, e: l is null, n: Size(l)) :- P(k:, l:);',
        [(1, None, True, None), (2, (), False, 0), (3, (1,), False, 1)],
    ),
    "a null list stored in a list": ("@Ground(P);\nP(l: [[1], null, []]);\nQ(l:, n: Size(l)) :- P(l:);", [(((1,), None, ()), 3)]),
    "stored": ("@Ground(P);\nP(i: 1, l: [1, null]);\nQ(l:, n: Size(l), x: Element(l, 0)) :- P(l:);", [((1, None), 2, 1)]),
    "stored in a list": ("@Ground(P);\nP(l: [[1, null], [2]]);\nQ(l: Element(l, 0)) :- P(l:);", [((1, None),)]),
    "stored in a record": ("@Ground(P);\nP(r: {a: 1, l: [1, null]});\nQ(l: r.l) :- P(r:);", [((1, None),)]),
    "a recursion": (
        '@OrderBy(Q, "a");\n@Recursive(P, 3);\nP(a:, l: [a, null]) :- E(a:);\nP(a: b, l: ArrayConcat(l, [b])) :- P(a:, l:), E(a:, b:);\n'
        "Q(a:, l:) :- P(a:, l:), Size(l) > 2;",
        [(2, (1, None, 2)), (3, (1, None, 2, 3)), (3, (2, None, 3))],
    ),
    "a deep recursion": (
        "@Recursive(P, 30);\nP(a: 0, l: [0, null]);\nP(a: a + 1, l: [a + 1, null]) :- P(a:), a < 25;\nQ(l:) :- P(a: 25, l:);",
        [((25, None),)],
    ),
}


@on
@pytest.mark.parametrize("name", WITH_A_NULL)
def test_a_list_returned_with_a_null(engine, name, runner_for):
    source, expected = WITH_A_NULL[name]
    if engine == "psql" and name == "in a record":
        # Its driver gives the text of a record.
        expected = [('(1,"{1,NULL}")',)]
    got = [plain(tuple(r)) for r in runner_for(engine).run_plan(synalog.plan(FACTS + source, "Q", engine=engine))]
    assert (sorted(got, key=repr) if name == "a recursion" else got) == [plain(r) for r in expected]


@on
def test_a_page_of_lists_with_a_null(engine, runner_for):
    source = '@OrderBy(Q, "l");\nQ(l: [3, null]);\nQ(l: [1, null]);\nQ(l: [2, null]);'
    plan = synalog.plan(source, "Q", engine=engine, limit=1, offset=1)
    assert [plain(tuple(r)) for r in runner_for(engine).run_plan(plan)] == [((2.0, None),)]
