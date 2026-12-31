"""`synalog.verify`: a result per assertion, on the caller's session or its own."""

from __future__ import annotations

import duckdb
import pytest

import synalog
from synalog import verifying
from synalog.runners import Session, session as open_session

PROGRAM = """Orders(id:, amount:) :- orders(id:, amount:), id ~ Int, amount ~ Int;
@Assert(Order, positive: "∀ i a, Order i a → a > 0");
Order(id:, amount:) :- Orders(id:, amount:);
@Assert(Paid, positive: "∀ i a, Paid i a → a > 0", large: "∀ i a, Paid i a → a > 5");
Paid(id:, amount:) :- Order(id:, amount:), id < 10;
"""


class Host(Session):
    """A host's session, on its own connection."""

    engine = "duckdb"

    def __init__(self, *amounts: int):
        self.db = duckdb.connect()
        self.db.execute("CREATE TABLE orders (id BIGINT, amount BIGINT)")
        for row in enumerate(amounts):
            self.db.execute("INSERT INTO orders VALUES (?, ?)", row)

    def execute(self, statement):
        found = self.db.execute(statement)
        return [column[0] for column in found.description], found.fetchall()


def by_name(found: dict) -> dict:
    return {f"{a['predicate']}.{a['name']}": a for a in found["assertions"]}


def test_a_result_per_assertion_on_the_callers_session():
    s = Host(7, 8)
    found = synalog.verify(PROGRAM, open_session=s)
    assert found["types"] == {"matching": 2, "wrong": [], "unknown": []}
    results = by_name(found)
    assert {label: a["status"] for label, a in results.items()} == {
        "Order.positive": "holds",
        "Paid.positive": "proved",
        "Paid.large": "holds",
    }
    assert results["Paid.positive"]["given"] == ["Order.positive"]
    assert "the rules allow a counterexample" in results["Paid.large"]["detail"]
    assert s.execute("SELECT 1")[1] == [(1,)]  # left open


def test_a_violated_axiom_proves_nothing():
    results = by_name(synalog.verify(PROGRAM, open_session=Host(7, -1, -2), limit=1))
    axiom, built = results["Order.positive"], results["Paid.positive"]
    assert (axiom["status"], axiom["rows"], axiom["more"], axiom["detail"]) == ("violated", [(1, -1)], True, None)
    assert built["status"] == "violated" and "fix Order.positive first" in built["detail"]
    # Also when it was not asked about.
    (only,) = synalog.verify(PROGRAM, ["Paid"], open_session=Host(7, -1))["assertions"][:1]
    assert only["status"] == "violated"


def test_types_that_are_not_the_databases_prove_nothing():
    found = synalog.verify(PROGRAM.replace("amount ~ Int", "amount ~ Str").replace("a > 0", "a = a").replace("a > 5", "a = a"), open_session=Host(7))
    assert len(found["types"]["wrong"]) == 1
    assert "proved" not in {a["status"] for a in found["assertions"]}


def test_an_assertion_that_cannot_run_leaves_the_others_their_result():
    source = PROGRAM + 'Gone(x:) :- gone(x:);\nG(x:) :- Gone(x:), x > 0;\n@Assert(G, positive: "∀ x, G x → x > 0");\n'
    results = by_name(synalog.verify(source, open_session=Host(7)))
    assert results["G.positive"]["status"] == "error" and "gone" in results["G.positive"]["detail"]
    assert results["Paid.positive"]["status"] == "proved"


def test_it_connects_by_itself(tmp_path):
    (tmp_path / "orders.csv").write_text("id,amount\n1,7\n")
    found = synalog.verify(PROGRAM, project=tmp_path, loads=[("orders", str(tmp_path / "orders.csv"))])
    assert by_name(found)["Paid.positive"]["status"] == "proved"


def test_what_it_refuses():
    with pytest.raises(ValueError, match="Undefined predicate"):
        synalog.verify("P(x:) :- Q(x:);", open_session=Host())
    with pytest.raises(ValueError, match="No assertion for Orders: the predicates with one are Order, Paid"):
        synalog.verify(PROGRAM, ["Orders"], open_session=Host())


def on(engine: str, tables: str, source: str) -> list[dict]:
    with open_session(engine) as s:
        for statement in tables.split(";"):
            s.run(statement)
        return synalog.verify(source, engine=engine, open_session=s)["assertions"]


