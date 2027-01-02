"""Unit tests for synalog.discover: catalog SQL and predicate formatting.

The pure formatting and SQL-building logic is exercised here without a database
driver or a live server. The generated predicates are round-tripped through the
real compiler to prove they are valid, usable Synalog.

Run with: python -m pytest tests/cli/test_discover.py
"""

from __future__ import annotations

import pytest

from synalog import discover
from synalog._synalog import check
from synalog.discover import DISCOVERABLE, _discover_sql, predicates


def test_predicates_basic_shape():
    rows = [
        ("public", "users", "id"),
        ("public", "users", "email"),
        ("public", "orders", "id"),
        ("public", "orders", "amount"),
    ]
    text = predicates("psql", rows)
    assert "PublicUsers(id:, email:) :- public.users(id:, email:);" in text
    assert "PublicOrders(id:, amount:) :- public.orders(id:, amount:);" in text
    assert text.startswith("# Tables")


def test_each_table_is_described_and_ordered():
    rows = [("public", "order_items", "order_id"), ("public", "order_items", "sku"), ("crm", "UserId", "UserId")]
    text = predicates("psql", rows)
    assert (
        '## Order items.\n@OrderBy(PublicOrderItems, "order_id");\n'
        "PublicOrderItems(order_id:, sku:) :- public.order_items(order_id:, sku:);"
    ) in text
    # A capitalized column orders by its field name.
    assert '## User id.\n@OrderBy(CrmUserId, "UserId");' in text
    assert check(text, engine="psql")[0] == []


@pytest.mark.parametrize(
    ("table", "description"),
    [
        ("order_items", "Order items."),
        ("public.order_items", "Order items."),
        ("CustomerAccounts", "Customer accounts."),
        ("ticket-events_2024", "Ticket events 2024."),
        ("orders", "Orders."),
        ("_", "A table of the database."),
    ],
)
def test_table_description_comes_from_the_name(table, description):
    assert discover.table_description(table) == description


def test_predicates_are_valid_synalog():
    rows = [("public", "users", "id"), ("public", "users", "name")]
    prog = predicates("psql", rows) + "\nDemo(id:) :- PublicUsers(id:);\n"
    assert check(prog, engine="psql")[0] == []


def test_predicates_qualify_by_schema():
    # Same table name in two schemas must not collide.
    rows = [("public", "t", "a"), ("staging", "t", "a")]
    text = predicates("psql", rows)
    assert "PublicT(a:) :- public.t(a:);" in text
    assert "StagingT(a:) :- staging.t(a:);" in text


def test_predicates_capitalized_column_uses_explicit_mapping():
    # Capitalized columns can't use shorthand (parser forbids capital fields);
    # they map to a safe lowercase variable instead, and still compile.
    rows = [("public", "t", "UserId")]
    text = predicates("psql", rows)
    assert "PublicT(UserId: userid) :- public.t(UserId: userid);" in text
    assert check(text, engine="psql")[0] == []


def test_predicates_read_any_column_in_backticks():
    rows = [("public", "t", c, "bigint", True) for c in ("Order ID", "order_id", "Order-ID", "2024", "prix €")]
    text = predicates("psql", rows)
    assert (
        "PublicT(order_id_2:, order_id:, order_id_3:, c_2024:, prix:) :- public.t(`Order ID`: order_id_2, order_id:, "
        "`Order-ID`: order_id_3, `2024`: c_2024, `prix €`: prix),\n  order_id_2 ~ Int, order_id ~ Int,"
    ) in text
    assert check(text, engine="psql")[0] == []


def test_predicates_skip_a_column_no_program_can_name():
    text = predicates("psql", [("public", "t", "id"), ("public", "t", "a`b"), ("public", "weird", 'a"b')])
    assert "PublicT(id:) :- public.t(id:);" in text
    assert "skipped column(s) no program can name: a`b" in text
    assert "no representable columns, omitted" in text


def test_predicate_name_collision_is_suffixed():
    # public.user_roles and public.userRoles both pascal-case to PublicUserRoles.
    rows = [("public", "user_roles", "a"), ("public", "userRoles", "a")]
    text = predicates("psql", rows)
    assert "PublicUserRoles(a:)" in text
    assert "PublicUserRoles2(a:)" in text


