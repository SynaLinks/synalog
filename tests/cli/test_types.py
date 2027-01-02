# License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

"""Declared types: `amount ~ Int` on a table's columns, `x ~ Num` anywhere.

Run with: python -m pytest tests/cli/test_types.py
"""

from __future__ import annotations

import pytest
from click.testing import CliRunner

import synalog
from synalog.cli import main
from synalog.column_types import _fits, compare
from synalog.discover import declared_type, predicates

ORDERS = "Orders(id:, amount:, name:, at:) :- shop.orders(id:, amount:, name:, at:){types};\n"
TYPES = ", id ~ Required(Int), amount ~ Decimal(12, 2), name ~ Str, at ~ Time"
RULES = """
Large(id:, amount:) :- Orders(id:, amount:), amount > 10.5, id != 3;
Total(name:, total? += amount) distinct :- Orders(name:, amount:);
Late(id:) :- Orders(id:, at:), at > "2024-01-01", ~Large(id:);
Rate(id:, rate: amount / id) :- Orders(id:, amount:);
"""


@pytest.mark.parametrize("engine", synalog.SUPPORTED_ENGINES)
@pytest.mark.parametrize("predicate", ["Orders", "Large", "Total", "Late", "Rate"])
def test_types_do_not_change_the_query(engine, predicate):
    typed, plain = (ORDERS.format(types=types) + RULES for types in (TYPES, ""))
    assert synalog.check(typed, assertions=False) == ([], [])
    typed, plain = (synalog.compile(source, predicate, engine=engine) for source in (typed, plain))
    if (predicate, engine) == ("Total", "clickhouse"):  # its sums of decimals wrap around, without an error
        assert "decimal overflow" in typed and "decimal overflow" not in plain
        return
    if (predicate, engine) == ("Total", "sqlite"):  # it computes decimals in floats, whole ones too
        typed = typed.replace("CAST(shop_orders.amount AS REAL)", "shop_orders.amount")
    assert typed == plain


def test_postgresql_casts_a_combine_to_the_declared_type():
    rule = "P(id:, names:) :- Orders(id:), names == (combine List= n :- Orders(id:, name: n));"
    typed, plain = (synalog.compile(ORDERS.format(types=types) + rule, "P", engine="psql") for types in (TYPES, ""))
    assert "AS text[])" in typed and "AS text[])" not in plain


@pytest.mark.parametrize("engine", synalog.SUPPORTED_ENGINES)
@pytest.mark.parametrize(
    "rule, words",
    [
        ("P(x: name + 1) :- Orders(name:);", "column 'name' of 'Orders' (string)"),
        ("P(x: Upper(id)) :- Orders(id:);", "column 'id' of 'Orders' (number)"),
        ("P(id:) :- Orders(id:, name:), name == id;", "string"),
    ],
)
def test_a_column_is_used_as_its_type(engine, rule, words):
    synalog.compile(ORDERS.format(types="") + rule, "P", engine=engine)
    with pytest.raises(ValueError, match="Type mismatch") as refused:
        synalog.compile(ORDERS.format(types=TYPES) + rule, "P", engine=engine)
    assert words in str(refused.value)


def test_numbers_of_any_type_are_compared():
    source = "T(a:, b:, c:) :- t(a:, b:, c:), a ~ Int, b ~ Decimal(5, 1), c ~ Float;\nP(a:) :- T(a:, b:, c:), a == b, b < c, a + c > 0.5;"
    assert "WHERE" in synalog.compile(source, "P")


def test_the_types_of_logica():
    # A type found nowhere else: that of an empty list (Logica's own example).
    source = "T(t:) :- t ~ [{f: Num}], t == [];\nP(x: r.f + 1) :- T(t:), r in t;"
    assert synalog.check(source, assertions=False)[0] == []
    synalog.compile(source, "P")
    with pytest.raises(ValueError, match="Type mismatch"):
        synalog.compile(source.replace("Num", "Str"), "P")
    # In each branch, and in a subquery.
    source = "T(x: 1);\nP(x:) :- (T(x:), x ~ Num | T(x:), x > 0), ~(T(x: y), y ~ Num, y > x);"
    assert synalog.check(source, assertions=False)[0] == []
    synalog.compile(source, "P")


@pytest.mark.parametrize(
    "written, words",
    [
        ("Integer", "Did you mean 'Int'?"),
        ("String", "Did you mean 'Str'?"),
        ("Money", "The types are Num, Str, Bool"),
        ("Decimal", "'Decimal(12, 2)' goes up to 9999999999.99"),
        ("Decimal(2, 12)", "'Decimal(12, 2)' goes up to 9999999999.99"),
        ("[Strng]", "'Strng' is not a type"),
    ],
)
def test_a_name_that_is_no_type_is_refused(written, words):
    with pytest.raises(ValueError) as refused:
        synalog.parse(f"T(x:) :- t(x:), x ~ {written};")
    assert words in str(refused.value)


