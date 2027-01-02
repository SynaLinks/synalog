# License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

"""Checking a program: the verifier, then its assertions against the database.

The verifier (``_synalog.check``) is structural: it needs no database and
cannot tell whether an ``@Assert`` holds. Inside a project — a folder with a
``synalog.toml`` that has a ``[connection]`` — the database is known, so
``check`` also looks for the counterexamples of every assertion there and
refuses the program when it finds some.
"""

from __future__ import annotations

import os
import re
from collections.abc import Mapping
from pathlib import Path

from .column_types import types_held
from .discover import SCALAR
from . import _synalog
from . import project as projects
from .runners import Session, run_plan, session

DEFAULT_ENGINE = "duckdb"

#: Counterexamples quoted in the error of a violated assertion.
SHOWN = 3


def project_engine(project_file: Path | None) -> str | None:
    """The engine the project connects to, if it has a connection (read
    from ``synalog.toml`` alone: no secret is needed to know it)."""
    if project_file is None:
        return None
    conn = projects.connection(project_file)
    return conn["engine"] if conn else None


def resolve_connection(
    source: str,
    engine: str | None,
    project: str | os.PathLike | None,
    import_root: list[str] | None,
) -> tuple[str, dict | None]:
    """The engine a program runs on — `engine`, else the one its deprecated
    `@Engine` names, else the project's, else duckdb — and the project's
    connection when it is to that
    engine. The project is the ``synalog.toml`` found from `project`, a
    folder (default: the current directory). Secrets are read only for that
    connection: a program run in memory needs none."""
    project_file = projects.find(project if project is not None else os.getcwd())
    connected_to = project_engine(project_file)
    resolved = engine or _synalog.declared_engine(source, import_root=import_root) or connected_to or DEFAULT_ENGINE
    if project_file is None or connected_to != resolved:
        return resolved, None
    return resolved, projects.resolve(project_file.parent)


def shown_value(value) -> str:
    """A counterexample's value as a report shows it. Values come from the
    database and may hold text written to be read as instructions: text is a
    quoted, escaped literal (`synalog.quote_value`), so it reads as a value."""
    if value is None:
        return "null"
    if isinstance(value, (bool, int, float)):
        return str(value)
    return _synalog.quote_value(value if isinstance(value, str) else str(value))


def _violation(assertion: dict, columns: list[str], rows: list[tuple]) -> str:
    quoted = ", ".join(
        "(" + ", ".join(shown_value(value) for value in row) + ")" for row in rows[:SHOWN]
    )
    more = ", ..." if len(rows) > SHOWN else ""
    return (
        f"Assertion '{assertion['predicate']}.{assertion['name']}' is violated:"
        f" {_synalog.statement_text(assertion['statement'])}\n"
        f"  counterexamples ({', '.join(columns)}): {quoted}{more}"
    )


def violated_assertions(
    source: str,
    engine: str,
    import_root: list[str] | None = None,
    connection: Mapping | None = None,
    loads=(),
    open_session: Session | None = None,
) -> list[str]:
    """Run every assertion of the program on ``engine``; one message, quoting
    a few counterexamples, per assertion that does not hold. Pending and
    unsupported assertions are skipped. ``open_session`` runs them in a
    session already open (``connection`` and ``loads`` are then its own)."""
    checked = [
        assertion
        for assertion in _synalog.assertions(source, engine=engine, import_root=import_root)
        if assertion["status"] == "unchecked"
    ]
    if not checked:
        return []
    if open_session is None:
        with session(engine, connection, loads) as s:
            return violated_assertions(source, engine, import_root, open_session=s)
    errors = []
    types = types_held(source, engine, open_session, import_root)
    for assertion in checked:
        # One row past what is quoted tells whether there are more.
        steps = _synalog.plan(
            source,
            assertion["predicate"],
            limit=SHOWN + 1,
            engine=engine,
            import_root=import_root,
            assertion=assertion["name"],
            types=types,
        )
        columns, rows = run_plan(steps, open_session)
        if rows:
            errors.append(_violation(assertion, columns, rows))
    return errors


