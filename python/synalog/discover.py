# License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

"""Discover a database schema into the table files of a project.

`synalog discover` connects to the project's connection (its
``synalog.toml``), reads the table/column catalog across all user (non-system)
schemas, and writes one file per table into the project's `tables/` folder,
the rest of the project building on them.

Each database table becomes one predicate mapping the physical, schema-qualified
table to a PascalCase predicate,
``SchemaTable(col1:, col2:) :- schema.table(col1:, col2:);``, ordered by its first
column (usually its key) so its rows come back in the same order on every run,
and described from the table's name until someone writes a better description.
Predicate names are qualified by schema so tables of the same name in different
schemas never clash. The rule declares the types of the columns
(``id ~ Required(Int)``), but for those Synalog has no type for.

DuckDB and SQLite read a project's own file, which ``synalog load`` makes.

The catalog comes from ``information_schema.columns`` for PostgreSQL, Trino and
Presto. BigQuery exposes it per-region as ``INFORMATION_SCHEMA.COLUMNS``, and
ClickHouse in ``system.columns``.
Databricks tries ``information_schema.columns`` first (Unity Catalog) and falls
back to ``SHOW SCHEMAS`` / ``SHOW TABLES`` / ``DESCRIBE TABLE`` for catalogs
without an information schema (legacy ``hive_metastore``, plain Spark).
"""

from __future__ import annotations

import re
import unicodedata
from collections.abc import Collection, Mapping
from functools import partial
from pathlib import Path
from typing import NamedTuple

from ._synalog import is_table_name, reserved_predicates
from .runners import DUCKDB_PROJECT, LOADS_TABLE, RunnerUnavailable, _require_connection, run_sql

# Engines whose catalog `information_schema.columns` covers directly, mapped to
# the predicate that excludes that engine's system schemas. Trino/Presto and
# Databricks expose one `information_schema` per catalog; PostgreSQL adds the
# `pg_catalog` system schema alongside it.
# Synalog's own schemas, where it stores the tables a run computes (the steps
# of a recursion, grounded predicates): never the user's tables
# (`synalog_test` is where earlier versions stored them on some engines).
_SYNALOG_SCHEMAS = ("synalog_home", "synalog_test")
_NOT_SYNALOG = f"table_schema NOT IN ({', '.join(repr(s) for s in _SYNALOG_SCHEMAS)})"

_INFO_SCHEMA_WHERE = {
    "psql": f"table_schema NOT IN ('information_schema', 'pg_catalog') AND {_NOT_SYNALOG}",
    "trino": f"table_schema <> 'information_schema' AND {_NOT_SYNALOG}",
    "presto": f"table_schema <> 'information_schema' AND {_NOT_SYNALOG}",
    "databricks": f"table_schema <> 'information_schema' AND {_NOT_SYNALOG}",
    "mysql": f"table_schema NOT IN ('information_schema', 'mysql', 'performance_schema', 'sys') AND {_NOT_SYNALOG}",
}

# `integer[]` of an array of any dimension: a `[]` more for each other one.
_PSQL_TYPE = "format_type(atttypid, atttypmod) || repeat('[]', attndims - 1)"

# The full type of a column, where it is not `data_type`. PostgreSQL keeps the
# digits of a numeric and the element of an array apart.
_TYPE = {
    "psql": "CASE WHEN data_type IN ('ARRAY', 'USER-DEFINED')"
    " THEN (SELECT " + _PSQL_TYPE + " FROM pg_attribute"
    " WHERE attrelid = to_regclass(format('%I.%I', table_schema, table_name)) AND attname = column_name)"
    " WHEN data_type = 'numeric' AND numeric_precision IS NOT NULL"
    " THEN 'numeric(' || numeric_precision || ',' || numeric_scale || ')' ELSE data_type END",
    "databricks": "full_data_type",
    "mysql": "column_type",
}