def test_a_negation_is_still_one():
    source = "A(x: 1);\nB(x: 1);\nP(x:) :- A(x:), ~B(x:);"
    assert "IS NULL" in synalog.compile(source, "P") or "NOT" in synalog.compile(source, "P")


# --- Against the database --------------------------------------------------

CSV = "id,amount,name,at\n1,2.50,ann,2024-01-01\n2,3.25,bob,2024-01-02\n"


def verified(tmp_path, types: str, *options: str, csv: str = CSV):
    path = tmp_path / "orders.csv"
    path.write_text(csv)
    source = ORDERS.replace("shop.orders", "orders").format(types=types) + "Ids(id:) :- Orders(id:);\nOne(x: 1);"
    return CliRunner().invoke(main, ["-c", source, *options, "verify", "--load", f"orders={path}"])


@pytest.mark.parametrize("engine", ["duckdb", "sqlite"])
def test_verify_compares_the_types_with_the_tables(engine, tmp_path):
    right = verified(tmp_path, ", id ~ Required(Int), amount ~ Float, name ~ Str, at ~ Time", "--engine", engine)
    assert (right.exit_code, right.output) == (0, "✓ 4 declared types match the database\n")
    wrong = verified(tmp_path, ", id ~ Str, amount ~ Int, name ~ Num", "--engine", engine)
    assert wrong.exit_code == 1 and wrong.output.count("✗") == 3, wrong.output
    assert "✗ Orders.amount is declared Int, and the database has " in wrong.output
    assert "declare it Float, or change the column" in wrong.output
    missing = verified(tmp_path, ", amount ~ Float", "--engine", engine, csv=CSV.replace("amount", "total"))
    assert missing.exit_code == 1 and "table 'orders' has no column 'amount'" in missing.output


@pytest.mark.parametrize("engine", ["duckdb", "sqlite"])
def test_a_required_column_has_no_null(engine, tmp_path):
    result = verified(tmp_path, ", id ~ Required(Int)", "--engine", engine, csv=CSV + ",1.5,eve,2024-01-03\n")
    assert result.exit_code == 1
    assert "✗ Orders.id is declared Required, and has nulls: declare it Int, or remove them" in result.output


def test_verify_compares_the_types_of_what_it_is_asked(tmp_path):
    source = "T(x:) :- t(x:), x ~ Str;\nP(x:) :- T(x:);\nQ(x: 1);\n@Assert(P, a: \"∀ x, P x → x = x\");\n@Assert(Q, a: \"∀ x, Q x → x = 1\");"
    (tmp_path / "t.csv").write_text("x\n1\n")
    codes = [
        CliRunner().invoke(main, ["-c", source, "verify", name, "--load", f"t={tmp_path / 't.csv'}"]).exit_code for name in "PQ"
    ]
    assert codes == [1, 0]


def test_what_sqlite_cannot_tell_is_said(tmp_path):
    result = verified(tmp_path, ", amount ~ Decimal(12, 2)", "--engine", "sqlite")
    assert (result.exit_code, result.output) == (0, "✓ 1 declared type matches the database\n")
    for amount in ("2.505", "12345678901.5"):
        result = verified(tmp_path, ", amount ~ Decimal(12, 2)", "--engine", "sqlite", csv=CSV.replace("2.50", amount))
        assert result.exit_code == 0 and "- Orders.amount ~ Decimal(12, 2) is not compared: the column holds a number with more digits" in result.output


@pytest.mark.parametrize(
    "stored, declared",
    [
        ("BIGINT", "Int"), ("bigint unsigned", "Int"), ("UInt64", "Int"), ("Array(Tuple(\n    a UInt64,\n    b String))", "[{a: Int, b: Str}]"), ("tinyint(1)", None), ("tinyint(4)", "Int"), ("HUGEINT", "Num"),
        ("numeric", "Num"), ("numeric(12,2)", "Decimal(12, 2)"), ("DECIMAL(10)", "Decimal(10, 0)"), ("numeric(2,5)", "Num"),
        ("double precision", "Float"), ("Float64", "Float"), ("character varying", "Str"), ("LowCardinality(String)", "Str"),
        ("Nullable(Decimal(9, 3))", "Decimal(9, 3)"), ("timestamp(6) with time zone", "Time"), ("DateTime64(3)", "Time"),
        ("boolean", "Bool"), ("ARRAY<STRING>", "[Str]"), ("array(bigint)", "[Int]"), ("Array(Nullable(String))", "[Str]"),
        ("_int4", "[Int]"), ("VARCHAR[]", "[Str]"), ("json", None), ("uuid", None), ("STRUCT<a INT64>", "{a: Int}"),
        ("row(a bigint)", "{a: Int}"), ("array(row(a bigint))", "[{a: Int}]"), ("__int4", "[[Int]]"),
        ('STRUCT(userId BIGINT, "b" DECIMAL(12,2), c VARCHAR[])[]', "[{userid: Int, b: Decimal(12, 2), c: [Str]}]"),
        ("struct<a:bigint,b:struct<c:string COMMENT 'x, y'>>", "{a: Int, b: {c: Str}}"),
        ("Tuple(a Int64, `b` Nullable(Float64))", "{a: Int, b: Float}"), ("Tuple(Int64, String)", "{...}"),
        ("row(a bigint, b json)", "{a: Int, ...}"), ('STRUCT("a b" BIGINT, c INT)', "{c: Int, ...}"),
        ("row(a timestamp(6) with time zone, b array(row(c double)))", "{a: Time, b: [{c: Float}]}"), ("interval", None), ("", None),
    ],
)  # fmt: skip
def test_the_type_of_a_column(stored, declared):
    assert declared_type(stored) == declared


