# License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

"""The project file, ``synalog.toml``: which database a project runs on.

A project is a folder of ``.l`` files with a ``synalog.toml`` at its root.
Its ``[connection]`` table names the engine and its connection details as
plain fields — no connection string to percent-encode — and is meant to be
committed, so everyone working on the project targets the same database::

    [connection]
    engine = "psql"
    host = "db.example.com"
    port = 5432
    database = "sales"
    user = "analyst"
    schema = "public"

Secrets never go in the file: each comes from the environment, usually the
project's git-ignored ``.env`` (which synalog loads), under
``SYNALOG_<ENGINE>_<FIELD>`` — ``SYNALOG_PSQL_PASSWORD``,
``SYNALOG_DATABRICKS_ACCESS_TOKEN`` — or, for BigQuery's service-account key,
the standard ``GOOGLE_APPLICATION_CREDENTIALS`` (a path to the key file).

A project whose data is in files has them in a database at its root instead,
which ``synalog load`` makes: ``engine = "duckdb"``, ``path = "data.duckdb"``.

``ENGINES`` is the one description of every engine's fields: the CLI
reads it, and applications (a connection form) can render it.
"""

from __future__ import annotations

import json
import os
import sys
from collections.abc import Mapping
from dataclasses import asdict, dataclass, field
from pathlib import Path

if sys.version_info >= (3, 11):
    import tomllib
else:  # pragma: no cover
    import tomli as tomllib

PROJECT_FILE = "synalog.toml"
#: Its name until synalog 3.1.
FORMER_PROJECT_FILE = "layer.toml"


class ProjectError(ValueError):
    """A ``synalog.toml`` that cannot be used, with what to fix."""


@dataclass(frozen=True)
class Field:
    key: str
    type: str = "text"  # text, number, select, password, file, path (from the project's folder)
    required: bool = False
    default: str | int | None = None
    secret: bool = False
    options: tuple[str, ...] = ()
    #: For a secret: the variable holding it, when not SYNALOG_<ENGINE>_<KEY>.
    env: str | None = None

    def as_dict(self) -> dict:
        d = {k: v for k, v in asdict(self).items() if v not in (None, False, ())}
        if self.options:
            d["options"] = list(self.options)
        return d


@dataclass(frozen=True)
class Engine:
    label: str
    fields: tuple[Field, ...] = field(default_factory=tuple)


_HTTP = Field("scheme", "select", default="http", options=("http", "https"))

#: Every engine: its connection details, in display order. Defaults
#: are real defaults — a missing port *is* 5432.
ENGINES: dict[str, Engine] = {
    "duckdb": Engine("DuckDB, a file", (Field("path", "path", required=True, default="data.duckdb"),)),
    "sqlite": Engine("SQLite, a file", (Field("path", "path", required=True, default="data.sqlite"),)),
    "psql": Engine("PostgreSQL", (
        Field("host", required=True),
        Field("port", "number", required=True, default=5432),
        Field("database", required=True),
        Field("user", required=True),
        Field("password", "password", secret=True),
        Field("sslmode", "select", default="prefer",
              options=("disable", "allow", "prefer", "require", "verify-ca", "verify-full")),
        Field("schema", default="public"),
    )),
    "trino": Engine("Trino", (
        Field("host", required=True),
        Field("port", "number", required=True, default=8080),
        _HTTP,
        Field("catalog", required=True),
        Field("schema"),
        Field("user", required=True),
        Field("auth", "select", default="none", options=("none", "password", "jwt")),
        Field("password", "password", secret=True),
    )),
    "presto": Engine("Presto", (
        Field("host", required=True),
        Field("port", "number", required=True, default=8080),
        _HTTP,
        Field("catalog", required=True),
        Field("schema"),
        Field("user", required=True),
        Field("auth", "select", default="none", options=("none", "password")),
        Field("password", "password", secret=True),
    )),
    "databricks": Engine("Databricks", (
        Field("server_hostname", required=True),
        Field("http_path", required=True),
        Field("access_token", "password", required=True, secret=True),
        Field("catalog", required=True, default="main"),
        Field("schema"),
    )),
    "clickhouse": Engine("ClickHouse", (
        Field("host", required=True),
        Field("port", "number", required=True, default=8123),
        _HTTP,
        Field("database", default="default"),
        Field("user", required=True, default="default"),
        Field("password", "password", secret=True),
    )),
    "mysql": Engine("MySQL", (
        Field("host", required=True),
        Field("port", "number", required=True, default=3306),
        Field("database", required=True),
        Field("user", required=True),
        Field("password", "password", secret=True),
    )),
    "bigquery": Engine("BigQuery", (
        Field("project", required=True),
        Field("dataset", required=True),
        Field("credentials", "file", required=True, secret=True, env="GOOGLE_APPLICATION_CREDENTIALS"),
        Field("location"),
    )),
}


