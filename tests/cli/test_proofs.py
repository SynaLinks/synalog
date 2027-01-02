"""Tests for proofs of assertions: `prove`, and what `verify` says of them.

A proof says that no database holds a counterexample. The oracle is the search
for counterexamples itself: random programs and statements are proved, then run
on random databases, with nulls, duplicate rows, the largest integers, and
whatever types the proof does not rule out. Nothing proved may be violated.

`SYNALOG_PROOF_PROGRAMS` sets how many random programs are tried.

Run with: python -m pytest tests/cli/test_proofs.py
"""

from __future__ import annotations

import os
import random
import re
from decimal import Decimal

import pytest
from click.testing import CliRunner

import synalog
from synalog import verifying
from synalog.checking import refuted_types
from synalog.cli import main
from synalog.runners import DuckDbSession, SqliteSession

ENGINES = {"duckdb": DuckDbSession, "sqlite": SqliteSession}
#: A proof needs no server: these are tried for every engine that has proofs.
PROVED_ON = [*ENGINES, "psql", "mysql", "clickhouse", "trino", "presto", "databricks", "bigquery"]


def prove(rules: str, statement: str, engine: str = "duckdb", predicate: str = "P") -> dict:
    return synalog.prove(f"{rules}\n@Assert({predicate}, s: '{statement}');", predicate, "s", engine=engine)


ORDERS = """
Order(id:, customer:, amount:) :- orders(id:, customer:, amount:), amount > 0;
Customer(customer:) :- customers(customer:);
Known(id:, customer:, amount:) :- Order(id:, customer:, amount:), Customer(customer:);
Unknown(id:, customer:) :- Order(id:, customer:), ~Customer(customer:);
Revenue(customer:, total? += amount, best? Max= amount, n? Count= id) distinct :- Order(id:, customer:, amount:);
"""

PROVED = {
    "a condition of the rule": (ORDERS, "∀ i c a, Order i c a → a > 0", ["orders.amount holds numbers"]),
    "a weaker one": (ORDERS, "∀ i c a, Order i c a → a > -5", ["orders.amount holds numbers"]),
    "a reference": (
        ORDERS, "∀ i c a, Known i c a → Customer c",
        ["customers.customer and orders.customer hold values of one type and collation", "orders.amount holds numbers"],
    ),
    "a negation": (
        ORDERS, "∀ i c, Unknown i c → Customer c → False",
        ["customers.customer and orders.customer hold values of one type and collation", "orders.amount holds numbers"],
    ),
    "one row per group": (ORDERS, "∀ c r s, (∃ b n, Revenue c r b n) → (∃ b n, Revenue c s b n) → r = s", None),
    "a sum of positive amounts": (ORDERS, "∀ c r b n, Revenue c r b n → r > 0", None),
    "a maximum is reached": (ORDERS, "∀ c r b n, Revenue c r b n → b > 0", None),
    "a maximum is at most the sum": (ORDERS, "∀ c r b n, Revenue c r b n → n ≥ 0", None),
    "bounded integers": ("P(x: ToInt64(a) + 1) :- t(a:), ToInt64(a) < 10;", "∀ x, P x → x ≤ 10", []),
    # Past 64 bits the query stops: no row is wrong.
    "a larger integer": ("P(x: ToInt64(a), y: ToInt64(a) + 1) :- t(a:);", "∀ x y, P x y → y > x", []),
    "an integer between two": ("P(x: ToInt64(a)) :- t(a:), ToInt64(a) > 1;", "∀ x, P x → x ≥ 2", []),
    "large integers in a list": ("P(x: x + 1) :- x in [9007199254740993, 5];", "∀ x, P x → x > 5", []),
    "facts": ("P(x: 1);\nP(x: 2);", "∀ x, P x → x ∈ {1, 2}", []),
    "texts": ('P(s:) :- t(s:), s in ["paid", "due"];', '∀ s, P s → s ≠ "lost"', ["t.s holds text without a collation"]),
    "nulls ruled out": ("P(x:) :- t(x:), x is not null;", "∀ x, P x → ∃ y, P y ∧ y = x",
        ["t.x holds values without a collation"]),
    "no row at all": ("P(x:) :- t(x:), x > 1, x < 1;", "∀ x, P x → False", ["t.x holds numbers"]),
    "an equation": ("P(a:, b: ToInt64(a) + 1) :- t(a: a), ToInt64(a) == a, a < 5, a > 0;", "∀ a b, P a b → b = a + 1", None),
    "a computed text": (
        "P(s: Ifnull(s, r)) :- t(s:, r:), s is not null;", "∀ s, P s → ∃ r, P r ∧ r = s",
        ["t.r and t.s hold values of one type and collation"],
    ),
    "a greatest text": ("P(s? Max= s) distinct :- t(s:), s is not null;", "∀ s, P s → s = s",
        ["t.s holds values without a collation"]),
    "a recursion": (
        "@Recursive(P, 9);\nP(x:, n:) distinct :- t(x:, n:), n > 0;\n"
        "P(x:, n: n * m) distinct :- P(x:, n:), t(x: n, n: m), m > 0;", "∀ x n, P x n → n > 0",
        ["t.n and t.x hold 64-bit integers"],
    ),
    "a total without a key": (
        "P(n? Count= x) distinct :- t(x:);", "∃ n, P n", [],
    ),
}

NOT_PROVED = {
    # A null equals nothing, itself included.
    "nulls": ("P(x:) :- t(x:);", "∀ x, P x → ∃ y, P y ∧ y = x", "null"),
    "an empty table": ("P(x:) :- t(x:);", "∃ x, P x", "counterexample"),
    "a duplicated key": ("P(k:, v:) :- t(k:, v:);", "∀ k v w, P k v → P k w → v = w", "counterexample"),
    "a wrong bound": ("P(x:) :- t(x:), x > 0;", "∀ x, P x → x > 1", "counterexample"),
    "a sum of any amounts": ("P(k:, v? += v) distinct :- t(k:, v:);", "∀ k v, P k v → v > 0", "counterexample"),
    "a sum without rows": ("P(v? += v) distinct :- t(v:), v > 0;", "∃ v, P v ∧ v > 0", "counterexample"),
    "texts under a collation": (
        'P(s:) :- t(s:), s == "Paid";', '∀ s, P s → s ≠ "PAID"', "counterexample"),
    "powers": ("P(x: a ^ 0.5) :- t(a:);", "∀ x, P x → x = x", "'a ^ 0.5' is followed only by a whole number"),
    "remainders of floats": ("P(x: a % 0.5) :- t(a:);", "∀ x, P x → x < 1", "'a % 0.5' is a remainder of floats"),
    "numbers floats confuse": (
        "P(x:) :- t(x:), x >= 16777217;", "∀ x, P x → x > 16777216", "not exact in a column of floats"),
    "decimals floats confuse": (
        "P(x:) :- t(x:), x >= 0.1000000001;", "∀ x, P x → x > 0.1", "are one in a column of floats"),
    "a function of texts": ('P(s: Upper(s)) :- t(s:);', '∀ s, P s → s ≠ "a"', "'Upper(s)' is not followed"),
    "an average": ("P(v? Avg= v) distinct :- t(v:);", "∀ v, P v → v > 0", "is not followed"),
    "a limit": ("@Limit(P, 1);\nP(x:) :- t(x:);", "∀ x, P x → x = x", "@Limit(P)"),
    "a recursion cut short": (
        "@Recursive(P, 5);\nP(x:, y:) :- t(x:, y:);\nP(x:, y: z) :- P(x:, y:), t(x: y, y: z);",
        "∀ x y z, P x y → P y z → P x z", "the rules allow a counterexample"),
    "what a step breaks": (
        "@Recursive(P, 5);\nP(x: 1) distinct;\nP(x: y + 1) distinct :- P(x: y);",
        "∀ x, P x → x < 3", "assert something stronger that every step keeps"),
}