ANN = "CREATE TABLE orders (customer TEXT COLLATE NOCASE, amount INT); INSERT INTO orders VALUES ('Ann', 1), ('ann', 2)"
REVENUE = """Rows(customer:, amount:) :- orders(customer:, amount:);
Orders(customer:, amount:) :- Rows(customer:, amount:), customer is not null;
@Ground(Revenue);
Revenue(customer:, total? += amount) distinct :- Orders(customer:, amount:);
@Assert(Revenue, every: "∀ c a, Orders c a → ∃ t, Revenue c t");
"""


@pytest.mark.parametrize("engine,status", [("duckdb", "holds"), ("sqlite", "violated")])
def test_values_compared_are_run_on_the_data_when_they_are_text(engine, status):
    # SQLite's stored table has no collation: 'ann' is then no row of Revenue.
    (found,) = on(engine, ANN, REVENUE)
    assert found["status"] == status, found
    plain = ANN.replace(" COLLATE NOCASE", "")
    (found,) = on(engine, plain, REVENUE)
    assert (found["status"], found["detail"]) == ("holds", "the proof compares texts, and their collation is not known")
    # Other values have no collation.
    numbers = "CREATE TABLE orders (customer INT, amount INT); INSERT INTO orders VALUES (1, 1), (1, 2)"
    assert on(engine, numbers, REVENUE)[0]["status"] == "proved"


@pytest.mark.parametrize("type_,status", [
    ("DATE", "proved"), ("TIMESTAMP", "proved"), ("TIMESTAMP WITH TIME ZONE", "proved"), ("UUID", "proved"), ("DOUBLE", "proved"),
    ("UNION(n INT, s VARCHAR)", "violated"), ("INT[]", "holds"),
])
def test_only_types_that_compare_as_they_are_are_proved(type_, status):
    source = "T(x:) :- t(x:);\nP(x:) :- T(x:), x is not null;\n@Assert(P, same: '∀ x, P x → ∃ y, P y ∧ y = x');"
    value = "union_value(n := NULL::INT)" if "UNION" in type_ else "NULL"
    (found,) = on("duckdb", f"CREATE TABLE t (x {type_}); INSERT INTO t VALUES ({value})", source)
    assert found["status"] == status, found


def test_a_text_with_a_nul_leaves_the_others_their_result():
    source = "T(x:) :- t(x:);\nP(x:) :- T(x:), x != \"a\0b\";\n@Assert(P, a: '∀ x, P x → x ≠ \"c\"', b: '∀ x, P x → x = x');"
    found = on("duckdb", "CREATE TABLE t (x VARCHAR)", source)
    assert len(found) == 2 and all(a["status"] in ("holds", "error") for a in found), found


def test_a_wrong_proof_is_said_to_be_one(monkeypatch):
    wrong = {"proved": True, "given": [], "assuming": ["t.x holds text without a collation"], "types": [("text", [("t", "x")])], "detail": None}
    monkeypatch.setattr(verifying, "prove", lambda *args, **options: wrong)
    source = "P(x:) :- t(x:);\n@Assert(P, s: '∀ x, P x → x = \"a\"');"
    (found,) = on("duckdb", "CREATE TABLE t AS SELECT 'b' AS x", source)
    assert found["status"] == "violated"
    assert "where t.x holds text" in found["detail"] and "the proof is wrong; report a wrong proof" in found["detail"]
    assert "a column of text has a collation" in found["detail"]
    wrong |= {"assuming": [], "types": []}
    # Nothing it takes for granted is of the data: it is not run there.
    assert on("duckdb", "CREATE TABLE t AS SELECT 'b' AS x", source)[0]["status"] == "proved"


@pytest.mark.parametrize("engine", ["duckdb", "sqlite"])
def test_a_text_of_several_lines_is_the_same_wherever_it_is_written(engine):
    source = '''T(x:) :- t(x:);
Line(x: """a
b""");
P(x:) :- T(x:), x == """a
b""";
@Assert(P, line: "∀ x, P x → Line x", some: "∃ x, P x");'''
    found = on(engine, "CREATE TABLE t (x TEXT); INSERT INTO t VALUES ('a\nb')", source)
    assert [a["status"] for a in found] == ["holds", "holds"], found