# Engines this command can discover (everything `synalog connect` supports).
DISCOVERABLE = (*_INFO_SCHEMA_WHERE, "bigquery", "clickhouse", "duckdb", "sqlite")


def _info_schema_sql(where: str, type_: str = "data_type") -> str:
    return (
        f"SELECT table_schema, table_name, column_name, {type_}, is_nullable\n"
        "FROM information_schema.columns\n"
        f"WHERE {where}\n"
        "ORDER BY table_schema, table_name, ordinal_position"
    )


def _bigquery_sql(connection: Mapping | None) -> str:
    # BigQuery's COLUMNS view is region-qualified; the region is the
    # connection's location (default: the multi-region US).
    location = (connection or {}).get("location") or "us"
    return (
        "SELECT table_schema, table_name, column_name, data_type, is_nullable\n"
        f"FROM `region-{location.lower()}`.INFORMATION_SCHEMA.COLUMNS\n"
        f"WHERE {_NOT_SYNALOG}\n"
        "ORDER BY table_schema, table_name, ordinal_position"
    )


# ClickHouse's own catalog: a user sees the tables they may read there, where
# its information_schema needs a grant. A column takes nulls by its type.
_CLICKHOUSE_SQL = (
    "SELECT database, table, name, type, match(type, '^(LowCardinality\\\\()?Nullable\\\\(')\n"
    "FROM system.columns\n"
    "WHERE database NOT IN ('system', 'information_schema', 'INFORMATION_SCHEMA', "
    f"{', '.join(repr(s) for s in _SYNALOG_SCHEMAS)})\n"
    "ORDER BY database, table, position"
)


def _discover_sql(engine: str, connection: Mapping | None) -> str:
    if engine == "clickhouse":
        return _CLICKHOUSE_SQL
    if engine == "bigquery":
        return _bigquery_sql(connection)
    return _info_schema_sql(_INFO_SCHEMA_WHERE[engine], _TYPE.get(engine, "data_type"))


# ---------------------------------------------------------------------------
# Reading the catalog
# ---------------------------------------------------------------------------

# Schemas that `SHOW SCHEMAS` lists but hold no user tables to discover.
_SHOW_SYSTEM_SCHEMAS = {"information_schema", *_SYNALOG_SCHEMAS}


def _describe_columns(fetch, schema: str, table: str) -> list[tuple]:
    """Column names and types of one table via ``DESCRIBE TABLE`` (Spark / Databricks).

    DESCRIBE returns ``(col_name, data_type, comment)`` and then, for
    partitioned tables, a ``# Partition Information`` section that repeats the
    partition columns; stop at the first blank or ``#``-prefixed row so each
    column is counted once.
    """
    columns = []
    for row in fetch(f"DESCRIBE TABLE `{schema}`.`{table}`"):
        name = (row[0] or "").strip()
        if not name or name.startswith("#"):
            break
        columns.append((name, row[1]))
    return columns


def _databricks_show_rows(fetch) -> list[tuple]:
    """Catalog as ``(schema, table, column, type, nullable)`` rows via SHOW/DESCRIBE.

    The portable path for Databricks catalogs without an information schema and
    for the open-source Spark stand-in. ``SHOW SCHEMAS`` yields the schema in its
    first column; ``SHOW TABLES IN s`` yields ``(database, tableName, ...)``.
    """
    rows = []
    for schema_row in fetch("SHOW SCHEMAS"):
        schema = schema_row[0]
        if schema in _SHOW_SYSTEM_SCHEMAS:
            continue
        for table_row in fetch(f"SHOW TABLES IN `{schema}`"):
            table = table_row[1]
            for column, type_ in _describe_columns(fetch, schema, table):
                rows.append((schema, table, column, type_, True))
    return rows


def _databricks_rows(fetch) -> list[tuple]:
    # Unity Catalog has information_schema (one fast query); older catalogs and
    # plain Spark do not, so fall back to SHOW/DESCRIBE on any failure.
    try:
        return list(fetch(_discover_sql("databricks", None)))
    except Exception:
        return _databricks_show_rows(fetch)