@pytest.mark.parametrize("engine", PROVED_ON)
@pytest.mark.parametrize("name", PROVED)
def test_proved(name, engine):
    rules, statement, assuming = PROVED[name]
    predicate = "Order" if rules is ORDERS else "P"
    found = prove(rules, statement, engine, predicate)
    assert found["proved"], found["detail"]
    assert found["detail"] is None
    if assuming is not None:
        # Where a NaN is not equal to itself, what is compared is said to have none.
        said = [a.removesuffix(", no floats") for a in found["assuming"] if not a.endswith("values, no floats")]
        assert said == assuming
        assert engine in ("clickhouse", "trino", "presto", "bigquery") or found["assuming"] == assuming


@pytest.mark.parametrize("engine", PROVED_ON)
@pytest.mark.parametrize("name", NOT_PROVED)
def test_not_proved(name, engine):
    rules, statement, reason = NOT_PROVED[name]
    found = prove(rules, statement, engine)
    assert not found["proved"]
    assert reason in found["detail"], found["detail"]
    assert found["assuming"] == []


def test_a_search_out_of_time_is_not_a_proof():
    # Fermat's cubes: true, and beyond Z3.
    rules = "P(x: ToInt64(a), y: ToInt64(b), z: ToInt64(c)) :- t(a:, b:, c:);"
    statement = "∀ x y z, P x y z → 0 < x → 0 < y → 0 < z → x < 999 → y < 999 → z < 999 → x * x * x + y * y * y ≠ z * z * z"
    source = f"{rules}\n@Assert(P, s: '{statement}');"
    found = synalog.prove(source, "P", "s", seconds=0.2)
    assert not found["proved"]
    assert "in 0.2 seconds" in found["detail"]
    with pytest.raises(ValueError, match="seconds must be a positive number"):
        synalog.prove(source, "P", "s", seconds=0)


def test_a_formula_too_long_is_not_searched():
    # Written out, each predicate reads the table twice as often as the one before.
    def doubling(n: int) -> str:
        steps = "\n".join(f"P{i}(x:) :- P{i - 1}(x:), P{i - 1}(x: x + 1);" for i in range(1, n + 1))
        return f"P0(x:) :- t(x:), x > 0;\n{steps}\nP(x:) :- P{n}(x:);"

    assert "read more than 1000 predicates" in prove(doubling(10), "∀ x, P x → x > 0")["detail"]
    assert prove(doubling(2), "∀ x, P x → x > 0")["proved"]


def test_any_number_but_zero_is_true_where_booleans_are_integers():
    rules = "T(b:, n:) :- t(b:, n:);\nP(n:) :- T(b:, n:), b, !(b == true);"
    assert prove(rules, "∀ n, P n → n > 5", "duckdb")["proved"]
    for engine in ("sqlite", "mysql"):
        assert not prove(rules, "∀ n, P n → n > 5", engine)["proved"]


def test_errors_are_those_of_the_search():
    with pytest.raises(ValueError, match="No assertion 'P.other'"):
        synalog.prove("P(x: 1);", "P", "other")


def test_imported_names_are_as_written(tmp_path):
    (tmp_path / "shop.l").write_text("Sale(x:) :- sales(x:);\nOne(x? Avg= x) distinct :- Sale(x:);\n")
    source = "import shop.One;\nP(x:) :- One(x:);\n@Assert(P, s: '∀ x, P x → x > 0');"
    found = synalog.prove(source, "P", "s", import_root=[str(tmp_path)])
    assert "shop_" not in found["detail"].lower()


AXIOMS = """
Order(customer:, amount:) :- orders(customer:, amount:);
Revenue(customer:, total? += amount) distinct :- Order(customer:, amount:), customer is not null;
Small(customer:, total:) :- Revenue(customer:, total:), total < 100;
@Assert(Order, positive: "∀ c a, Order c a → a > 0", small: "∀ c a, Order c a → a < 9");
@Assert(Revenue, positive: "∀ c t, Revenue c t → t > 0");
@Assert(Small, positive: "∀ c t, Small c t → t > 0");
"""


@pytest.mark.parametrize("engine", PROVED_ON)
def test_an_assertion_is_an_axiom_of_those_built_on_it(engine):
    # What only the data can confirm is not proved, and proves what follows.
    axiom = synalog.prove(AXIOMS, "Order", "positive", engine=engine)
    assert not axiom["proved"] and axiom["given"] == []
    revenue = synalog.prove(AXIOMS, "Revenue", "positive", engine=engine)
    assert revenue["proved"], revenue["detail"]
    assert revenue["given"] == ["Order.positive"]  # and not Order.small
    assert revenue["types"] == [("integer", [("orders", "amount")])]


PARTS = """
Uses(part:, component:, qty:) :- uses(part:, component:, qty:);
@Recursive(Contains, 9);
Contains(part:, component:, qty:) distinct :- Uses(part:, component:, qty:);
Contains(part:, component: c, qty: n * m) distinct :-
  Contains(part:, component:, qty: n), Uses(part: component, component: c, qty: m);
Total(component:, qty? += qty) distinct :- Contains(component:, qty:);
@Assert(Uses, positive: "∀ p c n, Uses p c n → n > 0");
@Assert(Contains, positive: "∀ p c n, Contains p c n → n > 0");
@Assert(Total, positive: "∀ c n, Total c n → n > 0");
"""


@pytest.mark.parametrize("engine", PROVED_ON)
def test_what_reads_a_recursion_is_proved_from_what_it_keeps(engine):
    assert synalog.prove(PARTS, "Contains", "positive", engine=engine)["given"] == ["Uses.positive"]
    found = synalog.prove(PARTS, "Total", "positive", engine=engine)
    assert found["proved"] and found["given"] == ["Contains.positive"]


def test_verify_proves_a_recursion(tmp_path):
    for rows, said in [("1,2,2\n2,3,3\n", ["holds", "proved", "proved"]), ("1,2,2\n2,3,-3\n", ["violated"] * 3)]:
        path = tmp_path / "uses.csv"
        path.write_text("part,component,qty\n" + rows)
        output = CliRunner().invoke(main, ["-c", PARTS, "verify", "--load", f"uses={path}"]).output
        assert re.findall(r"^\W \w+\.positive (?:is )?(\w+)", output, re.M) == said, output


def test_two_assertions_never_prove_each_other():
    source = 'P(x:) :- t(x:);\n@Assert(P, a: "∀ x, P x → x > 0", b: "∀ x, P x → 0 < x");'
    for name in "ab":
        assert not synalog.prove(source, "P", name)["proved"]
    # Nor through predicates of the same tables.
    source = 'P(x:) :- t(x:);\nQ(x:) :- t(x:);\n@Assert(P, a: "∀ x, P x → x > 0");\n@Assert(Q, b: "∀ x, Q x → x > 0");'
    assert not synalog.prove(source, "P", "a")["proved"] and not synalog.prove(source, "Q", "b")["proved"]


def test_an_axiom_that_is_not_followed_is_left_out():
    # P reads T and A's rules, and A averages: only T.low is followed.
    source = (
        'T(x:) :- t(x:);\nA(v? Avg= x) distinct :- T(x:);\nP(x:) :- T(x:), x > 1;\nQ(x:) :- P(x:), A(v: x);\n'
        '@Assert(A, high: "∀ v, A v → v > 0");\n@Assert(T, low: "∀ x, T x → x < 5");\n@Assert(P, s: "∀ x, P x → x < 5");'
    )
    found = synalog.prove(source, "P", "s")
    assert found["proved"] and found["given"] == ["T.low"]


def verified(tmp_path, amounts: list, *options: str):
    path = tmp_path / "orders.csv"
    path.write_text("customer,amount\n" + "".join(f"c{i},{a}\n" for i, a in enumerate(amounts)))
    return CliRunner().invoke(main, ["-c", AXIOMS, "verify", "--load", f"orders={path}", *options])


def test_verify_proves_from_what_the_data_confirms(tmp_path):
    result = verified(tmp_path, [3, 4])
    assert result.exit_code == 0, result.output
    assert [line.strip() for line in result.output.splitlines()] == [
        "✓ Order.positive holds",
        "✓ Order.small holds",
        "✓ Revenue.positive proved",
        "✓ Small.positive proved",
    ]


