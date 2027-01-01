"""`synalog load`: the data files of a project, in a database of its own."""

import os
import sqlite3

import duckdb
import pytest
from click.testing import CliRunner

import synalog
from synalog.cli import main

ORDERS = "id,amount,name\n1,10.5,Ann\n2,20,Bob\n"
BIG = 'import tables.orders.Orders;\n@OrderBy(Big, "id");\nBig(id:) :- Orders(id:, amount:), amount > 15;\n'
on_both = pytest.mark.parametrize("engine", ["duckdb", "sqlite"])


@pytest.fixture
def shop(tmp_path, monkeypatch):
    (tmp_path / "synalog.toml").write_text('[project]\nname = "shop"\n')
    for folder in ("data", "rules"):
        (tmp_path / folder).mkdir()
    (tmp_path / "data" / "orders.csv").write_text(ORDERS)
    (tmp_path / "rules" / "big.l").write_text(BIG)
    monkeypatch.chdir(tmp_path)
    return tmp_path


def call(*args):
    return CliRunner().invoke(main, [str(a) for a in args])


def rows(predicate, source):
    return synalog.execute(source, predicate)[1]


@on_both
def test_load_makes_the_project_its_database(shop, engine):
    loaded = call("--engine", engine, "load", "data/orders.csv")
    assert loaded.exit_code == 0 and "Loaded orders (2 rows)" in loaded.output, loaded.output
    assert "id ~ Int, amount ~ Float, name ~ Str;" in (shop / "tables" / "orders.l").read_text()
    assert f'engine = "{engine}"\npath = "data.{engine}"' in (shop / "synalog.toml").read_text()
    assert f"data.{engine}*" in (shop / ".gitignore").read_text().splitlines()
    assert call("rules/big.l", "run", "Big", "--csv").output == "id\n2\n"
    assert call("rules/big.l", "verify").output == "✓ 3 declared types match the database\n"
    assert call("connect", "test").exit_code == 0


@on_both
def test_a_file_loaded_again_replaces_its_table(shop, engine):
    call("--engine", engine, "load", "data/orders.csv")
    table = shop / "tables" / "orders.l"
    table.write_text(table.read_text() + "# by hand\n")
    (shop / "data" / "orders.csv").write_text(ORDERS + "3,99,Cy\n")
    stale = call("rules/big.l", "run", "Big", "--csv")
    assert "data/orders.csv was modified since it was loaded" in stale.output and "\n3\n" not in stale.output
    assert call("load", "data/orders.csv").exit_code == 0
    assert call("rules/big.l", "run", "Big", "--csv").output == "id\n2\n3\n"
    assert "# by hand" in table.read_text()


@on_both
@pytest.mark.parametrize("extension", ["csv", "tsv", "json", "jsonl", "ndjson", "parquet"])
def test_every_format(shop, engine, extension):
    path = shop / "data" / f"t.{extension}"
    if extension in ("csv", "tsv"):
        path.write_text("a,b\n1,x\n".replace(",", "\t" if extension == "tsv" else ","))
    elif extension == "parquet":
        duckdb.sql(f"COPY (SELECT 1 AS a, 'x' AS b) TO '{path}'")
    else:
        path.write_text('[{"a": 1, "b": "x"}]' if extension == "json" else '{"a": 1, "b": "x"}\n')
    assert call("--engine", engine, "load", path).exit_code == 0
    assert rows("Q", "Q(a:, b:) :- t(a:, b:);") == [(1, "x")]


VALUES = """zip,code,ok,whole,part,day,mixed
01234,1_000,true,1,1.5,2024-01-02T03:04:05Z,1
00501,2_0,false,-2,2,2024-01-03T00:00:00Z,x
"""


def test_a_csv_has_the_same_values_on_both_engines(shop):
    (shop / "data" / "v.csv").write_text(VALUES)
    read = "Q(zip:, code:, ok:, whole:, part:, mixed:) :- v(zip:, code:, ok:, whole:, part:, mixed:);"
    found = {}
    for engine in ("duckdb", "sqlite"):
        found[engine] = synalog.execute(read, "Q", engine=engine, project="/", loads=[("v", "data/v.csv")])[1]
    expected = [("01234", "1_000", True, 1, 1.5, "1"), ("00501", "2_0", False, -2, 2.0, "x")]
    assert found == {"duckdb": expected, "sqlite": expected}
    # SQLite has no dates: theirs are their texts, as written.
    assert synalog.execute("Q(day:) :- v(day:);", "Q", engine="sqlite", project="/", loads=[("v", "data/v.csv")])[1][0] == ("2024-01-02T03:04:05Z",)
    assert call("--engine", "sqlite", "load", "data/v.csv").exit_code == 0
    assert "zip ~ Str, code ~ Str, ok ~ Int, whole ~ Int, part ~ Float, day ~ Str, mixed ~ Str;" in (shop / "tables" / "v.l").read_text()