def _duckdb_rows(fetch) -> list[tuple]:
    # The tables of `main` are the program's by their names alone. A project's
    # file is attached, else the tables are in memory.
    return fetch(
        "SELECT CASE WHEN table_schema = 'main' THEN '' ELSE table_schema END, table_name, column_name, data_type, is_nullable\n"
        "FROM information_schema.columns WHERE table_catalog = coalesce(\n"
        f"  (SELECT database_name FROM duckdb_databases() WHERE database_name = '{DUCKDB_PROJECT}'), current_database())\n"
        f"AND table_name <> '{LOADS_TABLE}' AND {_NOT_SYNALOG}\n"
        "ORDER BY table_schema, table_name, ordinal_position"
    )


def _sqlite_rows(fetch, only: Collection[str] | None = None) -> list[tuple]:
    # SQLite types values: a column's type is those of its values, all read.
    rows = []
    for table, kind in fetch(
        f"SELECT name, type FROM sqlite_master WHERE type IN ('table', 'view') AND name NOT IN ('{LOADS_TABLE}', 'sqlite_sequence') ORDER BY name"
    ):
        if only is not None and table not in only:
            continue
        name = '"' + table.replace('"', '""') + '"'
        try:
            for (column,) in fetch(f"SELECT name FROM pragma_table_info('{table.replace(chr(39), chr(39) * 2)}') ORDER BY cid"):
                quoted = '"' + column.replace('"', '""') + '"'
                types = fetch(f"SELECT DISTINCT typeof({quoted}) FROM {name} WHERE {quoted} IS NOT NULL")
                rows.append(("", table, column, " and ".join(sorted(type_ for (type_,) in types)), True))
        except Exception:  # noqa: BLE001 - each driver has its own
            if kind == "table":
                raise
            # A view over a table that is gone has no column to tell.
            rows = [row for row in rows if row[1] != table]
    return rows


def _psql_rows(fetch) -> list[tuple]:
    rows = fetch(_discover_sql("psql", None))
    fields: dict[str, list[tuple[str, str]]] = {}
    for record, name, type_ in fetch(
        f"SELECT format_type(t.oid, NULL), attname, {_PSQL_TYPE}\n"
        "FROM pg_type t JOIN pg_class c ON c.oid = typrelid JOIN pg_attribute ON attrelid = typrelid\n"
        "WHERE relkind = 'c' AND attnum > 0 AND NOT attisdropped ORDER BY t.oid, attnum"
    ):
        fields.setdefault(record, []).append((name, type_))

    # An enumeration or a domain may have the name of a type of another engine
    # (`string`, `long`): quoted, it is none that is known.
    own = {name for (name,) in fetch("SELECT format_type(oid, NULL) FROM pg_type WHERE typtype <> 'c'"
                                     " AND typcategory <> 'A' AND typnamespace <> 'pg_catalog'::regnamespace")}  # fmt: skip

    def written(type_: str) -> str:
        """A type with the fields of the records in it; none holds itself."""
        base = type_.rstrip("[]")
        if base in own:
            return f'"{base}"{type_[len(base) :]}'
        if base not in fields:
            return type_
        inside = ", ".join(f'"{name}" {written(of)}' for name, of in fields[base])
        return f"row({inside}){type_[len(base) :]}"

    return [(*row[:3], written(row[3]), *row[4:]) for row in rows]


def _catalog_rows(engine: str, fetch, connection: Mapping | None, only: Collection[str] | None = None) -> list[tuple]:
    if engine == "sqlite":
        read = partial(_sqlite_rows, only=only)
    else:
        read = {"databricks": _databricks_rows, "duckdb": _duckdb_rows, "psql": _psql_rows}.get(engine)
    rows = read(fetch) if read else fetch(_discover_sql(engine, connection))
    # Whether a column takes nulls is YES or NO, or 1 or 0 (ClickHouse).
    return [(*row[:4], str(row[4]).upper() in ("YES", "TRUE", "1")) for row in rows]


