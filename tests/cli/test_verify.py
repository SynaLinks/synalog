"""`synalog.verify`: a result per assertion, on the caller's session or its own."""

from __future__ import annotations

import sqlite3
from concurrent.futures import ThreadPoolExecutor

import duckdb
import pytest

import synalog
from synalog import verifying
from synalog.column_types import compare
from synalog.discover import discover
from synalog.runners import DuckDbSession, Session, SqliteSession, session as open_session, sqlite_semantics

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


class Tables(Host):
    """A host's session on tables of its own."""

    def __init__(self, *statements: str):
        self.db = duckdb.connect()
        for statement in statements:
            self.db.execute(statement)


class Lite(SqliteSession):
    def __init__(self, *statements: str):
        super().__init__()
        self.ran = []
        for statement in statements:
            self.conn.execute(statement)

    def execute(self, statement):
        self.ran.append(statement)
        return super().execute(statement)


def test_a_table_that_cannot_be_read_leaves_the_others_their_result():
    source = """Orders(id:) :- orders(id:), id ~ Required(Int);
Fine(x: 1);
@Assert(Orders, positive: "∀ i, Orders i → i > 0");
@Assert(Fine, positive: "∀ x, Fine x → x > 0");
"""
    s = Tables("CREATE TABLE base (id BIGINT)", "CREATE VIEW orders AS SELECT * FROM base", "DROP TABLE base")
    found = synalog.verify(source, open_session=s)
    assert len(found["types"]["unknown"]) == 1 and "the table 'orders' cannot be read" in found["types"]["unknown"][0]
    assert {label: a["status"] for label, a in by_name(found).items()} == {"Orders.positive": "error", "Fine.positive": "holds"}


@pytest.mark.parametrize("name", ["orders", "Order Items"])
def test_a_table_in_backticks_is_read_as_any_other(name):
    program = """T(u:, s:) :- `{}`(u:, s:);
P(d: u - 5, n: ToInt64(s)) :- T(u:, s:);
Q(u:) :- T(u:), u > 1;
@Assert(P, less: "∀ d n, P d n → d < n");
@Assert(Q, positive: "∀ u, Q u → u > 0");
""".format(name)
    s = Tables(f'CREATE TABLE "{name}" AS SELECT 3::UTINYINT AS u, \'1.5\' AS s')
    results = by_name(synalog.verify(program, open_session=s))
    assert {label: a["status"] for label, a in results.items()} == {"P.less": "holds", "Q.positive": "proved"}, results


def test_one_table_name_in_two_schemas():
    # A table named without a schema is that of `main`.
    s = Tables("CREATE TABLE orders (id BIGINT, amount BIGINT)", "CREATE SCHEMA old", "CREATE TABLE old.orders (id VARCHAR)")
    assert synalog.verify(PROGRAM, open_session=s)["types"] == {"matching": 2, "wrong": [], "unknown": []}
    [wrong] = synalog.verify("O(amount:) :- orders(amount:), amount ~ Str;", open_session=s)["types"]["wrong"]
    assert "the database has BIGINT" in wrong
    named = "O(id:) :- old.orders(id:), id ~ Str;\n@Assert(O, any: '∀ i, O i → i = i');"
    assert synalog.verify(named, open_session=s)["types"]["matching"] == 1


def test_the_schema_of_a_server_s_session_is_asked_when_it_matters():
    class Server(Session):
        engine = "psql"
        asked: list = []

        def run(self, script):
            self.asked.append(script)
            if "current_schema" in script:
                return ["s"], [("shop",)]
            if "information_schema.columns" in script:
                return [], [("old", "orders", "id", "text", "YES"), ("shop", "orders", "id", "bigint", "YES")]
            return [], []

    assert compare("O(id:) :- orders(id:), id ~ Int;", "psql", Server()) == (1, [], [])
    assert len([sql for sql in Server.asked if "current_schema" in sql]) == 1


def test_sqlite_views_are_read_and_unrelated_tables_are_not():
    source = PROGRAM.replace("orders(", "recent(")
    s = Lite(
        "CREATE TABLE orders (id, amount)", "INSERT INTO orders VALUES (1, 7)", "CREATE VIEW recent AS SELECT * FROM orders",
        "CREATE TABLE huge (x)", "CREATE VIEW broken AS SELECT * FROM missing",
    )  # fmt: skip
    found = synalog.verify(source, open_session=s)
    assert found["types"] == {"matching": 2, "wrong": [], "unknown": []}
    assert by_name(found)["Paid.positive"]["status"] == "proved"
    assert [sql for sql in s.ran if "recent" in sql] and not [sql for sql in s.ran if "huge" in sql]
    # Discovery reads them all, but a view that reads nothing.
    text = discover("sqlite", fetch=lambda sql: s.run(sql)[1])
    assert "Recent(id:, amount:) :- recent(id:, amount:),\n  id ~ Int, amount ~ Int;" in text and "Huge(" in text
    assert "broken" not in text.lower()