@pytest.mark.parametrize("engine", ["psql", "trino", "presto", "databricks", "mysql"])
def test_info_schema_sql_shape(engine):
    sql = _discover_sql(engine, None)
    assert "information_schema.columns" in sql
    assert "table_schema, table_name, column_name" in sql
    assert "ORDER BY table_schema, table_name, ordinal_position" in sql


def test_bigquery_sql_uses_the_connection_location():
    default = _discover_sql("bigquery", None)
    assert "`region-us`.INFORMATION_SCHEMA.COLUMNS" in default
    eu = _discover_sql("bigquery", {"engine": "bigquery", "project": "my-proj", "location": "EU"})
    assert "`region-eu`.INFORMATION_SCHEMA.COLUMNS" in eu


def test_databricks_prefers_information_schema_when_available():
    # Unity Catalog: a single information_schema query, no SHOW/DESCRIBE.
    seen = []

    def fetch(sql):
        seen.append(sql)
        return [("public", "t", "a", "bigint", "NO"), ("public", "t", "b", "map<string,int>", "YES")]

    text = discover.discover("databricks", fetch=fetch)
    assert "PublicT(a:, b:) :- public.t(a:, b:),\n  a ~ Required(Int);" in text
    assert seen == [_discover_sql("databricks", None)]  # exactly one query


def test_databricks_falls_back_to_show_without_information_schema():
    def fetch(sql):
        if "information_schema" in sql:
            raise RuntimeError("Table or view not found")
        if sql == "SHOW SCHEMAS":
            return [("default",), ("shop",), ("information_schema",)]
        if sql.startswith("SHOW TABLES IN `shop`"):
            return [("shop", "customers", False), ("shop", "orders", False)]
        if sql.startswith("SHOW TABLES IN `default`"):
            return []
        if "customers" in sql:  # DESCRIBE TABLE, with a partition-info trailer
            return [
                ("id", "int", None),
                ("full_name", "string", None),
                ("", "", ""),
                ("# Partition Information", "", ""),
                ("# col_name", "data_type", "comment"),
            ]
        return [("id", "int", None), ("amount", "double", None)]  # orders

    text = discover.discover("databricks", fetch=fetch)
    assert "ShopCustomers(id:, full_name:) :- shop.customers(id:, full_name:),\n  id ~ Int, full_name ~ Str;" in text
    assert "ShopOrders(id:, amount:) :- shop.orders(id:, amount:),\n  id ~ Int, amount ~ Float;" in text
    assert "information_schema" not in text  # system schema excluded
    assert check(text, engine="databricks")[0] == []


def test_discover_rejects_unknown_engine():
    with pytest.raises(discover.RunnerUnavailable, match="cannot be discovered"):
        discover.discover("oracle")


def test_discover_requires_the_project_connection():
    with pytest.raises(discover.RunnerUnavailable, match="needs the project's connection"):
        discover.discover("psql")
    with pytest.raises(discover.RunnerUnavailable, match="needs the project's connection"):
        discover.discover("sqlite")


def test_discoverable_matches_connectable_engines():
    # discover should cover exactly the engines `synalog connect` accepts.
    from synalog.project import ENGINES

    assert set(DISCOVERABLE) == set(ENGINES)


def test_write_tables_writes_one_checked_file_per_table(tmp_path):
    import synalog

    found, _ = discover.tables([("public", "orders", "order_id"), ("public", "orders", "amount")])
    result = discover.write_tables(tmp_path / "tables", found)
    assert result == {"written": ["PublicOrders"], "gone": []}
    source = (tmp_path / "tables" / "public_orders.l").read_text()
    assert source.startswith("---\nname: PublicOrders\ndescription: Orders.\n---\n")
    assert synalog.check(source, assertions=False) == ([], [])