def test_a_violation_says_which_axiom_to_fix(tmp_path):
    result = verified(tmp_path, [3, -4])
    assert result.exit_code == 1
    assert "✗ Order.positive is violated" in result.output and "✗ Revenue.positive is violated" in result.output
    assert "fix Order.positive first" in result.output


def scanned(monkeypatch) -> list[str]:
    """The assertions run on the data from now on, by the limits of their plans."""
    ran = []
    plan = verifying.plan
    monkeypatch.setattr(
        verifying, "plan", lambda *args, **kw: (kw["limit"] and ran.append(f"{args[1]}.{kw['assertion']}"), plan(*args, **kw))[1]
    )
    return ran


def test_what_is_proved_is_not_run_on_the_data(tmp_path, monkeypatch):
    ran = scanned(monkeypatch)
    verified(tmp_path, [3, 4])
    assert ran == ["Order.positive", "Order.small"]
    # The axiom is run even when only what follows is asked for.
    ran.clear()
    assert "✓ Revenue.positive proved" in verified(tmp_path, [3, 4], "Revenue").output
    assert ran == ["Order.positive"]
    # An axiom that is violated proves nothing: the counterexamples are looked for.
    ran.clear()
    assert "✗ Revenue.positive is violated" in verified(tmp_path, [3, -4], "Revenue").output
    assert ran == ["Order.positive", "Revenue.positive"]


def test_text_is_proved_and_run_on_the_data(tmp_path, monkeypatch):
    ran = scanned(monkeypatch)
    path = tmp_path / "t.csv"
    path.write_text("s\na\nb\n")
    source = "T(s:) :- t(s:);\nP(s:) :- T(s:), s == \"a\";\n@Assert(P, a: '∀ s, P s → s = \"a\"');"
    result = CliRunner().invoke(main, ["-c", source, "verify", "--load", f"t={path}"])
    assert "✓ P.a holds" in result.output and ran == ["P.a"], result.output


@pytest.mark.parametrize("engine", ENGINES)
@pytest.mark.parametrize("table", ["t", "other"])
def test_what_is_proved_of_a_missing_table_or_column_is_an_error(engine, table, tmp_path):
    source = "T(x:) :- t(x:);\nP(x:) :- T(x:), x > 0;\n@Assert(P, positive: '∀ x, P x → x > 0');"
    # No type is assumed of this one: nothing else would look for the table.
    bare = "T(x:) :- t(x:);\nP(y: 1) :- T(x:);\n@Assert(P, one: '∀ x, P x → x = 1');"
    path = tmp_path / "t.csv"
    path.write_text("y\n1\n")
    for source in (source, bare) if table == "other" else (source,):
        result = CliRunner().invoke(main, ["-c", source, "--engine", engine, "verify", "--load", f"{table}={path}"])
        assert result.exit_code == 1 and "✓ P" not in result.output, result.output


def test_a_proof_for_other_types_is_not_one_here(tmp_path):
    """Of floats there is one, for those whose calculations stay in range."""
    assert "proved" in verified(tmp_path, [3.5, 4.5]).output
    assert "proved" not in verified(tmp_path, [3.5, float("inf")]).output


#: What is nearly true of fractions: a rule over a and b, two integers or two
#: decimals, a statement, and a row that violates it.
NEARLY = {
    "a part is below the whole": ("x: a / b, y: a :- a > 0, b > a", "x < 1", "BIGINT", 2**53, 2**53 + 1),
    "a remainder is 0 or 1": ("x: a % 2, y: a", "x = 0 ∨ x = 1", "BIGINT", -1, 0),
    "dividing and multiplying back": ("x: a / b * b, y: a :- b > 0", "x = y", "BIGINT", 1, 49),
    "a quotient is never null": ("x: (if a / b is null then 1 else 0), y: a", "x = 0", "BIGINT", 1, 0),
    "a small share is not 0": ("x: a / b, y: a :- a > 0, b > 0", "x > 0.01", "DECIMAL(12, 2)", "0.01", "9999999999.99"),
    "a price at a rate": ("x: a * 1.1, y: a :- a > 0", "x ≤ y + 1", "DECIMAL(12, 2)", "100.00", "0.00"),
}


@pytest.mark.parametrize("engine", ENGINES)
@pytest.mark.parametrize("name", NEARLY)
def test_what_is_nearly_true_of_fractions_is_not_proved(name, engine):
    rule, statement, type_, a, b = NEARLY[name]
    head, _, conditions = rule.partition(" :- ")
    declared = "Int" if type_ == "BIGINT" else "Decimal(12, 2)"
    source = f"T(a:, b:) :- t(a:, b:), a ~ {declared}, b ~ {declared};\nP({head}) :- {', '.join(filter(None, ['T(a:, b:)', conditions]))};"
    source += f'\n@Assert(P, s: "∀ x y, P x y → {statement}");'
    assert not synalog.prove(source, "P", "s", engine=engine)["proved"]
    with ENGINES[engine]() as session:
        session.conn.execute(f"CREATE TABLE t (a {type_}, b {type_})")
        session.conn.execute(f"INSERT INTO t VALUES ({a}, {b})")
        assert session.run(synalog.counterexamples(source, "P", "s", engine=engine))[1]


SHARES = """Sale(shop:, price:, qty:) :- sale(shop:, price:, qty:), price ~ Decimal(12, 2), qty ~ Int;
Revenue(shop:, total? += price * qty) distinct :- Sale(shop:, price:, qty:);
All(total? += total) distinct :- Revenue(total:);
Share(shop:, share: total / all) :- Revenue(shop:, total:), All(total: all), all > 0, total <= all;
Bin(shop:, bin: qty % 10) :- Sale(shop:, qty:);
@Assert(Sale, positive: "∀ s p q, Sale s p q → p > 0 ∧ q > 0");
@Assert(Revenue, positive: "∀ s t, Revenue s t → t > 0");
@Assert(Share, a_part: "∀ s x, Share s x → x ≥ 0 ∧ x ≤ 1");
@Assert(Bin, small: "∀ s b, Bin s b → b < 10");
"""


@pytest.mark.parametrize("engine", PROVED_ON)
@pytest.mark.parametrize("name", ["Revenue.positive", "Share.a_part", "Bin.small"])
def test_shares_of_decimals_are_proved(name, engine):
    proof = synalog.prove(SHARES, *name.split("."), engine=engine)
    assert proof["proved"], proof
    assert proof["given"] == ["Sale.positive"] * (name == "Revenue.positive") or name == "Share.a_part"


@pytest.mark.parametrize("engine, price, status", [
    ("duckdb", "9.99", "proved"), ("sqlite", "9.99", "proved"),
    # A float that was computed is no decimal of two digits.
    ("sqlite", "0.30000000000000004", "holds"),
])  # fmt: skip
def test_verify_proves_shares_of_the_types_there_are(engine, price, status):
    with ENGINES[engine]() as session:
        session.conn.execute("CREATE TABLE sale (shop TEXT, price DECIMAL(12, 2), qty BIGINT)")
        session.conn.execute(f"INSERT INTO sale VALUES ('a', {price}, 3), ('b', 0.01, 12)")
        found = synalog.verify(SHARES, open_session=session, engine=engine)
    assert not found["types"]["wrong"]
    assert {a["name"]: a["status"] for a in found["assertions"] if a["predicate"] != "Sale"} == {"positive": status, "a_part": status, "small": status}, found


def test_verify_says_what_is_proved():
    source = (
        "P(x:) :- T(x:), x > 0;\nT(x: 1);\nU(x:) :- T(x:);\n"
        '@Assert(P, positive: "∀ x, P x → x > 0");\n@Assert(U, small: "∀ x, U x → x < 2");\nQ(x: Sqrt(4));\n'
        '@Assert(Q, two: "∀ x, Q x → x = 2");'
    )
    result = CliRunner().invoke(main, ["-c", source, "verify"])
    assert result.exit_code == 0, result.output
    assert [line.strip() for line in result.output.splitlines()] == [
        "✓ P.positive proved",
        "✓ U.small proved",
        "✓ Q.two holds",
    ]


# --- The oracle ------------------------------------------------------------

TABLES = {"t": ["a", "b", "s"], "u": ["a", "c"]}