# ---------------------------------------------------------------------------
# The types of columns
# ---------------------------------------------------------------------------

_INTEGERS = (
    "tinyint smallint mediumint int integer bigint byteint int2 int4 int8 int16 int32 int64"
    " utinyint usmallint uinteger ubigint uint8 uint16 uint32 uint64 byte short long"
).split()
#: Numbers no other type holds: whole, and beyond 64 bits.
_LARGER = "hugeint uhugeint int128 int256 uint128 uint256".split()
_FLOATS = "float double real float4 float8 float16 float32 float64 bfloat16".split()
_DECIMALS = "decimal numeric bignumeric bigdecimal".split()
_TEXTS = "text varchar char character string bpchar fixedstring nvarchar nchar tinytext mediumtext longtext".split()
_TIMES = (
    "date date32 datetime datetime64 time timetz time_ns time64 timestamp timestamptz timestamp_s timestamp_ms"
    " timestamp_us timestamp_ns timestamptz_ns timestamp_ntz timestamp_ltz"
).split()
#: The whole of a type that holds no other: its name, its size, then what an
#: engine adds (`int(10) unsigned zerofill`, `timestamp(6) with time zone`).
SCALAR = re.compile(
    r"(\w+)(?: varying| precision)?(?:\s*\(([^()]*)\))?(?: unsigned)?(?: zerofill)?(?: with(?:out)? time zone)?(?: collate \w+)?"
)
_ELEMENT = re.compile(r"array\s*\((.*)\)|array\s*<(.*)>|(.*)\[\]|_(\w+)")
_RECORD = re.compile(r"(?:struct|row|tuple)\s*(?:\((.*)\)|<(.*)>)")
#: A field of a record: `a BIGINT`, `a:bigint`, `"a" bigint`, `` `a` Int64 ``.
_RECORD_FIELD = re.compile(r"""(["`]?)([a-z_]\w*)\1(?:\s*:\s*|\s+)(.+?)(?: not null)?(?: comment '.*')?""")


def split_fields(text: str) -> list[str]:
    """`text` at its commas, but for those within brackets or quotes."""
    parts, depth, quote = [""], 0, ""
    for c in text:
        if c == "," and not depth and not quote:
            parts.append("")
            continue
        parts[-1] += c
        if quote:
            quote = "" if c == quote else quote
        elif c in "\"'`":
            quote = c
        else:
            depth += (c in "([<{") - (c in ")]>}")
    return [part.strip() for part in parts]


def declared_type(stored: str) -> str | None:
    """The type Synalog declares of a column the database says is ``stored``
    (``DECIMAL(12,2)``, ``character varying``, ``Nullable(Int64)``); None
    without one (a JSON, an enumeration, a MySQL ``tinyint(1)``, which is a
    number or a boolean, an array of a fixed size), or that is not known here: a
    proof takes the type for granted. A record whose field has no such type, or a name that
    is not one here, has others: ``{a: Int, ...}``."""
    # The names of fields too: a program writes them so. ClickHouse describes a
    # record on several lines.
    name = " ".join((stored or "").lower().split())
    while wrapped := re.fullmatch(r"(?:nullable|lowcardinality)\((.*)\)", name):
        name = wrapped[1]
    if array := _ELEMENT.fullmatch(name):
        element = declared_type(next(filter(None, array.groups()), ""))
        return f"[{element}]" if element else None
    if record := _RECORD.fullmatch(name):
        types, others = {}, []
        for text in split_fields(record[1] or record[2] or ""):
            field = _RECORD_FIELD.fullmatch(text)
            type_ = field and declared_type(field[3])
            if type_ and field[2] not in types:
                types[field[2]] = type_
            else:
                others = ["..."]
        return f"{{{', '.join([f'{field}: {type_}' for field, type_ in types.items()] + others)}}}"
    if len(held := set(name.split(" and "))) > 1 and held <= {"integer", "real", "text", "blob"}:  # SQLite's values
        return "Float" if held == {"integer", "real"} else None
    scalar = SCALAR.fullmatch(name)
    if not scalar or name == "tinyint(1)":
        return None
    word, size = scalar.groups()
    if word in _LARGER:
        return "Num"
    if word in _INTEGERS:
        return "Int"
    if word in _FLOATS:
        return "Float"
    if word in _DECIMALS:
        digits, places = [*map(int, size.split(",")), 0][:2] if size else (0, 0)
        return f"Decimal({digits}, {places})" if digits and 0 <= places <= digits else "Num"
    if word in _TEXTS:
        return "Str"
    if word in ("bool", "boolean"):
        return "Bool"
    if word in _TIMES:
        return "Time"
    return None


