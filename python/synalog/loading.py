# License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

"""Loading data files into the database of a project (`synalog load`).

A project without a server keeps its data in a file at its root,
``data.duckdb`` or ``data.sqlite``: each data file becomes a table there,
once, and every command then reads the database as it would any other. What
was loaded from where is written in the database too, in ``_synalog_loads``,
so that a file loaded again replaces its table and no other, and a file that
changed since is noticed.
"""

from __future__ import annotations

import os
import re
import shlex
import sqlite3
from collections.abc import Iterator, Sequence
from pathlib import Path
from typing import NamedTuple

from .runners import _DUCKDB_READERS, LOADS_TABLE, Session, _extension, _load_sqlite, _quote

_TABLE = re.compile(r"[a-z][a-z0-9_]*")  # as a program writes one


class Source(NamedTuple):
    """A file to load; `named`, when its table was named on purpose."""

    table: str
    path: Path
    named: bool


def sources(arguments: Sequence[str]) -> list[Source]:
    """The files of the command's arguments, ``FILE`` or ``TABLE=FILE``: a
    file not named makes the table of its name. Raises ValueError for one that
    cannot, or that two would make."""
    found: dict[str, Source] = {}
    for argument in arguments:
        table, given, path = argument.partition("=")
        if not given or os.path.isfile(argument):
            table, given, path = Path(argument).stem, "", argument
        if not os.path.isfile(path):
            raise ValueError(f"no such file: {path} (check the path, relative to the current directory)")
        _extension(path)
        name_it = f"synalog load NAME={shlex.quote(path)}"
        if not _TABLE.fullmatch(table):
            raise ValueError(
                f"'{table}' cannot name a table (a lowercase letter, then lowercase letters, digits and _):"
                f" name the table of this file, {name_it}"
            )
        source = Source(table, Path(path).resolve(), bool(given))
        other = found.setdefault(table, source)
        if other.path != source.path:
            raise ValueError(f"{os.path.relpath(other.path)} and {path} would both be the table '{table}': name one, {name_it}")
    return list(found.values())


def load(database: Path, engine: str, files: Sequence[Source]) -> dict[str, int]:
    """Load `files` as tables of `database`, a file of `engine` created if
    missing: all of them, or none when one fails. The rows of each table."""
    new = not database.exists()
    conn = _open(database, engine)
    try:
        conn.execute("BEGIN")
        try:
            conn.execute(f"CREATE TABLE IF NOT EXISTS {LOADS_TABLE} (name TEXT, path TEXT, size BIGINT, modified BIGINT)")
            rows = {source.table: _load(conn, database, engine, source) for source in files}
            conn.execute("COMMIT")
        except BaseException:
            conn.execute("ROLLBACK")
            raise
    except BaseException:
        conn.close()
        if new:
            database.unlink(missing_ok=True)
        raise
    conn.close()
    return rows


def _open(database: Path, engine: str):
    if engine == "sqlite":
        return sqlite3.connect(database, isolation_level=None)
    import duckdb

    return duckdb.connect(str(database))


def _load(conn, database: Path, engine: str, source: Source) -> int:
    table, path, named = source
    tables = (
        "SELECT name FROM sqlite_master WHERE type IN ('table', 'view')"
        if engine == "sqlite"
        else "SELECT table_name FROM information_schema.tables WHERE table_schema = 'main' AND table_catalog = current_database()"
    )
    # Both engines ignore the case of a name: `orders` is the table `Orders`.
    there = next((name for (name,) in conn.execute(tables).fetchall() if name.lower() == table), None)
    if there is not None:
        loaded = conn.execute(f"SELECT path FROM {LOADS_TABLE} WHERE name = ?", [table]).fetchone()
        name_it = f"synalog load NAME={shlex.quote(os.path.relpath(path))}"
        if loaded is None:
            raise ValueError(f"{database.name} has a table '{there}' that no file was loaded into: give this file another name, {name_it}")
        before = _absolute(database, loaded[0])
        if before != path and before.exists() and not named:
            raise ValueError(
                f"the table '{table}' was loaded from {os.path.relpath(before)}: give this file another name, {name_it},"
                f" or replace the table, synalog load {table}={shlex.quote(os.path.relpath(path))}"
            )
    stat = path.stat()  # before it is read: a change meanwhile is one since
    if engine == "sqlite":
        _load_sqlite(conn, table, str(path))
    else:
        conn.execute(f"CREATE OR REPLACE TABLE {_quote(table)} AS SELECT * FROM {_DUCKDB_READERS[_extension(str(path))]}(?)", [str(path)])
    try:  # as a program reads it, without quotes
        rows = conn.execute(f"SELECT COUNT(*) FROM {table}").fetchone()[0]
    except Exception as e:  # noqa: BLE001 - each driver has its own
        raise ValueError(f"'{table}' is a word of SQL: name the table of this file, synalog load NAME={shlex.quote(os.path.relpath(path))}") from e
    inside = path.is_relative_to(database.parent)
    conn.execute(f"DELETE FROM {LOADS_TABLE} WHERE name = ?", [table])
    conn.execute(
        f"INSERT INTO {LOADS_TABLE} VALUES (?, ?, ?, ?)",
        [table, path.relative_to(database.parent).as_posix() if inside else str(path), stat.st_size, stat.st_mtime_ns],
    )
    return rows


def _absolute(database: Path, path: str) -> Path:
    return database.parent / path  # an absolute path stays itself


def changed(database: Path, s: Session) -> Iterator[str]:
    """What to say of each file modified since it was loaded. One that is gone
    has nothing newer to load."""
    try:
        loaded = s.run(f"SELECT name, path, size, modified FROM {LOADS_TABLE} ORDER BY name")[1]
    except Exception:  # noqa: BLE001 - each driver has its own: nothing was loaded there
        return
    for table, path, size, modified in loaded:
        try:
            stat = _absolute(database, path).stat()
        except OSError:
            continue
        if (stat.st_size, stat.st_mtime_ns) != (size, modified):
            path = os.path.relpath(_absolute(database, path))
            yield f"{path} was modified since it was loaded: load it again, synalog load {table}={shlex.quote(path)}"
