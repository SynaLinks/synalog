# License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

"""The types of a database's columns as Synalog declares them, and whether a
program's declarations (`amount ~ Decimal(12, 2)`) are those of the database.

`synalog introspect` writes the first; `synalog verify` checks the second.
"""

from __future__ import annotations

import re
from collections.abc import Mapping

from . import _synalog
from .introspect import catalog, declared_type, split_fields
from .runners import Session

_DECIMAL = re.compile(r"Decimal\((\d+), (\d+)\)")

#: What SQLite may hold in a column of each type: it types values, not columns.
_SQLITE_HOLDS = {
    "Int": {"integer"},
    "Float": {"integer", "real"},
    "Num": {"integer", "real"},
    "Str": {"text"},
    "Bool": {"integer"},
    "Time": {"integer", "real", "text"},
}


#: Where a NaN is not equal to itself, or -0.0 not always to 0.0: the SQL then
#: depends on which columns are floats.
_FLOATS_APART = ("clickhouse", "trino", "presto", "databricks", "mysql")

#: The unsigned integers of MySQL, DuckDB and ClickHouse, where a type ends: a
#: record's field may have the name of a type.
_UNSIGNED = re.compile(r"\b(?:\w*int(?:\(\d+\))? unsigned(?: zerofill)?|U(?:TINYINT|SMALLINT|INTEGER|BIGINT)|UInt(?:8|16|32|64))(?=\s*(?:[,)\[]|$))")

#: PostgreSQL's arrays of several dimensions, no lists of lists: read as such.
#: `to_regclass` gives null of a name that is no table's, where a cast fails.
_GRIDS = (
    "SELECT attname, repeat('_', attndims - 1) || typname FROM pg_attribute JOIN pg_type ON pg_type.oid = atttypid"
    " WHERE attrelid = to_regclass('{}') AND attnum > 0 AND attndims > 1"
)


def tables_read(source: str, engine: str, import_root=None) -> set[str]:
    """The tables a program reads whose columns' types its SQL depends on."""
    if engine not in (*_FLOATS_APART, "psql", "duckdb"):  # DuckDB's ROUND takes no text
        return set()
    reads = _synalog.dependencies(source, import_root=import_root)
    return {name for names in reads.values() for name in names} - reads.keys()


def types_held(source: str, engine: str, s: Session, import_root=None) -> dict[str, dict[str, str | tuple[str, str]]]:
    """The types of the columns of the tables a program reads, as `plan` takes
    them for those it does not declare: by table, then by column. Only where
    the SQL depends on them. With that of a column holding unsigned integers,
    the SQL type it is read as: the same, of signed ones."""
    held = {}
    for table in tables_read(source, engine, import_root):
        name = table.strip("`")
        try:
            rows = s.run(_GRIDS.format(name.replace("'", "''")) if engine == "psql" else f"DESCRIBE {name}")[1]
        # Each driver has its own exceptions. A table that cannot be described
        # is read as declared; the query itself says what is wrong with it.
        except Exception:  # noqa: BLE001
            continue
        types = {}
        for row in rows:
            if type_ := declared_type(row[1]):
                signed = _UNSIGNED.sub("Int64" if engine == "clickhouse" else "BIGINT", row[1])
                types[row[0]] = type_ if signed == row[1] else (type_, signed)
        if types:
            held[table] = types
    return held


def _fits(declared: str, actual: str) -> bool:
    """Whether every value of the type `actual` is one of `declared`."""
    if declared.startswith("[") and actual.startswith("["):
        return _fits(declared[1:-1], actual[1:-1])
    if declared.startswith("{") and actual.startswith("{"):
        # Every field, unless it says it has others: records are compared by all.
        fields, its_fields = (
            dict(re.split(r"\s*:\s*", f, maxsplit=1) if f != "..." else (f, f) for f in split_fields(t[1:-1])) for t in (declared, actual)
        )
        others = fields.pop("...", None)
        return (others or fields.keys() == its_fields.keys()) and all(
            name in its_fields and _fits(of, its_fields[name]) for name, of in fields.items()
        )
    sizes = _DECIMAL.fullmatch(declared), _DECIMAL.fullmatch(actual)
    if all(sizes):
        (digits, places), (its_digits, its_places) = (map(int, size.groups()) for size in sizes)
        return its_places <= places and its_digits - its_places <= digits - places
    if declared == "Num":
        return actual in ("Num", "Int", "Float") or bool(sizes[1])
    return declared == actual


