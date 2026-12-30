"""Live end-to-end tests for `synalog introspect` against real servers.

These connect to the engines from docker-compose.yml here and check that
introspection reads a real catalog and emits valid, compilable Synalog.

Engine availability follows the same rule as the rest of the e2e suite: a
test is skipped when its server is unreachable, unless the engine is listed in
SYNALOG_E2E_REQUIRE (then unreachable is a failure). See conftest.py.

  - psql   reads the `shop` / `analytics` schemas seeded by initdb/.
  - trino  / presto read the built-in `tpch` catalog (schemas sf1, tiny, ...).
"""

from __future__ import annotations

import os

import pytest

import synalog
from synalog import project
from synalog.column_types import compare
from synalog.introspect import introspect

from runners import APP_USER


def _connect(folder, engine: str, fields: dict) -> dict:
    """The engine's connection, the only way synalog has one: a project's
    synalog.toml (its secrets in .env), resolved back."""
    project.write(folder, engine, fields)
    return project.resolve(folder)


def _psql(folder) -> dict:
    port = os.environ.get("SYNALOG_E2E_PSQL_PORT", "5433")
    fields = {"host": "localhost", "port": port, "database": "synalog", "user": "synalog", "password": "synalog"}
    return _connect(folder, "psql", fields)


def _trino_like(engine: str, folder) -> dict:
    default_port = "8080" if engine == "trino" else "8081"
    host = os.environ.get(f"SYNALOG_E2E_{engine.upper()}_HOST", "localhost")
    port = os.environ.get(f"SYNALOG_E2E_{engine.upper()}_PORT", default_port)
    return _connect(folder, engine, {"host": host, "port": port, "catalog": "tpch", "user": APP_USER})


@pytest.mark.engine("psql")
def test_introspect_psql_reads_seeded_schemas(runner_for, tmp_path):
    runner_for("psql")  # skip/fail per availability, like the golden e2e tests
    text = introspect("psql", _psql(tmp_path))

    # Schema-qualified predicate names, columns preserved in order.
    assert (
        "ShopCustomers(id:, full_name:, email:, created_at:)"
        " :- shop.customers(id:, full_name:, email:, created_at:),\n"
        "  id ~ Required(Int), full_name ~ Str, email ~ Str, created_at ~ Time;" in text
    )
    assert "ShopOrders(id:, customer_id:, amount:, status:)" in text
    assert "AnalyticsEvents(event_id:, customer_id:, kind:, occurred_at:)" in text
    # Same table name in two schemas does not collide.
    assert "AnalyticsCustomers(id:, segment:)" in text
    assert "ShopCustomers(id:" in text

    # The generated block is valid Synalog that downstream rules can build on.
    program = text + "\nPaidOrders(id:) :- ShopOrders(id:, status: s), s == \"paid\";\n"
    assert synalog.check(program, engine="psql")[0] == []


@pytest.mark.parametrize("engine", ["trino", "presto"])
def test_introspect_trino_presto_reads_tpch(engine, runner_for, tmp_path):
    runner_for(engine)
    text = introspect(engine, _trino_like(engine, tmp_path))

    # tpch ships the same 8 tables in each scale-factor schema (sf1, tiny, ...).
    assert "customer(custkey:, name:, address:, nationkey:" in text
    assert "Customer(custkey:, name:, address:, nationkey:" in text  # PascalCase head
    assert synalog.check(text, engine=engine)[0] == []