@on_both
def test_a_type_is_that_of_every_value_of_the_column(shop, engine):
    # Past the lines DuckDB looks at by itself.
    (shop / "data" / "v.csv").write_text("a\n" + "1\n" * 30_000 + "x\n")
    assert call("--engine", engine, "load", "data/v.csv").exit_code == 0
    assert "a ~ Str" in (shop / "tables" / "v.l").read_text()


@on_both
def test_a_byte_order_mark_is_no_part_of_a_name(shop, engine):
    (shop / "data" / "v.csv").write_text("id,n\n1,a\n", encoding="utf-8-sig")
    (shop / "data" / "w.json").write_text('[{"id": 1}]', encoding="utf-8-sig")
    assert call("--engine", engine, "load", "data/v.csv").exit_code == 0
    assert rows("Q", "Q(id:, n:) :- v(id:, n:);") == [(1, "a")]
    refused = call("load", "data/w.json")
    assert refused.exit_code == 1 and "save it as UTF-8 without one" in refused.output


@on_both
@pytest.mark.parametrize(
    "text",
    # DuckDB alone left the first two lines of the first one out, and made one column of the others.
    ["id,n\n1,a\n2,b,EXTRA\n", "id,n\n1,a\n3\n", "id;n\n1;a\n2;b;EXTRA\n", "id,n\n1,a\n2,b,EXTRA\n3\n", "id,n\n" + "1,a\n" * 5000 + "2,b,c\n"],
)
def test_lines_that_do_not_agree_are_refused(shop, engine, text):
    (shop / "data" / "v.csv").write_text(text)
    refused = call("--engine", engine, "load", "data/v.csv")
    assert refused.exit_code == 1 and "quote a cell that holds a separator" in refused.output, refused.output
    assert not (shop / f"data.{engine}").exists()


@on_both
def test_a_separator_in_a_name_or_a_line_that_starts_with_a_sign(shop, engine):
    (shop / "data" / "v.csv").write_text('"a,b"\n1\n2\n')
    (shop / "data" / "w.csv").write_text("a,b\n1,x\n#2,y\n")
    assert call("--engine", engine, "load", "data/v.csv", "data/w.csv").exit_code == 0
    assert rows("Q", "Q(x:) :- v(`a,b`: x);") == [(1,), (2,)]
    assert rows("Q", "Q(a:) :- w(a:);") == [("1",), ("#2",)]


@on_both
def test_an_empty_csv_is_refused(shop, engine):
    (shop / "data" / "v.csv").write_text("")
    refused = call("--engine", engine, "load", "data/v.csv")
    assert refused.exit_code == 1 and "name the columns on its first line" in refused.output


@pytest.mark.parametrize(
    "name, text, said",
    [
        ("v.csv", "id,big\n1,12345678901234567890\n", "12345678901234567890 in its column 'big' is past the 64 bits"),
        ("v.json", '[{"big": -12345678901234567890}]', "-12345678901234567890 in its column 'big' is past the 64 bits"),
        ("v.csv", "id,share\n1,nan\n2,0.5\n", "its column 'share' holds a NaN"),
    ],
)
def test_what_sqlite_cannot_hold_is_refused(shop, name, text, said):
    (shop / "data" / name).write_text(text)
    refused = call("--engine", "sqlite", "load", f"data/{name}")
    assert refused.exit_code == 1 and said in refused.output and "use the engine duckdb" in refused.output
    assert call("load", f"data/{name}").exit_code == 0


@on_both
def test_a_file_that_fails_leaves_the_tables_loaded_before(shop, engine):
    call("--engine", engine, "load", "data/orders.csv")
    (shop / "data" / "orders.csv").write_text("id,amount,name\n9,90,Zoe\n")
    (shop / "data" / "bad.csv").write_text("")
    assert call("load", "data/orders.csv", "data/bad.csv").exit_code == 1
    assert rows("Q", "Q(id:) :- orders(id:);") == [(1,), (2,)]


@on_both
def test_columns_with_spaces(shop, engine):
    (shop / "data" / "sales.csv").write_text("Order ID,Total €\n1,2.5\n")
    assert call("--engine", engine, "load", "data/sales.csv").exit_code == 0
    assert call("tables/sales.l", "run", "Sales", "--csv").output == "order_id,total\n1,2.5\n"
    assert call("tables/sales.l", "verify").output == "✓ 2 declared types match the database\n"


def test_a_parquet_file_in_sqlite(shop):
    duckdb.sql("COPY (SELECT 1.25::DECIMAL(9, 2) AS d, DATE '2024-01-02' AS day, [1.5::DECIMAL(9, 1)] AS l) TO 'data/p.parquet'")
    assert call("--engine", "sqlite", "load", "data/p.parquet").exit_code == 0
    assert rows("Q", "Q(d:, day:, l:) :- p(d:, day:, l:);") == [(1.25, "2024-01-02", "[1.5]")]