def secret_env(engine: str, key: str) -> str:
    """The environment variable holding a secret field."""
    spec = next((f for f in ENGINES[engine].fields if f.key == key), None)
    return (spec.env if spec and spec.env else None) or f"SYNALOG_{engine}_{key}".upper()


# -- finding and reading -------------------------------------------------------


def of_folder(folder: Path) -> Path | None:
    """The project file of `folder`. One under its former name is an error:
    ignored, the project would run without its connection."""
    if (folder / PROJECT_FILE).is_file():
        return folder / PROJECT_FILE
    if (folder / FORMER_PROJECT_FILE).is_file():
        raise ProjectError(f"{folder / FORMER_PROJECT_FILE}: the project file is now named {PROJECT_FILE}: rename it")
    return None


def find(*starts: str | os.PathLike) -> Path | None:
    """The nearest ``synalog.toml``: in each start directory or one of its
    parents, the first start that has one winning."""
    for start in starts:
        for directory in (Path(start).resolve(), *Path(start).resolve().parents):
            if (found := of_folder(directory)) is not None:
                return found
    return None


def connection(path: str | os.PathLike) -> dict | None:
    """The ``[connection]`` of a project file, checked: a known engine, known
    fields, required ones present, no secret written in the file. ``None``
    when the project has no connection (it runs on a local engine)."""
    path = Path(path)
    try:
        data = tomllib.loads(path.read_text(encoding="utf-8"))
    except tomllib.TOMLDecodeError as exc:
        raise ProjectError(f"{path}: {exc}: fix the TOML there (key = \"value\", one per line)") from None
    conn = data.get("connection")
    if conn is None:
        return None
    if not isinstance(conn, dict):
        raise ProjectError(f"{path}: [connection] must be a table: write a '[connection]' line, its fields below it")
    engine = conn.get("engine")
    if engine not in ENGINES:
        raise ProjectError(f"{path}: engine must be one of {', '.join(ENGINES)}, not {engine!r}")
    fields = {f.key: f for f in ENGINES[engine].fields}
    for key, value in conn.items():
        if key == "engine":
            continue
        if key not in fields:
            raise ProjectError(f"{path}: {engine} has no field {key!r} (fields: {', '.join(fields)}): remove it or fix its name")
        if fields[key].secret:
            raise ProjectError(
                f"{path}: {key} is a secret — remove it from the file and set"
                f" {secret_env(engine, key)} in the project's .env (kept out of git)"
            )
    missing = [k for k, f in fields.items() if f.required and not f.secret and f.default is None and k not in conn]
    if missing:
        raise ProjectError(f"{path}: the {engine} connection needs {', '.join(missing)}: add it under [connection]")
    return conn


def details(conn: dict, env: Mapping[str, str] | None = None, folder: str | os.PathLike = ".") -> dict:
    """A connection's fields with defaults filled in, its paths from the
    project's ``folder`` and secrets read from ``env`` (the process
    environment by default). Raises when a required
    secret is unset."""
    engine = conn["engine"]
    env = os.environ if env is None else env
    out = {}
    for f in ENGINES[engine].fields:
        if f.secret:
            value = env.get(secret_env(engine, f.key))
            if value is None and f.required:
                raise ProjectError(f"The {engine} connection needs {secret_env(engine, f.key)} (set it in the project's .env)")
        else:
            value = conn.get(f.key, f.default)
            if f.type == "path" and value:
                value = str(Path(folder).absolute() / value)
        if value not in (None, ""):
            out[f.key] = value
    return out