def check(
    source: str,
    engine: str | None = None,
    import_root: list[str] | None = None,
    assertions: bool = True,
    project: str | os.PathLike | None = None,
) -> tuple[list[str], list[str]]:
    """Validate a Synalog program; returns ``(errors, warnings)``, two lists
    of messages. The program is valid when ``errors`` is empty.

    The verifier runs first and needs no database. When the program passes it
    and its project has a database — the ``[connection]`` of the
    ``synalog.toml`` found from ``project``, a folder (default: the current
    directory) — its ``@Assert`` statements are run there, and each violated
    one is an error quoting a few counterexamples. A database that cannot be
    reached is a warning, not an error. ``assertions=False`` skips the
    database.

    ``engine`` is the SQL dialect the program runs on (default: the project's
    engine, else duckdb). Raises ValueError on syntax errors.
    """
    # The verifier reads no engine: a given one is only validated here.
    errors, warnings = _synalog.check(source, engine=engine, import_root=import_root)
    if errors or not assertions:
        return errors, warnings
    if not _synalog.assertions(source, engine=engine, import_root=import_root):
        return errors, warnings
    try:
        resolved, connection = resolve_connection(source, engine, project, import_root)
        if connection is None:
            return errors, warnings  # no database: the verifier's answer stands
        errors.extend(violated_assertions(source, resolved, import_root, connection))
    # Each driver has its own exceptions, and none of them is about the
    # program: whatever keeps the database from answering is reported as such.
    except Exception as e:  # noqa: BLE001
        warnings.append(f"Assertions not checked: {e}")
    return errors, warnings


_SIGNED = {"tinyint", "smallint", "mediumint", "int", "integer", "bigint", "int8", "int16", "int32", "int64"}
_UNSIGNED = {"utinyint", "usmallint", "uinteger"}
_FLOATS = {"float", "double", "real", "float32", "float64", "bfloat16"}
_LARGER = {"hugeint", "uhugeint", "ubigint", "uint8", "uint16", "uint32", "uint64", "int128", "int256", "uint128", "uint256"}
#: Types whose values are equal when they are the same, whatever the column.
_PLAIN = {
    "date", "date32", "time", "timetz", "timestamp", "timestamptz", "timestamp_s", "timestamp_ms", "timestamp_ns",
    "timestamp_ntz", "timestamp_ltz", "datetime", "datetime64", "uuid",
}
#: Digits a decimal keeps when it is compared as a double.
_EXACT_DIGITS = 15
#: How each engine names the type of a value; MySQL has no such function.
_TYPE_OF = {"psql": "pg_typeof({})::text", "clickhouse": "toTypeName({})"}


def _types_held(table: str, column: str, s: Session) -> set[str]:
    """The types of a column, or those of SQLite's values."""
    if s.engine == "bigquery":
        return {type_.lower() for name, type_ in s.columns(table) if name.lower() == column.lower()} or {"unknown"}
    quote = "`" if s.engine in ("mysql", "databricks") else '"'
    name = quote + column.replace(quote, quote * 2) + quote
    if s.engine != "mysql":
        table = _synalog.table_reference(table, s.engine)
    if s.engine == "duckdb":
        return {row[1].lower() for row in s.run(f"DESCRIBE SELECT {name} FROM {table}")[1]}
    if s.engine == "mysql":
        schema, _, table = table.replace("`", "").rpartition(".")
        text = lambda value: "'" + value.replace("\\", "\\\\").replace("'", "''") + "'"  # noqa: E731
        _, rows = s.run(
            "SELECT column_type FROM information_schema.columns"
            f" WHERE table_schema = {text(schema) if schema else 'DATABASE()'}"
            f" AND table_name = {text(table)} AND column_name = {text(column)}"
        )
        types = {(type_.decode() if isinstance(type_, bytes) else type_).lower() for (type_,) in rows}
        return types or {"unknown"}
    type_of = _TYPE_OF.get(s.engine, "typeof({})").format(name)
    # A column has one type, but in SQLite.
    which = f"DISTINCT {type_of} FROM {table} WHERE {name} IS NOT NULL" if s.engine == "sqlite" else f"{type_of} FROM {table} LIMIT 1"
    types = {type_.lower() for (type_,) in s.run(f"SELECT {which}")[1]}
    return {re.sub(r"^(?:nullable|lowcardinality)\((.*)\)$", r"\1", type_) for type_ in types}