@pytest.mark.engine("databricks")
def test_introspect_databricks_via_spark_show_fallback(runner_for):
    # Open-source Spark has no information_schema, so this exercises introspect's
    # SHOW SCHEMAS / SHOW TABLES / DESCRIBE TABLE fallback against a live server.
    runner = runner_for("databricks")
    schema = "synalog_introspect_test"
    # The customer's data, the administrator's.
    runner.setup(
        f"DROP SCHEMA IF EXISTS {schema} CASCADE",
        f"CREATE SCHEMA {schema}",
        f"CREATE TABLE {schema}.customers (id INT, full_name STRING)",
        f"CREATE TABLE {schema}.orders (id INT, amount DOUBLE)",
    )
    try:

        # Drive introspection through the Spark runner (the production path would
        # connect to real Databricks via databricks-sql-connector).
        text = introspect("databricks", fetch=runner.run)

        assert (
            "SynalogIntrospectTestCustomers(id:, full_name:)"
            f" :- {schema}.customers(id:, full_name:),\n  id ~ Int, full_name ~ Str;" in text
        )
        assert (
            "SynalogIntrospectTestOrders(id:, amount:)"
            f" :- {schema}.orders(id:, amount:),\n  id ~ Int, amount ~ Float;" in text
        )
        # Everything introspected compiles as databricks-dialect Synalog.
        assert synalog.check(text, engine="databricks")[0] == []
    finally:
        runner.setup(f"DROP SCHEMA IF EXISTS {schema} CASCADE")


#: A table of each server: its columns, and the types introspection declares.
TYPED = {
    "psql": ("public", "id bigint NOT NULL, price numeric(12,2), total numeric, score double precision,"
             " name varchar(20), ok boolean, at timestamp with time zone, tags text[], doc jsonb",
             "id ~ Required(Int), price ~ Decimal(12, 2), total ~ Num, score ~ Float, name ~ Str, ok ~ Bool,"
             " at ~ Time, tags ~ [Str]"),
    "mysql": ("synalog", "id bigint NOT NULL, price decimal(12,2), total bigint unsigned, score double, name varchar(20),"
              " ok boolean, at datetime, doc json",
              "id ~ Required(Int), price ~ Decimal(12, 2), total ~ Int, score ~ Float, name ~ Str, at ~ Time"),
    "clickhouse": ("synalog", "id Int64, price Nullable(Decimal(12, 2)), total Nullable(UInt64), score Nullable(Float64),"
                   " name LowCardinality(Nullable(String)), ok Nullable(Bool), at Nullable(DateTime64(3)), tags Array(String), doc Array(Tuple(a Int64, b Nullable(Float64)))",
                   "id ~ Required(Int), price ~ Decimal(12, 2), total ~ Int, score ~ Float, name ~ Str, ok ~ Bool,"
                   " at ~ Time, tags ~ Required([Str]), doc ~ Required([{a: Int, b: Float}])"),
    "trino": ("default", "id bigint, price decimal(12,2), score double, name varchar(20), ok boolean, at timestamp(6),"
              " tags array(varchar), doc row(a bigint)",
              "id ~ Int, price ~ Decimal(12, 2), score ~ Float, name ~ Str, ok ~ Bool, at ~ Time, tags ~ [Str], doc ~ {a: Int}"),
    "presto": ("default", "id bigint, price decimal(12,2), score double, name varchar(20), ok boolean, at timestamp,"
               " tags array(varchar), doc row(a bigint)",
               "id ~ Int, price ~ Decimal(12, 2), score ~ Float, name ~ Str, ok ~ Bool, at ~ Time, tags ~ [Str], doc ~ {a: Int}"),
    "databricks": ("default", "id BIGINT, price DECIMAL(12,2), score DOUBLE, name STRING, ok BOOLEAN, at TIMESTAMP,"
                   " tags ARRAY<STRING>, doc STRUCT<a: BIGINT>",
                   "id ~ Int, price ~ Decimal(12, 2), score ~ Float, name ~ Str, ok ~ Bool, at ~ Time, tags ~ [Str], doc ~ {a: Int}"),
}  # fmt: skip