def read(rng: random.Random, fractions: bool = False) -> str:
    """The predicates that read them, which may declare some types, decimals
    among them with `fractions`."""
    rules = ""
    declaring = fractions or rng.random() < 0.6
    some = rng.choice([[*DECIMALS, *DECIMALS, "Int", "Int", "Float", ""], DECIMALS[:2], ["Int"], ["Float"]]) if fractions else ["", "Int", "Float", "Float", "Required(Int)", "Required(Float)"]
    for table, columns in TABLES.items():
        fields = ", ".join(f"{c}:" for c in columns)
        types = {c: rng.choice(some) for c in columns if c != "s"}
        declared = "".join(f", {c} ~ {type_}" for c, type_ in types.items() if declaring and type_)
        rules += f"{table.upper()}({fields}) :- {table}({fields}){declared};\n"
    return rules


def declared(source: str) -> dict[str, str]:
    """The types a program of `read` declares, by table and column."""
    return {
        f"{table}.{column}": type_
        for table, types in re.findall(r"^[A-Z]\(.*?\) :- (\w)\(.*?\)(.*);$", source, re.M)
        for column, type_ in re.findall(r"(\w) ~ ((?:Required\()?\w+(?:\(\d+, \d+\))?\)?)", types)
    }


class NoSuchDatabase(Exception):
    """The types declared are not those the proof assumes: `verify` says so."""


#: Texts a rule compares: a column may hold them in another case.
TEXTS = ["x", "y", "X"]
#: Texts of several lines, which a query writes at any depth.
LINES = ["a\nb", "a\n  b"]
DECIMALS = ["Decimal(12, 2)", "Decimal(12, 2)", "Decimal(10, 1)", "Required(Decimal(18, 4))", "Decimal(28, 6)"]
#: The largest integers, and those a double starts to confuse.
EDGES = [2**63 - 1, -(2**63), 2**53, 2**53 + 1, 2**24 + 1]