class MyDuckDb(DuckDbSession):
    """The sessions of docs/python-api.md, on a connection of the caller's."""

    def __init__(self, connection):
        self.conn = connection


class MySqlite(SqliteSession):
    def __init__(self, connection):
        self.conn = connection
        self.why = sqlite_semantics(connection)


CLINGO = """@ConstrainedSearch(W, models_limit: 10);
I(x: "a"); I(x: "b"); Pick(x:) couldbe :- I(x:);
W() = Clingo(["I", "Pick"], []);
Q(p:, n? Count= model_id) distinct :- ExtractClingoCall(p, predicate: "Pick", model_id:) == W();
@Assert(Q, twice: "∀ p n, Q p n → n = 2");
"""
CONCAT = """T(k:, l:) :- t(k:, l:);
L(k:, l? ++= [l]) distinct :- T(k:, l:);
@Assert(L, keys: "∀ k l, L k l → k > 0");
"""


def test_a_connection_of_the_caller_has_what_a_program_calls():
    tables = "CREATE TABLE t (k BIGINT, l VARCHAR); INSERT INTO t VALUES (1, 'x'), (1, 'y')"
    host = Tables(*tables.split(";"))
    assert by_name(synalog.verify(CONCAT, open_session=host))["L.keys"]["status"] == "holds"
    refused = by_name(synalog.verify(CLINGO, open_session=host))["Q.twice"]
    assert refused["status"] == "error" and "make it a synalog.runners.DuckDbSession" in refused["detail"]
    duck, lite = duckdb.connect(), sqlite3.connect(":memory:")
    duck.execute(tables)
    lite.executescript(tables)
    number = "T(l:) :- t(l:);\nN(n: ToInt64(Substr(l, 2, 1) ++ \"1\")) :- T(l:);\n@Assert(N, one: \"∀ n, N n → n = 1\");\n"
    for s in (MyDuckDb(duck), MySqlite(lite)):
        for source, label in ((CONCAT, "L.keys"), (CLINGO, "Q.twice"), (number, "N.one")):
            assert by_name(synalog.verify(source, open_session=s))[label]["status"] == "holds", (s, label)
        assert s.conn.execute("SELECT COUNT(*) FROM t").fetchone() == (2,)  # left open


def test_files_to_load_are_not_for_the_callers_session():
    with pytest.raises(ValueError, match="load them as tables of open_session yourself"):
        synalog.verify(PROGRAM, open_session=Host(1), loads=[("orders", "orders.csv")])


def test_threads_verify_at_once_each_on_its_session():
    def verified(i: int) -> list[str]:
        return [a["status"] for a in synalog.verify(PROGRAM, open_session=Host(7, i % 2 * 2 - 1))["assertions"]]

    with ThreadPoolExecutor(8) as threads:
        found = list(threads.map(verified, range(80)))
    assert found[0] == ["violated"] * 3 and found[1] == ["holds", "proved", "violated"]
    assert found == found[:2] * 40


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
    # Whether two unions of a null are equal depends on DuckDB's version.
    ("UNION(n INT, s VARCHAR)", ("violated", "holds")), ("INT[]", "holds"),
])
def test_only_types_that_compare_as_they_are_are_proved(type_, status):
    source = "T(x:) :- t(x:);\nP(x:) :- T(x:), x is not null;\n@Assert(P, same: '∀ x, P x → ∃ y, P y ∧ y = x');"
    value = "union_value(n := NULL::INT)" if "UNION" in type_ else "NULL"
    (found,) = on("duckdb", f"CREATE TABLE t (x {type_}); INSERT INTO t VALUES ({value})", source)
    assert found["status"] in ((status,) if isinstance(status, str) else status), found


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


@pytest.mark.parametrize("engine", ["duckdb", "sqlite"])
def test_two_assertions_read_a_stored_predicate(engine):
    source = """T(x:) :- t(x:);
@Ground(P);
P(x:, n? += 1) distinct :- T(x:);
@Assert(P, one: "∀ x n, P x n → x * n < 5", two: "∀ x n, P x n → x + n < 5", never: "∀ x n, P x n → x > 1");"""
    found = on(engine, "CREATE TABLE t AS SELECT 1 AS x UNION ALL SELECT 2", source)
    assert [a["status"] for a in found] == ["holds", "holds", "violated"], found