@pytest.mark.parametrize("engine", [pytest.param(engine, marks=pytest.mark.engine(engine)) for engine in TYPED])
def test_the_types_of_columns_are_those_of_the_server(engine, runner_for):
    runner = runner_for(engine)
    schema, columns, types = TYPED[engine]
    table = f"{schema}.typed_columns"
    options = " ENGINE = MergeTree ORDER BY id" if engine == "clickhouse" else ""
    runner.setup(f"DROP TABLE IF EXISTS {table}", f"CREATE TABLE {table} ({columns}){options}")
    session = runner.session()
    try:
        text = introspect(engine, fetch=lambda sql: session.run(sql)[1])
        [declaration] = [part + ";" for part in text.split(";") if f":- {table}(" in part]
        assert declaration.endswith(f",\n  {types};")
        assert synalog.check(declaration, engine=engine)[0] == []
        count = types.count("~")
        assert compare(declaration, engine, session) == (count, [], [])
        # A type of the program's own is compared, a column's nulls looked for.
        wrong = declaration.replace("price ~ Decimal(12, 2)", "price ~ Int").replace("score ~ Float", "score ~ Required(Float)")
        matching, errors, _ = compare(wrong, engine, session)
        assert matching == count - 1 and len(errors) == 1 and ".price is declared Int, and the database has " in errors[0]
        runner.setup(f"INSERT INTO {table} (id) VALUES (1)")
        if engine != "databricks":  # Spark 3 inserts whole rows only: see its setup
            assert any(".score is declared Required, and has nulls" in error for error in compare(wrong, engine, session)[1])
    finally:
        session.close()
        runner.setup(f"DROP TABLE IF EXISTS {table}")


@pytest.mark.parametrize("engine", [pytest.param(engine, marks=pytest.mark.engine(engine)) for engine in TYPED])
def test_a_column_whose_name_needs_quoting(engine, runner_for):
    runner = runner_for(engine)
    schema = TYPED[engine][0]
    quote = '"' if engine in ("psql", "trino", "presto") else "`"
    options = " ENGINE = Memory" if engine == "clickhouse" else ""
    table = f"{schema}.spaced_columns"
    runner.setup(
        f"DROP TABLE IF EXISTS {table}",
        f"CREATE TABLE {table} ({quote}order id{quote} bigint, {quote}a-b{quote} bigint){options}",
        f"INSERT INTO {table} VALUES (1, 2)",
    )
    session = runner.session()
    try:
        text = introspect(engine, fetch=lambda sql: session.run(sql)[1])
        [declaration] = [part + ";" for part in text.split(";") if f":- {table}(" in part]
        assert f"(order_id:, a_b:) :- {table}(`order id`: order_id, `a-b`: a_b)" in declaration
        assert compare(declaration, engine, session) == (2, [], [])
        source = declaration[declaration.index(f"{schema.title()}Spaced") :] + f"\nQ(x: order_id + a_b) :- {schema.title()}SpacedColumns(order_id:, a_b:);"
        assert [tuple(row) for row in runner.run_plan(synalog.plan(source, "Q", engine=engine))] == [(3,)]
    finally:
        session.close()
        runner.setup(f"DROP TABLE IF EXISTS {table}")


@pytest.mark.engine("psql")
def test_the_record_types_of_postgresql(runner_for):
    runner = runner_for("psql")
    drop = ["DROP TABLE IF EXISTS record_columns", "DROP TYPE IF EXISTS address", "DROP TYPE IF EXISTS place"]
    runner.setup(
        *drop,
        "CREATE TYPE place AS (lat double precision, tags text[])",
        "CREATE TYPE address AS (zip varchar(10), at place, extra jsonb)",
        "CREATE TABLE record_columns (home address, others address[], at place NOT NULL, grid int[][])",
    )
    session = runner.session()
    try:
        text = introspect("psql", fetch=lambda sql: session.run(sql)[1])
        [declaration] = [part + ";" for part in text.split(";") if ":- public.record_columns(" in part]
        place = "{lat: Float, tags: [Str]}"
        address = f"{{zip: Str, at: {place}, ...}}"
        assert declaration.endswith(f"\n  home ~ {address}, others ~ [{address}], at ~ Required({place}), grid ~ [[Int]];")
        assert synalog.check(declaration, engine="psql")[0] == []
        assert compare(declaration, "psql", session) == (4, [], [])
        wrong = declaration.replace("lat: Float", "lat: Str")
        assert len(compare(wrong, "psql", session)[1]) == 3
    finally:
        session.close()
        runner.setup(*drop)