class Program:
    """A random program: predicates over `t` and `u`, then over each other,
    all of integer columns except `s`, and a statement about them. With
    `stored`, some of them are tables of their own (`@Ground`). With
    `recursive`, they start with a recursion; with `fractions`, they compute
    with decimals, and divide."""

    def __init__(self, rng: random.Random, stored: bool = True, recursive: bool = False, fractions: bool = False):
        self.rng, self.fractions = rng, fractions
        self.operators = "+-*//%" if fractions else "+-*+-*%"
        self.columns: dict[str, list[str]] = {}
        shape = rng.random()
        self.axioms = ""
        if recursive:
            rules, statement = self.recursion()
        elif fractions and shape < 0.5:
            rules, statement = self.a_share()
        elif shape < 0.25:
            rules, statement = self.built_on_axioms()
        elif shape < 0.4:
            rules, statement = self.computed()
        elif shape < 0.55:
            rules, statement = self.aggregated()
        elif shape < 0.65:
            rules, statement = self.of_texts()
        else:
            rules = [self.predicate(f"P{i}") for i in range(rng.randint(1, 3))]
            if rng.random() < 0.25:
                rules.append(self.made())
            statement = self.statement()
        if stored and rng.random() < 0.4:
            rules += [f"@Ground({name});" for name in ["T", "U", *self.columns] if rng.random() < 0.4]
        self.source = read(rng, fractions) + "\n".join(rules) + f"\n@Assert({list(self.columns)[-1]}, s: '{statement}');"
        self.source += self.axioms
        if not self.axioms and rng.random() < 0.6:
            self.source += "".join(self.axiom(i) for i in range(rng.randint(1, 2)))

    def recursion(self) -> tuple[list[str], str]:
        """A recursion of one predicate or two, what may read it, and bounds
        that a step keeps, or nearly."""
        rng = self.rng
        names = ["P0", "P1"] if rng.random() < 0.25 else ["P0"]
        self.columns.update({name: ["k", "v"] for name in names})
        bounds = [f"{rng.choice('kv')} {rng.choice(['>', '>=', '<', '<=', '!='])} {rng.randint(-1, 2)}", "k < v", "k <= v", "v > 0", "v >= 0"]
        kept = rng.sample(bounds, rng.randint(1, 2))
        rules = [f"@Recursive(P0, {rng.randint(1, 5)});"]
        for name, other in zip(names, reversed(names)):
            row = rng.choice(["T(a: k, b: v)", "T(a: k, b: v)", "U(a: k, c: v)"])
            first = f"{row}, {', '.join(kept)}"
            value = rng.choice(["v", "w", "w", "v + 1", "v + w", "v - 1", "v * 2", "v * w", "Ifnull(w, v)", "if v > 1 then v else w"])
            if self.fractions:
                value = rng.choice([value, "v - w", "v / 2", "v * 0.5", "v * 1.1", "v / w", "v % 2", "v + w"])
            step = rng.choice([f"{other}(k:, v:), T(a: v, b: w)", f"{other}(k:, v:), U(a: v, c: w)", f"{other}(k:, v:), {other}(k: v, v: w)",
                               f"{other}(k:, v:), w == k"])
            if rng.random() < 0.6:
                step += f", {rng.choice([*kept, 'v < w', 'w > 0', 'v < 3', 'v >= 0'])}"
            if rng.random() < 0.15:
                step += f", ~{rng.choice('TU')}(a: w)"
            if rng.random() < 0.25:
                rules.append(f"{name}(k:, v? {rng.choice(['Min=', 'Max=', '+=', 'Count='])} x) distinct :- {first}, x == v | {step}, x == {value};")
            else:
                # Copies of copies would fill the memory at a few steps.
                distinct = "" if step.count(other) == 1 and rng.random() < 0.25 else " distinct"
                rules += [f"{name}(k:, v:){distinct} :- {first};", f"{name}(k:, v: {value}){distinct} :- {step};"]
        logic = {">=": "≥", "<=": "≤", "!=": "≠"}
        said = [re.sub(">=|<=|!=", lambda m: logic[m[0]], bound) for bound in kept]
        about = {name: f"∀ k v, {name} k v → {' ∧ '.join(said[: rng.randint(1, 2)])}" for name in names}
        self.axioms = "".join(f"\n@Assert({name}, kept_{name}: '{about[name]}');" for name in names if rng.random() < 0.7)
        if rng.random() < 0.4:
            rules.append(self.predicate("P2"))
            return rules, self.statement()
        last = names[-1]
        return rules, rng.choice([
            about[last], about[last], f"∀ k v, {last} k v → {rng.choice(said)}",
            f"∀ k, ¬ {last} k k", f"∀ x y z, {last} x y → {last} y z → {last} x z", f"∀ k v, {last} k v → ∃ b s, T k b s",
            f"∀ k v w, {last} k v → {last} k w → v = w", f"∃ k v, {last} k v", self.statement(),
        ])

    def built_on_axioms(self) -> tuple[list[str], str]:
        """What follows, or nearly, from bounds of the values read."""
        rng = self.rng
        self.columns["P0"] = ["k", "v"]
        bounded = rng.choice("xy")
        operator, bound = rng.choice(["≥", ">", "≤", "<", "≠"]), rng.randint(-1, 2)
        premise = rng.choice(["", "", "x ≠ 1 → ", "x > 0 → "])
        self.axioms = f"\n@Assert(T, first: '∀ x y s, T x y s → {premise}{bounded} {operator} {bound}');"
        if rng.random() < 0.5:
            self.axioms += "\n@Assert(U, second: '" + rng.choice([
                "∀ x y, U x y → x = y", "∀ x y z, U x y → U x z → y = z", "∀ x y, U x y → ∃ z w, T x z w", "∀ x y, U x y → y ≥ 0",
            ]) + "');"
        body = rng.choice(["T(a: x, b: y)", "T(a: x, b: y)", "T(a: x, b: y), U(a: x, c: z)", "U(a: x, c: y)", "T(a: x, b: y), ~U(a: x)"])
        value = rng.choice([*[bounded] * 5, "ToInt64(x)", "Ifnull(y, 1)", "x + y", "-y"])
        aggregate = rng.choice(["", "", "+=", "Max=", "Min=", "Count="])
        if aggregate:
            rule = f"P0(k: x, v? {aggregate} {value}) distinct :- {body};"
        else:
            rule = f"P0(k: x, v: {value}) :- {body};"
        statement = f"∀ x y, P0 x y → {premise}{rng.choice('xyyy')} {operator} {bound + rng.choice([0, 0, 0, -1, 1])}"
        if rng.random() < 0.4:
            statement = rng.choice([
                "∀ x y z, P0 x y → P0 x z → y = z",
                "∀ x y, P0 x y → ∃ z w, T x z w",
                "∀ x y, P0 x y → ∃ z, U x z",
            ])
        return [rule], statement

    def a_share(self) -> tuple[list[str], str]:
        """A calculation of two values within bounds, and bounds of it."""
        rng = self.rng
        bound = lambda: rng.choice(["0", "0", "0", "1", "1", "-1", "0.5", "100"])  # noqa: E731
        up = lambda: rng.choice([">", ">=", ">="])  # noqa: E731
        kept = rng.sample([f"v0 {up()} 0", f"v1 {up()} 0", f"v1 {up()} v0", f"v1 {up()} {bound()}", f"v0 {rng.choice(['<', '<='])} {bound()}", "v0 != v1", "v0 == v1"], rng.randint(1, 3))
        body = ", ".join([rng.choice(["T(a: v0, b: v1)", "T(a: v0, b: v1)", "T(a: v1, b: v0)", "T(a: v0), U(c: v1)", "U(a: v1, c: v0)"]), *kept])
        value = rng.choice(["v0 / v1", "v0 / v1", "v0 * v1", "v0 - v1", "v0 + v1", "v0 % v1", "v0 % 3", "v0 * 0.2", "v0 ^ 2", "v0 ^ 3", "v0 / (v1 * 1.5)", "v0 / (v1 - v0)", "v0 / 3", "v0 / 1.2", "v0 * 1.1", self.number(["v0", "v1"])])
        value = rng.choice([value, value, value, f"({value}) * 100", f"({value}) * v1", f"({value}) + v0", f"1 - {value}", f"({value}) / 7", f"Abs({value})"])
        self.columns["P0"] = ["k", "v"]
        shape = rng.random()
        if shape < 0.3:
            rules = [f"P0(k: {rng.choice(['v0', 'v1'])}, v? {rng.choice(['+=', '+=', 'Max=', 'Min='])} {value}) distinct :- {body};"]
        else:
            rules = [f"P0(k: {rng.choice(['v0', 'v1'])}, v: {value}) :- {body};"]
        if shape > 0.85:
            return rules, f"∀ x y z, P0 x y → P0 x z → y {rng.choice('=≤')} z"
        side = rng.choice(["x", "x", "x", bound(), bound(), bound()])
        if rng.random() < 0.3:  # what it is, or nearly
            return [f"P0(k: v1, v: {value}) :- {body}, v1 == v0;"], f"∀ x y, P0 x y → {rng.choice(['', 'x ≥ 1 → ', 'x ≠ 0 → '])}y {rng.choice('=≤≥<>')} {rng.choice(['0', '1', 'x', 'x + x', 'x * 2', 'x / 3', 'x * 0.2'])}"
        said = f"y {rng.choice(['<', '≤', '≤', '>', '≥', '≥', '≠', '='])} {side}"
        return rules, f"∀ x y, P0 x y → {rng.choice(['', '', 'x ≥ 0 → ', 'x < 1000 → ', 'x ≤ 9007199254740992 → '])}{said}"

    def of_texts(self) -> tuple[list[str], str]:
        """Rows by a text, which a column may hold in several cases."""
        rng = self.rng
        self.columns["P0"] = ["k", "v"]
        text = lambda: '"' + rng.choice(TEXTS) + '"'  # noqa: E731
        body = "T(a:, b:, s:)" + rng.choice(["", ", s is not null", ", s is not null", f", s != {text()}", f", s in [{text()}, {text()}]"])
        rule = rng.choice([
            f"P0(k: s, v: b) :- {body};",
            f"P0(k: s, v? {rng.choice(['Max=', 'Min=', 'Count=', '+='])} b) distinct :- {body};",
            f"P0(k: Ifnull(s, {text()}), v: b) :- {body};",
            f"P0(k: s, v: b) distinct :- {body}, ~(T(s:, b: c), c > 0);",
        ])
        if rng.random() < 0.3:  # the same text, written in a fact and in a condition
            line, (operator, kept) = rng.choice(LINES), rng.choice([("==", "Kept x"), ("!=", "¬ Kept x")])
            rules = [f'P0(k: s, v: b) :- T(a:, b:, s:), s {operator} """{line}""";', f'Kept(k: """{line}""");']
            return rules, f"∀ x y, P0 x y → {kept}"
        return [rule], rng.choice([
            "∀ x y, P0 x y → ∃ z w, T z w x",
            "∀ z w x, T z w x → ∃ y, P0 x y",
            "∀ z w x, T z w x → w > 0 → ∃ y, P0 x y",
            "∀ x y z, P0 x y → P0 x z → y = z",
            f"∀ x y, P0 x y → x ≠ {text()}",
            f"∀ x y, P0 x y → x ∈ {{{text()}, {text()}}}",
        ])

    def made(self) -> str:
        """The last predicate, over other rows than those of T or U."""
        rng = self.rng
        table = rng.choice(list(TABLES))
        fields = ", ".join(f"{c}:" for c in TABLES[table])
        applied = list(self.columns)[-1]
        self.columns["Made"] = self.columns[applied]
        return (
            f"Other({fields}) :- {table.upper()}({fields}), a {rng.choice(['>', '<', '!='])} {rng.randint(-1, 2)};\n"
            f"Made := {applied}({table.upper()}: Other);"
        )

    def axiom(self, i: int) -> str:
        """An assertion about a predicate the last one may read."""
        rng = self.rng
        name = rng.choice(["T", "U", *list(self.columns)[:-1]])
        columns = TABLES.get(name.lower()) or self.columns[name]
        names = ["x", "y", "z"][: len(columns)]
        value = rng.choice(names[: 2])
        conclusion = rng.choice([
            f"{value} {rng.choice(['>', '≥', '<', '≤', '≠'])} {rng.randint(-1, 3)}",
            f"{value} {rng.choice(['>', '≥', '<', '≤', '≠'])} {rng.choice(names[: 2])}",
            f"∃ v, U {value} v",
            f"∃ v w, T {value} v w",
        ])
        return f"\n@Assert({name}, axiom{i}: '∀ {' '.join(names)}, {name} {' '.join(names)} → {conclusion}');"

    def premises(self, value: str) -> str:
        """None, or bounds of a value, small or near the largest integers."""
        bounds = [0, 1, 3, *EDGES]
        return "".join(
            f"{value} {operator} {self.rng.choice(bounds)} → "
            for operator in ("≥", "≤", "<", ">")
            if self.rng.random() < 0.3
        )

    def computed(self) -> tuple[list[str], str]:
        """A value computed from another, and how the two compare."""
        rng = self.rng
        self.columns["P0"] = ["k", "v"]
        body = f"T(a: v0, b: v1), {rng.choice(['v0', 'v1'])} {rng.choice(['>', '<', '>=', '!='])} {rng.randint(-1, 3)}"
        value = rng.choice(["v0", self.number(["v0", "v1"], 2)])
        rule = f"P0(k: v0, v: {value} {rng.choice('+-*')} {rng.randint(0, 2)}) :- {body};"
        return [rule], f"∀ x y, P0 x y → {self.premises('x')}x {rng.choice(['<', '≤', '>', '≥', '≠', '='])} y"

    def aggregated(self) -> tuple[list[str], str]:
        """An aggregate, and how it compares with what it aggregates."""
        rng = self.rng
        body, variables = self.body()
        self.columns.update({"P0": ["k", "v"], "P1": ["k", "v"]})
        value = self.number(variables)
        if rng.random() < 0.5:
            body += f", {value} {rng.choice(['>', '>=', '<', '<='])} 0"
        rules = [
            f"P0(k: {rng.choice(variables)}, v: {value}) :- {body};",
            f"P1(k:, v? {rng.choice(['+=', 'Max=', 'Min=', 'Count='])} v) distinct :- P0(k:, v:);",
        ]
        return rules, f"∀ x y z, P1 x y → P0 x z → {self.premises('z')}y {rng.choice(['<', '≤', '>', '≥', '≠', '='])} z"

    def number(self, variables: list[str], depth: int = 1) -> str:
        rng = self.rng
        kind = rng.random()
        if depth == 0 or kind < 0.55 or not variables:
            literals = ["0.5", "0.1", "1.5", "0", "1", "3"] if self.fractions else [str(rng.randint(-1, 3))]
            return rng.choice(variables) if variables and rng.random() < 0.8 else rng.choice(literals)
        inner = [self.number(variables, depth - 1) for _ in range(2)]
        if kind < 0.75:
            return f"({inner[0]} {rng.choice(self.operators)} {inner[1]})"
        if kind < 0.82:
            return f"ToInt64({inner[0]})"
        if kind < 0.88:
            return f"Ifnull({inner[0]}, {inner[1]})"
        if kind < 0.93:
            return f"Abs({inner[0]})"
        return f"(if {self.comparison(variables)} then {inner[0]} else {inner[1]})"

    def comparison(self, variables: list[str]) -> str:
        rng = self.rng
        if rng.random() < 0.15:
            return f"{rng.choice(variables)} is {rng.choice(['null', 'not null'])}"
        if rng.random() < 0.1:
            return f"{rng.choice(variables)} {rng.choice(['<', '>='])} {rng.choice(['0.5', '1.5'])}"
        operator = rng.choice(["==", "!=", "<", "<=", ">", ">="])
        return f"{self.number(variables)} {operator} {self.number(variables)}"

    def condition(self, variables: list[str]) -> str:
        rng = self.rng
        kind = rng.random()
        if kind < 0.7:
            return self.comparison(variables)
        if kind < 0.8:
            return f"!({self.comparison(variables)})"
        if kind < 0.9:
            return f"({self.comparison(variables)} {rng.choice(['||', '&&'])} {self.comparison(variables)})"
        return f"{rng.choice(variables)} in [{rng.randint(0, 2)}, {rng.choice(['3', 'null'])}]"

    def atom(self, variables: list[str], new: bool) -> str:
        """A predicate or table applied, to new variables or known ones."""
        rng = self.rng
        name = rng.choice(["T", "U", *self.columns])
        columns = TABLES.get(name.lower()) or self.columns[name]
        fields = []
        for column in rng.sample(columns, rng.randint(1, len(columns))):
            if column == "s":
                if new and rng.random() < 0.5:
                    fields.append(f's: {rng.choice([chr(34) + "x" + chr(34), chr(34) + "y" + chr(34)])}')
                continue
            if new and (not variables or rng.random() < 0.6):
                variable = f"v{len(variables)}"
                variables.append(variable)
            elif variables:
                variable = rng.choice(variables)
            else:
                variable = str(rng.randint(0, 2))
            fields.append(f"{column}: {variable}")
        return f"{name}({', '.join(fields)})" if fields else self.atom(variables, new)

    def body(self) -> tuple[str, list[str]]:
        rng = self.rng
        variables: list[str] = []
        parts = [self.atom(variables, True) for _ in range(rng.randint(1, 2))]
        while not variables:
            parts.append(self.atom(variables, True))
        for _ in range(rng.randint(0, 2)):
            parts.append(self.condition(variables))
        if rng.random() < 0.35:
            inner = self.atom(list(variables), False)
            parts.append(f"~{inner}" if rng.random() < 0.6 else f"~({inner}, {self.comparison(variables)})")
        return ", ".join(parts), variables

    def predicate(self, name: str) -> str:
        rng = self.rng
        columns = ["k", "v"][: rng.randint(1, 2)]
        body, variables = self.body()
        if rng.random() < 0.35:
            aggregate = rng.choice(["+=", "Max=", "Min=", "Count="])
            key = [f"k: {self.number(variables, 0)}"] if len(columns) == 2 else []
            head = ", ".join([*key, f"{columns[-1]}? {aggregate} {self.number(variables)}"])
            rules = f"{name}({head}) distinct :- {body};"
        else:
            distinct = rng.random() < 0.3
            several = not distinct and rng.random() < 0.3
            rules = ""
            for _ in range(2 if several else 1):
                head = ", ".join(f"{c}: {self.number(variables)}" for c in columns)
                rules += f"{name}({head}){' distinct' if distinct else ''} :- {body};\n"
                body, variables = self.body()
        self.columns[name] = columns
        return rules

    def statement(self) -> str:
        rng = self.rng
        name = list(self.columns)[-1]
        width = len(self.columns[name])
        names = ["x", "y"][:width]
        premise = f"{name} {' '.join(names)}"
        value = rng.choice(names)
        operator = rng.choice(["=", "≠", "<", "≤", ">", "≥"])
        bound = str(rng.randint(-1, 3))
        kind = rng.random()
        if kind < 0.3:
            return f"∀ {' '.join(names)}, {premise} → {value} {operator} {bound}"
        if kind < 0.4:
            return f"∀ {' '.join(names)}, {premise} → {value} {operator} {bound} → {rng.choice(names)} {rng.choice('<>')} {rng.randint(-1, 3)}"
        if kind < 0.55 and width == 2:
            return f"∀ x y z, {name} x y → {name} x z → y = z"
        if kind < 0.7:
            other = rng.choice(list(self.columns))
            exists = "∃ w, " if len(self.columns[other]) == 2 else ""
            return f"∀ {' '.join(names)}, {premise} → {exists}{other} {value}{' w' if exists else ''}"
        if kind < 0.8:
            return f"∀ {' '.join(names)}, {premise} → {value} = {rng.choice(names)} + {rng.choice(['0', '1'])}"
        if kind < 0.9:
            return f"∃ {' '.join(names)}, {premise}"
        return f"¬ ∃ {' '.join(names)}, {premise} ∧ {value} {operator} {bound}"


