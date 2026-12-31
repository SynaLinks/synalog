"""`synalog.verify`: a result per assertion, on the caller's session or its own."""

from __future__ import annotations

import duckdb
import pytest

import synalog
from synalog.runners import Session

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


@pytest.mark.parametrize("limit", [0, -1, -2, None, 1.5])
def test_a_limit_that_shows_no_counterexample_is_refused(limit):
    # -1 said that a violated assertion holds.
    with pytest.raises(ValueError, match="limit must be a whole number, 1 or more"):
        synalog.verify(PROGRAM, open_session=Host(-1), limit=limit)


@pytest.mark.parametrize("seconds", [0, -1, float("nan"), float("inf"), 1e30, 5_000_000])
def test_a_time_z3_cannot_be_given_is_refused(seconds):
    for ask in (lambda: synalog.verify(PROGRAM, open_session=Host(1), seconds=seconds), lambda: synalog.prove(PROGRAM, "Paid", "large", seconds=seconds)):
        with pytest.raises(ValueError, match="seconds must be a positive number, 4294967 at most"):
            ask()


def test_the_time_and_the_limit_are_those_given():
    source = """O(id:, amount:) :- orders(id:, amount:);
P(a:, b:, c:) :- O(id: a, amount: b), O(id: c), a > 1, b > 1, c > 1;
@Assert(P, cubes: "∀ a b c, P a b c → a * a * a + b * b * b ≠ c * c * c");
"""
    [found] = synalog.verify(source, open_session=Host(1), seconds=0.2)["assertions"]
    assert found["status"] == "holds" and "in 0.2 seconds" in found["detail"]
    violated = by_name(synalog.verify(PROGRAM, open_session=Host(-1, -2, -3), limit=2))["Order.positive"]
    assert (len(violated["rows"]), violated["more"]) == (2, True)


def test_predicates_are_a_list():
    with pytest.raises(ValueError, match=r"write \['Order'\]"):
        synalog.verify(PROGRAM, "Order", open_session=Host())