# ---------------------------------------------------------------------------
# Formatting catalog rows into Synalog predicates
# ---------------------------------------------------------------------------

_PLAIN = re.compile(r"[a-z_][a-z0-9_]*")  # usable verbatim as a Synalog field/var
_IDENT = re.compile(r"[A-Za-z_][A-Za-z0-9_]*")  # usable as an explicit field name
RESERVED = frozenset(reserved_predicates())
_WORD_BOUNDARY = re.compile(r"(?<=[a-z0-9])(?=[A-Z])|(?<=[A-Z])(?=[A-Z][a-z])")


def _pascal(name: str) -> str:
    # `été` is `Ete`; a letter that has none of these in it is left out.
    parts = re.split(r"[^0-9A-Za-z]+", re.sub(r"[\u0300-\u036f]", "", unicodedata.normalize("NFKD", name)))
    return "".join(p[:1].upper() + p[1:] for p in parts if p)


def _predicate(schema: str, table: str) -> str:
    """The predicate of a table, ``Schema`` + ``Table``: with ``Table`` where
    its name gives none (`名前`), or one that is no predicate's (`2024_sales` →
    ``Table2024Sales``) or is Synalog's (`now` → ``NowTable``)."""
    name = _pascal(schema) + (_pascal(table) or "Table")
    if name[0].isdigit():
        name = f"Table{name}"
    return f"{name}Table" if name in RESERVED else name


def _table(schema: str, table: str) -> str | None:
    """A table as a program names it, in backticks unless it is all lowercase:
    ``Orders`` is a predicate, and a database may tell it from ``orders``. None
    for one that no program can name."""
    parts = [part for part in (schema, table) if part]
    name = ".".join(parts)
    if all(_PLAIN.fullmatch(part) for part in parts):
        return name
    return f"`{name}`" if not any("." in part for part in parts) and is_table_name(f"`{name}`") else None


def _distinct(names: list[str]) -> list[str]:
    """The names, numbered where the file of one would be that of another."""
    files = {file_name(name) for name in names}
    given: set[str] = set()
    found = []
    for name in names:
        n, distinct = 1, name
        while file_name(distinct) in (given if n == 1 else files | given):
            n += 1
            distinct = f"{name}{n}"
        given.add(file_name(distinct))
        found.append(distinct)
    return found


def file_name(predicate: str) -> str:
    """The file a predicate is defined in, without ``.l``: its name in
    snake_case (``PublicOrderItems`` → ``public_order_items``, ``SKUCount`` →
    ``sku_count``)."""
    return _WORD_BOUNDARY.sub("_", predicate).lower()


def table_description(table: str) -> str:
    """A table's description from its name, until someone writes a better
    one: ``public.order_items`` reads "Order items.", ``CustomerAccounts``
    "Customer accounts."."""
    name = table.split(".")[-1]
    words = re.sub(r"(?<=[a-z0-9])(?=[A-Z])", " ", name).replace("_", " ").replace("-", " ").split()
    text = " ".join(words).lower()
    return (text[:1].upper() + text[1:] + ".") if text else "A table of the database."