def held(assuming: list[str]) -> dict[str, tuple[int, str]]:
    """What each column holds: the group it shares its type with, and what."""
    held = {}
    for group, line in enumerate(assuming):
        if line.endswith("is never null"):  # as declared
            continue
        columns, what = re.fullmatch(r"(.+?) holds? (.+)", line).groups()
        for column in columns.split(" and "):
            held[column] = (group, what)
    return held


def values(rng: random.Random, what: str, engine: str, types: set[str]) -> tuple[str, list]:
    """A type for columns that hold `what`, declared `types`, and values of it."""
    if in_range := re.match(r"floats, each 0 or from 1e-(\d+)", what):
        least, most = 10.0 ** -int(in_range[1]), 10.0 ** int(in_range[1])
        return "DOUBLE", [0.5, 1.0, 1.5, 0.1, 0.2, 0.3, -0.0, 0.0, 2.0, 3.0, -1.0, 2.0**53, 2.0**53 + 2, 1 - 2.0**-53, least, -least, most, -most, None]
    if len(types) == 1 and (decimal := re.fullmatch(r"Decimal\((\d+), (\d+)\)", *types)) and what != "64-bit integers":
        digits, places = map(int, decimal.groups())
        # A float tells no more apart.
        whole = digits - places if engine != "sqlite" else min(digits - places, 15 - places)
        unit, most = Decimal(1).scaleb(-places), Decimal(10) ** whole
        near = [0, 0, unit, -unit, 1, -1, 1 + unit, 1 - unit, "0.1", "0.2", "0.3", "0.5", "1.5", 2, 3, 7, most - unit, most - 2 * unit, unit - most, None]
        return f"DECIMAL({digits}, {places})", [None if x is None else f"{Decimal(x):.{places}f}" for x in near]
    if types == {"Int"} and not what.startswith("text"):
        what = "64-bit integers"
    elif types == {"Float"} and what != "64-bit integers" and "no floats" not in what and not what.startswith("text"):
        nan = [] if engine in ("sqlite", "mysql") else ["NaN", "NaN"]
        return "DOUBLE", [0.5, 1.0, 1.5, -0.0, 0.0, 2.0, 3.0, 1e300, None, *nan]
    elif types:
        raise NoSuchDatabase
    if what.startswith("64-bit integers") and rng.random() < 0.25:
        return "BIGINT", [0, 1, -1, None, *EDGES]
    integers = (rng.choice(["BIGINT", "BIGINT", "INTEGER"]), [0, 1, 1, 2, 3, -1, None, None, *rng.sample(EDGES, rng.choice([0, 0, 1]))])
    decimals = ("DOUBLE", [0.5, 1.0, 1.5, -0.0, 0.0, 2.0, 1e300, None] + (["NaN"] if engine in ("duckdb", "psql", "databricks") else []))
    floats = ("REAL", [0.5, 1.0, 1.5, 0.1, 2.0, 2.0**24, None])
    exact = ("DECIMAL(18, 2)", [0.5, 1, 1.25, 2, 3, None])
    # Only a type said to be without a collation is.
    collation = " COLLATE NOCASE" if engine in ENGINES and what in ("anything", "any text") and rng.random() < 0.5 else ""
    texts = (f"VARCHAR{collation}", [*TEXTS, *TEXTS, *LINES, "Y", "", "1", None, None])
    if what.startswith("64-bit integers"):
        return integers
    if what.startswith("numbers") and "no floats" in what:
        return rng.choice([integers, exact])
    if what.startswith("numbers"):
        return rng.choice([integers, decimals, floats, exact])
    if what.startswith(("text", "any text")):
        return texts
    if "no floats" in what:
        return rng.choice([integers, exact, texts, texts])
    return rng.choice([integers, decimals, floats, exact, texts, texts])