@pytest.mark.parametrize(
    "declared, actual, fits",
    [
        ("Num", "Decimal(5, 2)", True), ("Num", "Str", False), ("Int", "Num", False), ("Float", "Decimal(5, 2)", False),
        ("Decimal(12, 2)", "Decimal(10, 2)", True), ("Decimal(12, 2)", "Decimal(12, 3)", False),
        ("Decimal(12, 2)", "Decimal(12, 1)", False), ("Decimal(12, 2)", "Int", False), ("[Num]", "[Int]", True),
        ("[Str]", "Str", False), ("{a: Num, b: [Str]}", "{b: [Str], a: Int}", True), ("{a: Int}", "{a: Int, b: Int}", False),
        ("{a: Num, ...}", "{a: Int, b: Int}", True), ("{b: Num, ...}", "{a: Int}", False), ("{a: Int, ...}", "{a: Int, ...}", True),
        ("[{a: {b: Num}}]", "[{a: {b: Str}}]", False), ("{a: Decimal(12, 2), b: Int}", "{a: Decimal(10, 2), b: Int}", True),
    ],
)  # fmt: skip
def test_which_types_fit(declared, actual, fits):
    assert _fits(declared, actual) is fits


def test_discover_declares_the_types():
    rows = [
        ("shop", "orders", "id", "bigint", False), ("shop", "orders", "Total", "numeric(12,2)", True),
        ("shop", "orders", "extra", "jsonb", True), ("shop", "notes", "body", "xml", True),
    ]  # fmt: skip
    text = predicates("psql", rows)
    assert (
        "ShopOrders(id:, Total: total, extra:) :- shop.orders(id:, Total: total, extra:),\n"
        "  id ~ Required(Int), total ~ Decimal(12, 2);"
    ) in text
    assert "ShopNotes(body:) :- shop.notes(body:);" in text
    assert synalog.check(text, engine="psql")[0] == []


@pytest.mark.parametrize("engine", ["duckdb", "sqlite"])
def test_discover_reads_the_files_loaded(engine, tmp_path, monkeypatch):
    (tmp_path / "synalog.toml").write_text("")
    (tmp_path / "orders.csv").write_text(CSV)
    monkeypatch.chdir(tmp_path)
    result = CliRunner().invoke(main, ["--engine", engine, "load", "orders.csv"])
    assert result.exit_code == 0, result.output
    text = (tmp_path / "tables" / "orders.l").read_text()
    at = "Time" if engine == "duckdb" else "Str"  # SQLite holds a date as text
    assert f"Orders(id:, amount:, name:, at:) :- orders(id:, amount:, name:, at:),\n  id ~ Int, amount ~ Float, name ~ Str, at ~ {at};" in text
    verify = CliRunner().invoke(main, ["tables/orders.l", "verify"])
    assert verify.output == "✓ 4 declared types match the database\n"


def test_a_sqlite_column_of_several_types():
    assert declared_type("integer and real") == "Float"
    assert declared_type("integer and text") is None


def test_a_catalog_that_cannot_be_read_is_no_error():
    class Refused:
        def run(self, sql):
            raise RuntimeError("not enough privileges")

    assert compare("T(x:) :- t(x:), x ~ Int;", "psql", Refused()) == (
        0, [], ["The declared types are not compared: the database's catalog cannot be read (not enough privileges)"]
    )  # fmt: skip


def test_a_record_that_has_other_fields():
    source = "T(r:) :- t(r:), r ~ {{a: Int{}}};\nQ(v: r.b) :- T(r:);"
    synalog.compile(source.format(", ..."), "Q")
    with pytest.raises(ValueError, match="cannot match"):
        synalog.compile(source.format(""), "Q")