def _safe_var(column: str) -> str:
    var = re.sub(r"[^0-9A-Za-z]+", "_", column).strip("_").lower()
    if not var or var[0].isdigit():
        var = f"c_{var}".rstrip("_")
    return var


def _fields(columns: list[str]) -> dict[str, tuple[str, str]]:
    """Each column a program can name, with its field in the predicate and in
    the table, both on one variable: ``id:`` for both; ``UserId: userid`` for
    both, a capital being no shorthand; ``order_id:`` and
    ``` `Order ID`: order_id ```, a name only backticks hold."""
    found: dict[str, tuple[str, str]] = {}
    used = {column for column in columns if _PLAIN.fullmatch(column)}
    for column in columns:
        if _PLAIN.fullmatch(column):
            found[column] = (f"{column}:", f"{column}:")
        elif column.strip() and not re.search("[`\"\\n]", column):
            base = variable = _safe_var(column)
            n = 1
            while variable in used:  # one variable for two columns would join them
                n += 1
                variable = f"{base}_{n}"
            used.add(variable)
            if _IDENT.fullmatch(column):
                found[column] = (f"{column}: {variable}",) * 2
            else:
                found[column] = (f"{variable}:", f"`{column}`: {variable}")
    return found


class Table(NamedTuple):
    """One database table, as a predicate of the project."""

    name: str
    description: str
    order_by: str
    declaration: str


def tables(rows: list[tuple]) -> tuple[list[Table], list[str]]:
    """The tables of catalog rows ``(schema, table, column)``, followed by the
    column's type and whether it takes nulls when known, and a note for each
    column or table that cannot be represented.

    Rows are assumed grouped by table in column order, as the discovery
    queries return them. Predicate names are ``Schema`` + ``Table`` in PascalCase,
    with a numeric suffix on the rare collision, of the names or of their files.
    """
    columns_of: dict[tuple[str, str], list[str]] = {}
    types: dict[tuple[str, str], dict[str, str]] = {}
    for schema, table, column, *stored in rows:
        columns_of.setdefault((str(schema), str(table)), []).append(str(column))
        if stored and (type_ := declared_type(stored[0])):
            types.setdefault((str(schema), str(table)), {})[str(column)] = type_ if stored[1] else f"Required({type_})"

    found: list[Table] = []
    skipped: list[str] = []
    names = _distinct([_predicate(*of) for of in columns_of])
    for name, ((schema, table), columns) in zip(names, columns_of.items()):
        source = _table(schema, table)
        if source is None:
            skipped.append(f"# {schema}.{table}: no program can name this table, omitted: read it through a view with a name of letters, digits and _")
            continue
        fields = _fields(columns)
        dropped = [column for column in columns if column not in fields]
        if dropped:
            skipped.append(
                f"# {schema}.{table}: skipped column(s) no program can name: "
                + ", ".join(dropped)
            )
        if not fields:
            skipped.append(f"# {schema}.{table}: no representable columns, omitted.")
            continue
        head, body = (", ".join(side) for side in zip(*fields.values()))
        typed = [
            f"{variable.partition(':')[2].strip() or column} ~ {types[schema, table][column]}"
            for column, (_, variable) in fields.items()
            if column in types.get((schema, table), ())
        ]
        first = head.split(":")[0]
        found.append(
            Table(
                name=name,
                description=table_description(table),
                order_by=f'@OrderBy({name}, "{first}");',
                declaration=f"{name}({head}) :- {source}({body})" + (f",\n  {', '.join(typed)};" if typed else ";"),
            )
        )
    return found, skipped


