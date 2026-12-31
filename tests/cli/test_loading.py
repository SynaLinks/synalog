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