# -- resolving ----------------------------------------------------------------


def resolve(*starts: str | os.PathLike) -> dict | None:
    """The connection of the project found from ``starts`` (see ``find``):
    its ``engine`` and every field a runner needs, defaults filled in and
    secrets read from the project's ``.env`` and the environment, real
    variables winning. The environment is not changed: two projects in one
    process each get their own secrets. ``None`` outside a project, or in
    one without a ``[connection]`` (it runs on a local engine)."""
    from .config import parse_dotenv

    path = find(*starts)
    if path is None:
        return None
    conn = connection(path)
    if conn is None:
        return None
    try:
        dotenv = dict(parse_dotenv((path.parent / ".env").read_text(encoding="utf-8")))
    except OSError:
        dotenv = {}
    return {"engine": conn["engine"], **details(conn, {**dotenv, **os.environ}, path.parent)}


# -- writing -------------------------------------------------------------------


def _toml_value(value) -> str:
    if isinstance(value, bool):
        return "true" if value else "false"
    if isinstance(value, int):
        return str(value)
    return json.dumps(str(value))  # a JSON string is a valid TOML basic string


def dumps(engine: str, details: dict) -> str:
    """The project file for a connection: its non-secret fields, in the
    engine's order (a field at its default is still written: the file says
    what the project connects to)."""
    if engine not in ENGINES:
        raise ProjectError(f"engine must be one of {', '.join(ENGINES)}, not {engine!r}")
    lines = ["[connection]", f"engine = {_toml_value(engine)}"]
    for f in ENGINES[engine].fields:
        value = details.get(f.key, f.default)
        if f.secret or value in (None, ""):
            continue
        if f.type == "number":
            value = int(value)
        lines.append(f"{f.key} = {_toml_value(value)}")
    return "\n".join(lines) + "\n"


def secrets(engine: str, details: dict) -> dict[str, str]:
    """The ``.env`` lines a connection needs: each secret given, by variable."""
    return {
        secret_env(engine, f.key): str(details[f.key])
        for f in ENGINES[engine].fields
        if f.secret and details.get(f.key) not in (None, "")
    }


# -- the init templates ----------------------------------------------------------

#: Placeholders for connection fields without a default, by key.
_PLACEHOLDERS = {
    "host": "localhost",
    "server_hostname": "workspace.azuredatabricks.net",
    "http_path": "/sql/1.0/warehouses/<id>",
    "database": "my_database",
    "dataset": "my_dataset",
    "project": "my-gcp-project",
    "catalog": "my_catalog",
    "schema": "my_schema",
    "user": "analyst",
    "location": "US",
}


def _placeholder(f: Field) -> str:
    """A field's value in the template: its default, else a placeholder."""
    if f.default is not None:
        return _toml_value(f.default)
    return _toml_value(_PLACEHOLDERS.get(f.key, f"my_{f.key}"))


def _display(engine: str, spec: Engine) -> str:
    """The header naming an engine in a template: its label and its key."""
    return f"{spec.label} ({engine})" if spec.label else engine


def template(name: str) -> str:
    """The ``synalog.toml`` written by ``synalog init``: the project's name,
    then every engine's connection commented out, self-documenting — without
    one the project runs in memory on DuckDB, the default. Generated from
    ``ENGINES``: it cannot drift from what ``synalog connect`` accepts."""
    lines = [
        "# A logic layer: a folder of .l files with this synalog.toml at its root.",
        "#",
        "# Without a [connection] table the project runs in memory on DuckDB, with no",
        "# tables. `synalog load data/*.csv` makes it a database of data files; to put",
        "# it on yours, uncomment one of the blocks below and fill it in, or let",
        "# `synalog connect <engine> key=value ...` write and test it for you.",
        "#",
        "# Secrets never go in this file (synalog refuses them): each comes from",
        "# SYNALOG_<ENGINE>_<FIELD>, usually set in the project's .env.",
        "",
        "[project]",
        f"name = {_toml_value(name)}",
        'description = ""',
    ]
    for key, spec in ENGINES.items():
        lines += [
            "",
            f"# --- {_display(key, spec)} ---",
            "# [connection]",
            f"# engine = {_toml_value(key)}",
        ]
        for f in spec.fields:
            if f.secret:
                lines.append(
                    f"# {f.key} — secret: {secret_env(key, f.key)}"
                    " (set it in .env, never here)"
                )
            else:
                needed = "  # required" if f.required and f.default is None else ""
                lines.append(f"# {f.key} = {_placeholder(f)}{needed}")
    return "\n".join(lines) + "\n"