def _has_null(declared: dict, engine: str, s: Session) -> bool:
    source = f"T(x:) :- {declared['table']}({declared['column']}: x);\nNulls(x:) :- T(x:), x is null;"
    return bool(s.run(_synalog.compile(source, "Nulls", limit=1, engine=engine))[1])


def _in_catalog(table: str, rows: list[tuple], connection: Mapping | None) -> list[tuple]:
    """The catalog's rows of a table as a program names it, its schema given
    or not; none when there is no such table, or several."""
    schema, _, name = table.strip("`").rpartition(".")
    schema = schema.rpartition(".")[2] or (connection or {}).get("schema")
    found = [row for row in rows if row[1] == name and (not schema or row[0] in (schema, ""))]
    return found if len({row[0] for row in found}) == 1 else []


def compare(
    source: str, engine: str, s: Session, connection: Mapping | None = None, import_root=None, only=()
) -> tuple[int, list[str], list[str]]:
    """The declared types of a program's tables against the session's
    database: how many match, those that do not, and those that cannot be
    compared. `only` names the predicates whose tables matter, if not all."""
    declarations = _synalog.declared_types(source, import_root)
    if only:
        reads = _synalog.dependencies(source, import_root=import_root)
        needed, next_ = set(), list(only)
        while next_:
            name = next_.pop()
            if name not in needed:
                needed.add(name)
                next_ += reads.get(name, [])
        declarations = [d for d in declarations if d["predicate"] in needed]
    if not declarations:
        return 0, [], []
    try:
        rows = catalog(engine, connection, fetch=lambda sql: s.run(sql)[1])
    # Each driver has its own exceptions. A user who may read the tables but not
    # the catalog still has the assertions checked.
    except Exception as e:  # noqa: BLE001
        return 0, [], [f"The declared types are not compared: the database's catalog cannot be read ({e})"]
    matching, wrong, unknown = 0, [], []
    for d in declarations:
        what = f"{d['predicate']}.{d['column']}"
        columns = {row[2]: row[3:] for row in _in_catalog(d["table"], rows, connection)}
        if not columns:
            unknown.append(f"{what} ~ {d['type']} is not compared: the database's catalog has no one table '{d['table']}'")
            continue
        column = d["column"].strip("`")
        if column not in columns:
            wrong.append(f"{what} is declared {d['type']}, and table '{d['table']}' has no column '{d['column']}': fix its name")
            continue
        stored, nullable = columns[column]
        required = re.fullmatch(r"Required\((.*)\)", d["type"])
        declared = required[1] if required else d["type"]
        if engine == "sqlite":
            holds = _SQLITE_HOLDS.get(declared)
            compared = holds is not None
            fits = compared and set(stored.split(" and ")) - {""} <= holds
        else:
            actual = declared_type(stored)
            # No catalog says whether what a list or a record holds takes nulls.
            compared = actual is not None and "Required(" not in declared
            # Nor what the fields it has no type for are.
            compared = compared and ("..." not in actual or "..." in declared)
            fits = compared and _fits(declared, actual)
        if compared and not fits:
            instead = declared_type(stored)
            fix = f"declare it {f'Required({instead})' if required else instead}, or change the column" if instead else "change the column"
            wrong.append(f"{what} is declared {declared}, and the database has {stored}: {fix}")
        elif required and nullable and _has_null(d, engine, s):
            wrong.append(f"{what} is declared Required, and has nulls: declare it {declared}, or remove them")
        elif not compared:
            unknown.append(f"{what} ~ {d['type']} is not compared with the database's type, {stored or 'unknown'}")
        else:
            matching += 1
    return matching, wrong, unknown