def test_write_tables_keeps_the_front_matter_written_by_hand(tmp_path):
    folder = tmp_path / "tables"
    folder.mkdir()
    (folder / "public_orders.l").write_text(
        "---\nname: PublicOrders\ndescription: Every order, net of refunds.\nkeywords: [sale]\n---\n"
        '@OrderBy(PublicOrders, "order_id");\nPublicOrders(order_id:) :- public.orders(order_id:);\n'
    )
    (folder / "public_legacy.l").write_text("---\nname: PublicLegacy\ndescription: Old.\n---\n")
    found, _ = discover.tables([("public", "orders", "order_id"), ("public", "orders", "amount")])
    result = discover.write_tables(folder, found)
    source = (folder / "public_orders.l").read_text()
    assert "description: Every order, net of refunds.\nkeywords: [sale]\n" in source
    assert "PublicOrders(order_id:, amount:) :- public.orders(order_id:, amount:);" in source
    assert result["gone"] == ["public_legacy.l"]
    assert (folder / "public_legacy.l").exists()


def test_write_tables_renames_a_file_named_before_snake_case(tmp_path):
    assert discover.file_name("PublicOrderItems") == "public_order_items"
    assert discover.file_name("SKUCount") == "sku_count"
    folder = tmp_path / "tables"
    folder.mkdir()
    (folder / "PublicOrders.l").write_text("---\nname: PublicOrders\ndescription: Every order.\n---\n")
    found, _ = discover.tables([("public", "orders", "order_id")])
    assert discover.write_tables(folder, found)["gone"] == []
    assert [p.name for p in folder.glob("*.l")] == ["public_orders.l"]
    assert "description: Every order." in (folder / "public_orders.l").read_text()


def test_a_description_that_plain_yaml_would_misread_is_quoted(tmp_path):
    import synalog

    table = discover.Table("A", "Orders: all of them.", '@OrderBy(A, "x");', "A(x:) :- t(x:);")
    discover.write_tables(tmp_path, [table])
    source = (tmp_path / "a.l").read_text()
    assert synalog.check(source, assertions=False) == ([], [])


#: Tables of any name, with the predicate each is given.
NAMES = {
    "orders": "Orders", "Customers": "Customers", "order items": "OrderItems", "my-table": "MyTable",
    "2024_sales": "Table2024Sales", "order": "Order", "num": "NumTable", "now": "NowTable", "été": "Ete", "名前": "Table",
    # Two files of one name would be one table lost.
    "SKUCount": "SKUCount", "sku_count": "SkuCount2",
    "userRoles": "UserRoles", "user_roles": "UserRoles3", "user_roles2": "UserRoles2",
}  # fmt: skip


@pytest.mark.parametrize("engine", ["duckdb", "sqlite"])
def test_a_table_of_any_name_has_its_file_and_runs(engine, tmp_path, monkeypatch):
    import sqlite3

    import duckdb
    import synalog
    from click.testing import CliRunner
    from synalog.cli import main

    monkeypatch.chdir(tmp_path)
    conn = (duckdb if engine == "duckdb" else sqlite3).connect("mine.db")
    for i, name in enumerate([*NAMES, "a.b"]):
        conn.execute(f'CREATE TABLE "{name}" AS SELECT {i} AS id')
    conn.commit()
    conn.close()
    (tmp_path / "synalog.toml").write_text(f'[connection]\nengine = "{engine}"\npath = "mine.db"\n')
    result = CliRunner().invoke(main, ["discover"])
    assert result.exit_code == 0 and "a.b: no program can name this table" in result.output, result.output
    files = {f"{discover.file_name(predicate)}.l": predicate for predicate in NAMES.values()}
    assert {p.name for p in (tmp_path / "tables").glob("*.l")} == files.keys() and len(files) == len(NAMES)
    for i, predicate in enumerate(NAMES.values()):
        source = (tmp_path / "tables" / f"{discover.file_name(predicate)}.l").read_text()
        assert synalog.check(source) == ([], [])
        assert synalog.execute(source, predicate)[1] == [(i,)], source
        verified = synalog.verify(source)["types"]
        assert verified == {"matching": 1, "wrong": [], "unknown": []}, source


def test_a_name_with_capitals_is_quoted_with_its_schema():
    # `public.Customers` is the table `customers` on PostgreSQL.
    import synalog

    text = predicates("psql", [("public", "Customers", "id"), ("Shop", "orders", "id")])
    assert "PublicCustomers(id:) :- `public.Customers`(id:);" in text and "ShopOrders(id:) :- `Shop.orders`(id:);" in text
    assert '"public"."Customers"' in synalog.compile(text, "PublicCustomers", engine="psql")