def database(rng: random.Random, session, engine: str, assuming: list[str], declared: dict[str, str]) -> None:
    holding = held(assuming)
    groups: dict = {}
    grouped: dict = {}
    for name, type_ in declared.items():
        grouped.setdefault(holding.get(name, (name,))[0], set()).add(re.sub(r"^Required\((.*)\)$", r"\1", type_))
    for table, columns in TABLES.items():
        types = []
        for column in columns:
            name = f"{table}.{column}"
            group, what = holding.get(name, (name, "any text" if column == "s" else "anything"))
            types.append(groups.setdefault(group, None) or values(rng, what, engine, grouped.get(group, set())))
            groups[group] = types[-1]
        required = [declared.get(f"{table}.{c}", "").startswith("Required") for c in columns]
        types = [(type_, [x for x in v if x is not None] if r else v) for (type_, v), r in zip(types, required)]
        rows = [tuple(rng.choice(v) for _, v in types) for _ in range(rng.choice([0, 1, 1, 2, 3, 5]))]
        rows += rng.sample(rows, rng.randint(0, len(rows)))  # duplicates
        if isinstance(session, Server):
            session.fill(table, columns, [type_ for type_, _ in types], rows)
            continue
        conn = session.conn
        conn.execute(f"DROP TABLE IF EXISTS {table}")
        conn.execute(f"CREATE TABLE {table} ({', '.join(f'{c} {t}' for c, (t, _) in zip(columns, types))})")
        for row in rows:
            try:
                conn.execute(f"INSERT INTO {table} VALUES ({', '.join('?' * len(row))})", row)
            except Exception:  # noqa: BLE001 — an INTEGER too large: not a row of this table
                pass


#: What each server calls the types of `values`, when not by their names.
SERVER_TYPES = {
    "psql": {"DOUBLE": "DOUBLE PRECISION"},
    "mysql": {"BIGINT": "SIGNED", "INTEGER": "SIGNED", "REAL": "FLOAT", "VARCHAR": "CHAR"},
    "clickhouse": {
        "BIGINT": "Nullable(Int64)", "INTEGER": "Nullable(Int32)", "DOUBLE": "Nullable(Float64)", "REAL": "Nullable(Float32)",
        "DECIMAL(18, 2)": "Nullable(Decimal(18, 2))", "VARCHAR": "Nullable(String)",
    },
    "databricks": {"VARCHAR": "STRING"},
    "bigquery": {
        "BIGINT": "INT64", "INTEGER": "INT64", "DOUBLE": "FLOAT64", "REAL": "FLOAT64", "DECIMAL(18, 2)": "NUMERIC(18, 2)",
        "VARCHAR": "STRING",
    },
}  # fmt: skip


class Server:
    """A server's session, whose random tables are written into each query: no
    table is created for each of thousands of databases. What an emulator
    answers is for `judge`, if any, to confirm."""

    def __init__(self, engine: str, session, judge=None):
        self.engine, self.session, self.judge, self.tables = engine, session, judge, ""

    def cell(self, value, type_: str) -> str:
        type_ = SERVER_TYPES.get(self.engine, {}).get(type_, type_)
        if type_.startswith("DECIMAL"):
            type_ = {"clickhouse": f"Nullable({type_})", "bigquery": type_.replace("DECIMAL", "NUMERIC")}.get(self.engine, type_)
        text = "NULL" if value is None else f"'{value}'" if isinstance(value, str) else repr(value)
        if value == -(2**63):  # Presto reads the digits first, without the sign
            text = f"'{value}'"
        return f"CAST({text} AS {type_})"

    def fill(self, table: str, columns: list[str], types: list[str], rows: list[tuple]) -> None:
        if table == list(TABLES)[0]:
            self.tables = ""
        # An INTEGER too large is not a row of this table.
        rows = [r for r in rows if not any(t == "INTEGER" and v is not None and abs(v) >= 2**31 for v, t in zip(r, types))]
        none = "" if rows else " WHERE 1 = 0"
        rows = [[self.cell(v, t) for v, t in zip(row, types)] for row in rows or [[None] * len(columns)]]
        if self.engine in ("trino", "presto"):  # a union of constants takes them minutes to plan
            cells = ", ".join("(" + ", ".join(row) + ")" for row in rows)
            values = f"(VALUES {cells}) AS filled ({', '.join(columns)})"
        else:
            selects = ["SELECT " + ", ".join(f"{cell} AS {c}" for cell, c in zip(row, columns)) for row in rows]
            values = f"({' UNION ALL '.join(selects)}) AS filled"
        self.tables += f"{table} AS (SELECT * FROM {values}{none}), "

    def confirmed(self, sql: str) -> bool:
        """Whether a counterexample is one on the engine itself."""
        return self.judge is None or bool(answer(Server(self.engine, self.judge).reading(self.tables), sql))

    def reading(self, tables: str) -> Server:
        self.tables = tables
        return self

    def run(self, script: str):
        """Each query of the script reads the tables: those that store a
        predicate used several times too."""
        statements = []
        for statement in script.split(";"):
            statement = "\n".join(line for line in statement.split("\n") if not line.startswith("--")).strip()
            query = re.match(r"(CREATE\b.*?\bAS\s+)?(WITH\s+|(?=SELECT\b))", statement, re.S | re.I)
            if query:
                with_ = self.tables if query[2] else self.tables[:-2] + " "
                statement = f"{query[1] or ''}WITH {with_}{statement[query.end():]}"
            if statement:
                statements.append(statement)
        return self.session.run(";\n".join(statements))


#: What stops a query over the largest integers, or `ToInt64` of a text: it has no answer then.
STOPPED = re.compile(r"overflow|out of range|Could not convert|Failed to cast decimal value|^ToInt64: |No function matches the given name and argument types 'round\(VARCHAR", re.I)


def answer(session, sql: str) -> list[tuple] | None:
    """The rows of a query, or none when a value it computes has no place."""
    if isinstance(session, SqliteSession):  # each script that stores a predicate attaches this one
        session.conn.commit()
        if "synalog_home" in [name for _, name, _ in session.conn.execute("PRAGMA database_list")]:
            session.conn.execute("DETACH DATABASE synalog_home")
    try:
        return session.run(sql)[1]
    except Exception as e:  # noqa: BLE001 — each driver has its own
        # Each server has its own words too.
        if isinstance(session, Server) or STOPPED.search(str(e)):
            return None
        raise