@pytest.mark.parametrize(
    "files, said",
    [
        (["data/orders.csv", "other/orders.csv"], "would both be the table 'orders'"),
        (["other/Orders 2024.csv"], "synalog load NAME='other/Orders 2024.csv'"),
        (["other/order.csv"], "'order' is a word of SQL"),
        (["other/notes.txt"], "supported formats"),
        (["missing.csv"], "no such file"),
    ],
)
@on_both
def test_a_file_that_cannot_be_loaded_loads_none(shop, engine, files, said):
    (shop / "other").mkdir()
    for name in ("orders.csv", "Orders 2024.csv", "order.csv", "notes.txt"):
        (shop / "other" / name).write_text(ORDERS)
    result = call("--engine", engine, "load", "data/orders.csv", *files)
    assert result.exit_code == 1 and said in result.output
    assert not (shop / f"data.{engine}").exists() and "[connection]" not in (shop / "synalog.toml").read_text()


@on_both
def test_a_table_is_replaced_by_its_file_alone(shop, engine):
    call("--engine", engine, "load", "data/orders.csv")
    (shop / "other").mkdir()
    (shop / "other" / "orders.csv").write_text("id,amount,name\n7,70,Zed\n")
    refused = call("load", "other/orders.csv")
    assert refused.exit_code == 1 and "synalog load orders=other/orders.csv" in refused.output
    assert call("rules/big.l", "run", "Big", "--csv").output == "id\n2\n"
    assert call("load", "orders=other/orders.csv").exit_code == 0
    assert call("rules/big.l", "run", "Big", "--csv").output == "id\n7\n"


def test_a_database_the_project_already_had(shop):
    with duckdb.connect("mine.duckdb") as conn:
        conn.execute("CREATE TABLE orders AS SELECT 1 AS id, 50.0::DOUBLE AS amount")
        conn.execute("CREATE SCHEMA sales; CREATE TABLE sales.items (id INTEGER NOT NULL)")
        conn.execute("INSERT INTO sales.items VALUES (4)")
    assert call("connect", "duckdb", "path=mine.duckdb").exit_code == 0
    refused = call("load", "data/orders.csv")
    assert refused.exit_code == 1 and "that no file was loaded into" in refused.output
    assert call("discover").exit_code == 0
    assert "id ~ Required(Int)" in (shop / "tables" / "sales_items.l").read_text()
    assert rows("SalesItems", (shop / "tables" / "sales_items.l").read_text()) == [(4,)]


@on_both
def test_a_table_whose_name_differs_by_case_is_kept(shop, engine):
    connect = duckdb.connect if engine == "duckdb" else sqlite3.connect
    conn = connect("mine.db")
    conn.execute("CREATE TABLE Orders AS SELECT 42 AS precious")
    conn.commit()
    conn.close()
    assert call("connect", engine, "path=mine.db").exit_code == 0
    refused = call("load", "data/orders.csv")
    assert refused.exit_code == 1 and "a table 'Orders' that no file was loaded into" in refused.output
    conn = connect("mine.db")
    assert conn.execute("SELECT * FROM orders").fetchall() == [(42,)]
    conn.close()


@on_both
def test_a_run_stores_nothing_in_the_database(shop, engine):
    call("--engine", engine, "load", "data/orders.csv")
    before = (shop / f"data.{engine}").read_bytes()
    recursion = "@Recursive(R, 30);\n@Ground(E);\nE(a: id) :- orders(id:);\nR(a:) distinct :- E(a:);\nR(a: a + 1) distinct :- R(a:), a < 20;\nN(n? Count= a) distinct :- R(a:);"
    assert rows("N", recursion) == [(20,)]
    assert (shop / f"data.{engine}").read_bytes() == before


def test_what_load_refuses(shop, monkeypatch):
    in_memory = call("rules/big.l", "run", "Big", "--load", "orders=data/orders.csv")
    assert in_memory.exit_code == 1 and "synalog load orders=data/orders.csv" in in_memory.output
    assert "--engine duckdb" in call("--engine", "psql", "load", "data/orders.csv").output
    call("load", "data/orders.csv")
    assert "leave --engine out" in call("--engine", "sqlite", "load", "data/orders.csv").output
    os.remove("data.duckdb")
    assert "synalog load FILE" in call("rules/big.l", "run", "Big").output
    (shop / "synalog.toml").write_text('[connection]\nengine = "mysql"\nhost = "h"\ndatabase = "d"\nuser = "u"\n')
    assert "connected to mysql" in call("load", "data/orders.csv").output
    monkeypatch.chdir("/")
    assert "synalog init" in call("load", shop / "data" / "orders.csv").output


def test_a_csv_keeps_the_digits_of_a_large_whole_number(tmp_path):
    """DuckDB 1 takes them for floats."""
    import duckdb
    from synalog import runners

    path = tmp_path / "v.csv"
    path.write_text('"it\'s ""big""",part,day\n12345678901234567890,1.5,2024-01-01\n7,2,2024-01-02\n')
    with duckdb.connect() as conn:
        read = conn.execute(f"SELECT * FROM {runners._duckdb_reader(conn, str(path))}", [str(path)]).fetchall()
    assert [row[:2] for row in read] == [(12345678901234567890, 1.5), (7, 2.0)]
    assert runners._duckdb_records(str(path))[1] == [(12345678901234567890, 1.5, "2024-01-01"), (7, 2.0, "2024-01-02")]
