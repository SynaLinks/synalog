# License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

"""Compiling to SQL for the database the program runs on.

The SQL of some operations depends on the types of the columns they read
(`~` on a NaN, an unsigned integer, a number in a text). Inside a project, a
folder with a ``synalog.toml`` that has a ``[connection]``, the database is
known, so its tables are described first, as `execute` does: both give the
same SQL. No data is read, and a program that reads no table connects to
nothing.

`types`, on each function, gives the types instead, as `plan` takes them:
the database is then left alone (``types={}`` compiles offline).
"""

from __future__ import annotations

import os

from . import _synalog
from .checking import resolve_connection
from .column_types import tables_read, types_held
from .runners import session


def _known(source, engine, import_root, types, project) -> dict:
    """The arguments that say what the program is compiled for."""
    if types is None:
        resolved, connection = resolve_connection(source, engine, project, import_root)
        if connection is not None:
            engine = resolved
            if tables_read(source, engine, import_root):
                with session(engine, connection) as s:
                    types = types_held(source, engine, s, import_root)
    return {"engine": engine, "import_root": import_root, "types": types}


def compile(
    source: str,
    predicate: str,
    limit: int | None = None,
    offset: int | None = None,
    engine: str | None = None,
    import_root: list[str] | None = None,
    types: dict | None = None,
    project: str | os.PathLike | None = None,
) -> str:
    """Compile one predicate to SQL.

    `limit`/`offset` paginate the result; `limit` is combined with the
    program's `@Limit` as min(limit, @Limit). The database is the
    ``[connection]`` of the ``synalog.toml`` found from `project`, a folder
    (default: the current directory), when it is to the engine the program
    runs on: `engine`, else the project's, else duckdb. Raises ValueError on
    an invalid program, and the driver's errors.
    """
    known = _known(source, engine, import_root, types, project)
    return _synalog.compile(source, predicate, limit=limit, offset=offset, **known)


def compile_many(
    source: str,
    predicates: list[str],
    limit: int | None = None,
    offset: int | None = None,
    engine: str | None = None,
    import_root: list[str] | None = None,
    types: dict | None = None,
    project: str | os.PathLike | None = None,
) -> dict[str, str]:
    """`compile` for several predicates, the program built once for them all;
    ``{predicate: sql}``."""
    known = _known(source, engine, import_root, types, project)
    return _synalog.compile_many(source, predicates, limit=limit, offset=offset, **known)


def compile_all(
    source: str,
    engine: str | None = None,
    import_root: list[str] | None = None,
    types: dict | None = None,
    project: str | os.PathLike | None = None,
) -> dict[str, str]:
    """`compile` for every predicate the program defines; ``{predicate: sql}``."""
    return _synalog.compile_all(source, **_known(source, engine, import_root, types, project))


def search(
    source: str,
    predicate: str,
    pattern: str,
    limit: int | None = None,
    offset: int | None = None,
    engine: str | None = None,
    import_root: list[str] | None = None,
    types: dict | None = None,
    project: str | os.PathLike | None = None,
) -> str:
    """`compile`, keeping only the rows where some column, as text, matches
    the regular expression `pattern` (the engine's own, not a SQL LIKE
    pattern). `limit`/`offset` apply to the rows kept."""
    known = _known(source, engine, import_root, types, project)
    return _synalog.search(source, predicate, pattern, limit=limit, offset=offset, **known)


def counterexamples(
    source: str,
    predicate: str,
    name: str,
    limit: int | None = None,
    offset: int | None = None,
    engine: str | None = None,
    import_root: list[str] | None = None,
    types: dict | None = None,
    project: str | os.PathLike | None = None,
) -> str:
    """Compile the search for the counterexamples of the assertion `name` of
    `predicate`, as `compile`: it holds on a database when the query returns
    no row there. Raises ValueError if there is no such assertion, or if it is
    pending or cannot be checked."""
    known = _known(source, engine, import_root, types, project)
    return _synalog.counterexamples(source, predicate, name, limit=limit, offset=offset, **known)


def counterexamples_all(
    source: str,
    assertions: list[tuple[str, str]] | None = None,
    limit: int | None = None,
    offset: int | None = None,
    engine: str | None = None,
    import_root: list[str] | None = None,
    types: dict | None = None,
    project: str | os.PathLike | None = None,
) -> dict[tuple[str, str], str]:
    """`counterexamples` for several assertions, the program built once for
    them all; ``{(predicate, name): sql}``. `assertions` lists the
    ``(predicate, name)`` pairs, by default all that can be checked."""
    known = _known(source, engine, import_root, types, project)
    return _synalog.counterexamples_all(source, assertions, limit=limit, offset=offset, **known)