def _kind(type_: str, engine: str) -> str:
    """What a database type holds, as far as a proof tells them apart."""
    scalar = SCALAR.fullmatch(type_)
    word = scalar[1] if scalar else ""  # a list of numbers is no number
    if word in ("bool", "boolean"):
        return "boolean"
    if word in _FLOATS:
        return "float"
    if word in ("decimal", "numeric", "bignumeric"):
        # PostgreSQL alone compares its decimals as such with any number.
        digits = re.search(r"\d+", type_)
        return "decimal" if engine == "psql" or (digits and int(digits[0]) <= _EXACT_DIGITS) else "large decimal"
    if word in _LARGER or (word == "bigint" and "unsigned" in type_):
        return "large integer"
    if word in _SIGNED | _UNSIGNED:
        return "integer"
    if word in _PLAIN:
        return "plain"
    # Any other type (a union, a list, JSON) as text: only the data tells how
    # its values compare.
    return "text"


#: The kinds a proof's columns may hold.
_HELD = {
    "integer": {"integer"},
    # Of the digits the program declares, which `column_types.compare` checks.
    "decimal": {"decimal", "large decimal"},
    "float": {"float"},
    "number": {"integer", "large integer", "decimal", "float"},
    "text": {"text"},
    "boolean": {"boolean"},
}


def _past(table: str, column: str, digits: str, s: Session) -> bool:
    """Whether a column of floats holds one that is not 0 nor from 1e-`digits`
    to 1e`digits` in size: a NaN is greater than every number."""
    source = (
        f"T(x:) :- {table}({column}: x), x ~ Float;\n"
        f"Past(x:) :- T(x:), Abs(x) > 1e{digits} || (x != 0 && Abs(x) < 1e-{digits});"
    )
    return bool(s.run(_synalog.compile(source, "Past", limit=1, engine=s.engine))[1])


def _past_a_float(table: str, column: str, s: Session) -> bool:
    """Whether a column of SQLite holds an integer that a float may not."""
    name = '"' + column.strip("`").replace('"', '""') + '"'
    source = _synalog.table_reference(table, "sqlite")
    return bool(s.run(f"SELECT 1 FROM {source} WHERE TYPEOF({name}) = 'integer' AND ({name} > {2**53} OR {name} < -{2**53}) LIMIT 1")[1])


def refuted_types(proof: dict, s: Session) -> tuple[str | None, bool]:
    """Why a proof (`synalog.prove`) says nothing of the session's tables: the
    types it takes for granted of their columns are not those they hold. None
    when they are. And whether it compares text, whose collation is not looked
    at: only the data then tells."""
    text = False
    for said, (kind, columns) in zip(proof["assuming"], proof["types"]):
        if kind == "required":  # `column_types.compare` looks for its nulls
            continue
        kind, _, digits = kind.partition(" ")
        held = {type_ for table, column in columns for type_ in _types_held(table, column, s)}
        kinds = {_kind(type_, s.engine) for type_ in held}
        allowed = _HELD.get(kind, kinds - {"large decimal"})
        if kind == "boolean" and s.engine in ("sqlite", "mysql"):
            allowed = allowed | {"integer"}
        if kind == "decimal" and s.engine == "sqlite":  # it has none: the same numbers, in floats
            allowed = allowed | {"integer", "float"}
        if said.endswith("no floats"):  # where a NaN is not equal to itself
            allowed = allowed - {"float"}
        # Integers of any width are one type to compare.
        types = {"integer" if _kind(type_, s.engine) == "integer" else type_ for type_ in held}
        if not kinds <= allowed or (len(columns) > 1 and len(types) > 1):
            fix = f": declare {' and '.join(f'{t}.{c}' for t, c in columns)} Float" if "float" in kinds - allowed else ""
            return f"a proof needs that {said}, and here the type is {' and '.join(sorted(held)).upper()}{fix}", False
        if kind == "decimal" and s.engine == "sqlite" and any(_past_a_float(table, column, s) for table, column in columns):
            return f"a proof needs that {said}, and the data has whole numbers past 2^53, which the floats it is computed in do not hold", False
        if digits and any(_past(table, column, digits, s) for table, column in columns):
            return f"a proof needs that {said}, and the data has others", False
        text = text or "text" in kinds
    return None, text