def env_template() -> str:
    """The ``.env.template`` written by ``synalog init``: every engine's
    secrets, commented out, to copy to ``.env`` and fill in. Generated from
    ``ENGINES``, in the same order and with the same names as ``template``."""
    lines = [
        "# Copy to .env and fill in: .env is loaded automatically (the real",
        "# environment wins over it) and kept out of git; this template is",
        "# committed. Non-secret fields (host, port, database...) live in",
        "# synalog.toml, not here.",
    ]
    for key, spec in ENGINES.items():
        engine_secrets = [f for f in spec.fields if f.secret]
        if not engine_secrets:
            continue
        lines += ["", f"# --- {_display(key, spec)} ---"]
        for f in engine_secrets:
            lines.append(f"# {secret_env(key, f.key)}=")
    return "\n".join(lines) + "\n"


def agents_md(name: str) -> str:
    """The ``AGENTS.md`` written by ``synalog init``: what a logic layer is,
    the layout init scaffolds, the conventions a file follows and the
    commands to work it — for any coding agent working in the project."""
    return f"""\
# {name}

A logic layer: a folder of Synalog predicates — named, verified logic that
compiles to SQL — one predicate per file, answering questions with reusable
logic instead of throwaway queries.

## Layout

```
{name}/
├── data/            data files; synalog load makes them tables of the database
├── tables/          one file per database table (synalog discover writes them)
├── entities/        entities extracted from tables (Customer)
├── relationships/   relationships joining entities (WorksIn)
├── rules/           insights derived from entities and relationships
├── utils/           functions the other files share (FullName(first, last))
├── synalog.toml     the project's name, description and connection — commit it
├── .env.template    the secrets: copy to .env and fill in (never committed)
└── .gitignore       keeps .env out of git
```

## Conventions

- One predicate per file, the file named after it: snake_case file,
  PascalCase predicate (`rules/monthly_sales.l` defines `MonthlySales`).
- Front matter opens the file: `name` (the predicate), `description` (what
  its rows are), `keywords`.
- Name the columns: `Customer(customer_id:)`, never `Customer(1)`.
- Order every predicate with `@OrderBy`.
- Import what you build on by folder, file and predicate:
  `import entities.customer.Customer;`.
- Guard invariants with `@Assert`; check them with `synalog <file> verify`.

## Commands

- `synalog <file> run <Predicate>` — execute and print the rows.
- `synalog <file> verify` — check the `@Assert` statements.
- `synalog load data/orders.csv ...` — load data files (csv, tsv, json, jsonl,
  parquet) as tables of the project's own database, when it has no server.
- `synalog connect <engine> key=value ...` — connect the project's database
  (the connection is tested before anything is written).
- `synalog connect test` — test the connection as written.
- `synalog discover` — write `tables/` from the database's schema.
"""


# -- writing a project's connection ---------------------------------------------

#: Written next to synalog.toml by `write`, never committed.
SECRET_FILES = (".env", "bigquery-credentials.json")
_KEY_FILE = "bigquery-credentials.json"


def _without_connection(text: str) -> str:
    """The project file's text without its ``[connection]`` table."""
    kept, skipping = [], False
    for line in text.splitlines(keepends=True):
        header = line.strip()
        if header.startswith("[") and header.endswith("]"):
            skipping = header == "[connection]"
        if not skipping:
            kept.append(line)
    return "".join(kept).rstrip("\n")