def counterexample(source: str, engine: str, session, assuming: list[str], rng: random.Random, databases: int, given=()):
    """A database, of those the proof speaks of, that violates the statement:
    only those where the axioms `given` hold are."""
    predicate = re.search(r"@Assert\((\w+)", source).group(1)
    sql = synalog.counterexamples(source, predicate, "s", engine=engine)
    axioms = [synalog.counterexamples(source, *axiom.split("."), engine=engine) for axiom in given]
    ran = 0
    # An axiom holds on few random databases.
    for _ in range(databases * 10 if axioms else databases):
        if ran == databases:
            break
        try:
            database(rng, session, engine, assuming, declared(source))
        except NoSuchDatabase:
            break
        if any(answer(session, axiom) != [] for axiom in axioms):
            continue
        rows = answer(session, sql)
        if rows is None:
            continue
        ran += 1
        if rows:
            if isinstance(session, Server):
                if not session.confirmed(sql):
                    continue
                return ran, (rows, session.tables)
            tables = {t: session.conn.execute(f"SELECT * FROM {t}").fetchall() for t in TABLES}
            return ran, (rows, tables)
    return ran, None


def try_programs(seed: int, programs: int, databases: int, sessions: dict | None = None, **kind) -> dict:
    """Prove random programs, and look for counterexamples of each."""
    rng = random.Random(seed)
    count = dict.fromkeys(["programs", "invalid", "proved", "violated", "undecided", "refused", "stored", "made", "runs of proved", "from axioms", "runs of those"], 0)
    # A server's tables are written into each query (`Server`): it stores none.
    stored = sessions is None
    sessions = sessions or {engine: open_session() for engine, open_session in ENGINES.items()}
    while count["programs"] < programs:
        source = Program(rng, stored, **kind).source
        try:
            if synalog.check(source, assertions=False)[0]:
                raise ValueError
        except ValueError:
            count["invalid"] += 1
            continue
        count["programs"] += 1
        count["stored"] += "@Ground(" in source
        count["made"] += "Made := " in source
        for engine, session in sessions.items():
            predicate = re.search(r"@Assert\((\w+)", source).group(1)
            proof = synalog.prove(source, predicate, "s", engine=engine, seconds=2.0)
            if proof["proved"]:
                count["proved"] += 1
                given = proof["given"]
                ran, found = counterexample(source, engine, session, proof["assuming"], rng, databases, given)
                count["runs of proved"] += ran
                if given:
                    count["from axioms"] += 1
                    count["runs of those"] += ran
                assert not found, f"proved, and violated on {engine}: {source}\ngiven {given}, assuming {proof['assuming']}\n{found}"
            elif "allow a counterexample" in proof["detail"]:
                fractions = {c for c, type_ in declared(source).items() if "Decimal" in type_}
                floats = {c for c, type_ in declared(source).items() if "Float" in type_}
                holds = lambda c: "text without a collation" if c == "t.s" else "numbers" if c in floats or c in fractions else "64-bit integers"  # noqa: E731
                ints = [f"{t}.{c} holds {holds(f'{t}.{c}')}" for t, cs in TABLES.items() for c in cs]
                _, found = counterexample(source, engine, session, ints, rng, databases)
                count["violated" if found else "undecided"] += 1
            else:
                count["refused"] += 1
    return count


def test_nothing_proved_is_ever_violated():
    programs = int(os.environ.get("SYNALOG_PROOF_PROGRAMS", 100))
    count = try_programs(seed=int(os.environ.get("SYNALOG_PROOF_SEED", 0)), programs=programs, databases=30)
    print(count)
    # The oracle says something only if some are proved, and some violated.
    assert count["proved"] > programs / 10 and count["violated"] > programs / 10, count
    assert count["from axioms"] and count["runs of those"] and count["stored"] and count["made"], count


def test_nothing_proved_of_a_recursion_is_ever_violated():
    programs = int(os.environ.get("SYNALOG_PROOF_PROGRAMS", 100))
    count = try_programs(int(os.environ.get("SYNALOG_PROOF_SEED", 0)), programs, databases=30, recursive=True)
    print(count)
    assert count["proved"] > programs / 10 and count["violated"] > programs / 10, count


def test_nothing_proved_of_decimals_and_quotients_is_ever_violated():
    programs = int(os.environ.get("SYNALOG_PROOF_PROGRAMS", 100))
    count = try_programs(int(os.environ.get("SYNALOG_PROOF_SEED", 0)), programs, databases=30, fractions=True)
    print(count)
    assert count["proved"] > programs / 10 and count["violated"] > programs / 10, count


def test_nothing_proved_of_a_recursion_of_fractions_is_ever_violated():
    programs = int(os.environ.get("SYNALOG_PROOF_PROGRAMS", 100))
    count = try_programs(int(os.environ.get("SYNALOG_PROOF_SEED", 0)), programs, databases=30, recursive=True, fractions=True)
    print(count)
    assert count["proved"] > programs / 10 and count["violated"] > programs / 10, count


@pytest.mark.parametrize("engine", ENGINES)
@pytest.mark.parametrize("value, taken", [(1.5, True), (0.0, True), (None, True), (-3.0, True), (float("inf"), False), (1e-200, False), (-1e200, False)])
def test_a_proof_takes_the_floats_of_a_range(engine, value, taken):
    """Past it, a share of two floats may be infinite."""
    source = "T(f:, g:) :- t(f:, g:), f ~ Float, g ~ Float;\nP(x: f / g) :- T(f:, g:), f > 0, g >= f;\n@Assert(P, s: '∀ x, P x → x ≤ 1');"
    proof = synalog.prove(source, "P", "s", engine=engine)
    assert proof["proved"], proof
    with ENGINES[engine]() as session:
        session.conn.execute("CREATE TABLE t (f DOUBLE, g DOUBLE)")
        session.conn.execute("INSERT INTO t VALUES (?, 1.0)", (value,))
        refuted = refuted_types(proof, session)[0]
    assert (refuted is None) is taken, refuted


def test_a_nan_is_out_of_the_range_of_a_proof():
    source = "T(f:) :- t(f:), f ~ Float;\nP(x: f * 2) :- T(f:), f > 0;\n@Assert(P, s: '∀ x, P x → x ≥ 0');"
    proof = synalog.prove(source, "P", "s", engine="duckdb")
    with ENGINES["duckdb"]() as session:
        session.conn.execute("CREATE TABLE t (f DOUBLE)")
        session.conn.execute("INSERT INTO t VALUES ('NaN')")
        assert proof["proved"] and "the data has others" in refuted_types(proof, session)[0]


@pytest.mark.parametrize("value, taken", [(3, True), (2**53, True), (2**53 + 1, False)])
def test_sqlite_decimals_past_what_a_float_holds_are_not_taken(value, taken):
    source = "T(a:) :- t(a:), a ~ Decimal(18, 0);\nP(x: a * 1) :- T(a:), a >= 0;\n@Assert(P, s: '∀ x, P x → x ≥ 0');"
    proof = synalog.prove(source, "P", "s", engine="sqlite")
    with ENGINES["sqlite"]() as session:
        session.conn.execute("CREATE TABLE t (a DECIMAL(18, 0))")
        session.conn.execute("INSERT INTO t VALUES (?)", (value,))
        refuted = refuted_types(proof, session)[0]
    assert proof["proved"] and (refuted is None) is taken, refuted


@pytest.mark.parametrize("type_, taken", [("DECIMAL(12, 2)", True), ("DECIMAL(38, 20)", False), ("DOUBLE", True)])
def test_decimals_that_a_comparison_rounds_are_not_taken(type_, taken):
    """As doubles, 1.50000000000000000001 and 1.5 are one number."""
    source = "T(x:, y:) :- t(x:, y:);\nP(x:) :- T(x:, y:), x < y, y <= 1.5, x >= 1.5;\n@Assert(P, s: '∀ x, P x → False');"
    proof = synalog.prove(source, "P", "s", engine="duckdb")
    assert proof["proved"]
    with DuckDbSession() as session:
        session.conn.execute(f"CREATE TABLE t (x {type_}, y {type_})")
        session.conn.execute(f"INSERT INTO t VALUES ('1.5'::{type_}, '1.50000000000000000001'::{type_})")
        _, violated = session.run(synalog.counterexamples(source, "P", "s", engine="duckdb"))
        assert bool(violated) != taken
        assert (refuted_types(proof, session)[0] is None) == taken