def predicates(engine: str, rows: list[tuple]) -> str:
    """Format catalog rows ``(schema, table, column)`` as the declarations of
    their tables, each after a ``##`` description and its ``@OrderBy``."""
    found, skipped = tables(rows)
    lines = [
        f"# Tables — generated by `synalog discover {engine}`"
        f" ({len(found)} tables).",
    ]
    for table in found:
        lines += ["", f"## {table.description}", table.order_by, table.declaration]
    if skipped:
        lines.append("")
        lines.extend(skipped)
    return "\n".join(lines) + "\n"


def _yaml_string(text: str) -> str:
    """``text`` as a YAML scalar: quoted when plain YAML would misread it."""
    plain = re.fullmatch(r"[A-Za-z0-9][^:#\n]*", text) and not text.endswith(" ")
    return text if plain else '"' + text.replace("\\", "\\\\").replace('"', '\\"') + '"'


def _front_matter_block(text: str) -> str | None:
    """The front matter opening ``text``, with its ``---`` lines, if any."""
    lines = text.splitlines(keepends=True)
    if lines and lines[0].rstrip() == "---":
        for i, line in enumerate(lines[1:], 1):
            if line.rstrip() == "---":
                return "".join(lines[: i + 1])
    return None


def write_tables(folder: str | Path, found: list[Table]) -> dict[str, list[str]]:
    """Write one file per table, ``<folder>/<name>.l`` (the predicate in
    snake_case): front matter, then the table's ``@OrderBy`` and declaration.

    A table file that exists keeps its front matter as written — a description,
    keywords, ``locked`` written by hand — and only its declaration is
    regenerated. Returns the tables ``written``, and the table files the
    database no longer has (``gone``, by file name): kept, since the project's
    entities and relationships may import them. A file named before the snake_case convention
    (``PublicOrders.l``) gives its front matter to its new one and goes.
    """
    folder = Path(folder)
    folder.mkdir(parents=True, exist_ok=True)
    on_disk = {p.name for p in folder.glob("*.l")}  # as named: a disk may ignore case
    written = set()
    for table in found:
        path = folder / f"{file_name(table.name)}.l"
        legacy = folder / f"{table.name}.l"
        source = legacy if legacy.name in on_disk else path if path.name in on_disk else None
        previous = _front_matter_block(source.read_text()) if source else None
        front = previous or (
            f"---\nname: {table.name}\ndescription: {_yaml_string(table.description)}\n---\n"
        )
        if source == legacy and legacy.name != path.name:
            legacy.unlink()
        path.write_text(f"{front}{table.order_by}\n{table.declaration}\n")
        written.add(path.name)
    gone = sorted(p.name for p in folder.glob("*.l") if p.name not in written)
    return {"written": [table.name for table in found], "gone": gone}


def discover(engine: str, connection: Mapping | None = None, fetch=None) -> str:
    """Connect, read the catalog, and return the declarations of its tables."""
    return predicates(engine, catalog(engine, connection, fetch))


def catalog(
    engine: str, connection: Mapping | None = None, fetch=None, only: Collection[str] | None = None
) -> list[tuple]:
    """Connect and read the catalog rows ``(schema, table, column, type,
    nullable)``.

    ``connection`` is the project's (``synalog.project.resolve``). ``fetch``
    is an optional ``sql -> rows`` executor; when omitted, queries run through
    :func:`synalog.runners.run_sql` on the connection. Tests inject one to
    drive discovery against a runner of their choice. ``only`` names the tables
    that matter, if not all: SQLite reads the others' values for nothing.
    """
    if engine not in DISCOVERABLE and fetch is None:
        raise RunnerUnavailable(
            f"'{engine}' cannot be discovered; engines with a catalog: "
            + ", ".join(DISCOVERABLE)
        )
    if fetch is None:
        _require_connection(engine, connection)

        def fetch(sql: str):
            return run_sql(engine, sql, connection)[1]

    return _catalog_rows(engine, fetch, connection, only)