def _write_env(folder: Path, values: dict[str, str | None]) -> None:
    """Set ``values`` in the folder's ``.env``, or remove those that are None,
    keeping its other lines; owner-only, and deleted when nothing is left.
    Values are quoted: ``parse_dotenv`` strips exactly one pair."""
    from .config import parse_dotenv

    path = folder / ".env"
    lines = path.read_text(encoding="utf-8").splitlines() if path.exists() else []
    keep = [line for line in lines if not any(k in values for k, _ in parse_dotenv(line))]
    keep += [f'{k}="{v}"' for k, v in values.items() if v is not None]
    if not any(line.strip() for line in keep):
        path.unlink(missing_ok=True)
        return
    path.write_text("".join(f"{line}\n" for line in keep), encoding="utf-8")
    os.chmod(path, 0o600)


def ensure_gitignore(folder: str | os.PathLike, names: tuple[str, ...] = SECRET_FILES) -> None:
    """List ``names``, by default the secret files, in the folder's ``.gitignore``, keeping its other lines."""
    folder = Path(folder)
    path = folder / ".gitignore"
    lines = path.read_text(encoding="utf-8").splitlines() if path.exists() else []
    missing = [name for name in names if name not in lines]
    if missing:
        path.write_text("".join(f"{line}\n" for line in [*lines, *missing]), encoding="utf-8")


def check(engine: str, details: dict) -> dict:
    """``details`` for a connection to ``engine``, checked — a known engine,
    known fields, the required ones present — with its empty values dropped.
    Raises ``ProjectError``; nothing is written."""
    if engine not in ENGINES:
        raise ProjectError(f"engine must be one of {', '.join(ENGINES)}, not {engine!r}")
    keys = {f.key for f in ENGINES[engine].fields}
    unknown = sorted(set(details) - keys)
    if unknown:
        raise ProjectError(f"{engine} has no field {', '.join(unknown)} (fields: {', '.join(sorted(keys))}): remove it or fix its name")
    details = {k: v for k, v in details.items() if v not in (None, "")}
    # Checked before anything is written: a failed connect leaves the project as it was.
    missing = [f.key for f in ENGINES[engine].fields if f.required and not f.secret and f.default is None and f.key not in details]
    if missing:
        raise ProjectError(f"the {engine} connection needs {', '.join(missing)}: give it as key=value")
    return details


def write(folder: str | os.PathLike, engine: str, details: dict) -> Path:
    """Give the project in ``folder`` a connection: its ``[connection]`` in
    ``synalog.toml`` (the file's other tables are kept), its secrets in
    ``.env`` (other lines kept, owner-only), BigQuery's key — given as the
    key's JSON — in a key file next to it, and both listed in ``.gitignore``.
    Raises ``ProjectError`` for an unknown engine or field, or a missing
    required field. Returns the project file's path."""
    folder = Path(folder)
    details = check(engine, details)
    folder.mkdir(parents=True, exist_ok=True)
    secrets_ = {}
    if isinstance(details.get("credentials"), dict):  # BigQuery's key, as JSON
        key = folder / _KEY_FILE
        key.write_text(json.dumps(details.pop("credentials"), indent=2) + "\n", encoding="utf-8")
        os.chmod(key, 0o600)
        secrets_[secret_env(engine, "credentials")] = str(key.resolve())
    secrets_.update(secrets(engine, details))
    path = folder / PROJECT_FILE
    others = _without_connection(path.read_text(encoding="utf-8")) if path.exists() else ""
    path.write_text((others + "\n\n" if others else "") + dumps(engine, details), encoding="utf-8")
    connection(path)  # every required field given
    if secrets_:
        _write_env(folder, secrets_)
    ensure_gitignore(folder)
    return path


def clear(folder: str | os.PathLike) -> None:
    """Remove the project's connection — back to an in-memory engine: the
    ``[connection]`` table and its engine's secrets, the other tables and the
    other lines of ``.env`` kept. Raises ``ProjectError``, with nothing removed,
    for a connection that cannot be read: its secrets are not known."""
    folder = Path(folder)
    path = folder / PROJECT_FILE
    conn = connection(path) if path.exists() else None
    if conn is None:
        return
    engine = conn["engine"]
    path.write_text(_without_connection(path.read_text(encoding="utf-8")) + "\n", encoding="utf-8")
    _write_env(folder, {secret_env(engine, f.key): None for f in ENGINES[engine].fields if f.secret})
    if engine == "bigquery":
        (folder / _KEY_FILE).unlink(missing_ok=True)
