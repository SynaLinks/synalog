# License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

"""Command-line interface for synalog, built on click and rich.

One-shot mode:

    synalog program.l run Predicate ...     execute and print a table
    synalog program.l run Predicate --csv   execute and print CSV
    synalog program.l verify                check the @Assert statements

Both validate the whole program first and abort with the verifier's errors if
it is invalid.

``-`` as the file reads the program from stdin; ``-c PROGRAM`` passes the
program text inline (like ``python -c``), replacing FILE. ``--engine``
is the SQL dialect the program runs on (default: the one a deprecated
``@Engine`` names, else the project's, else duckdb). ``--load table=path`` loads a
csv/tsv/json/jsonl/parquet file as a table before running, outside a project;
``synalog load`` loads the files of a project once, into its database. ``import
path.to.file.Pred;`` statements resolve ``path/to/file.l`` against the
program file's directory, then the current directory (override with
``--import-root``).
"""

from __future__ import annotations

import contextlib
import csv
import os
import shlex
import sys
from pathlib import Path

import click
from rich import box
from rich.console import Console
from rich.table import Table
from rich.text import Text

from . import __version__, _synalog, column_types, loading, project, runners
from ._synalog import (
    SUPPORTED_ENGINES,
    check,
    plan,
    prove,
    assertions,
    declared_engine,
    statement_text,
)
from .checking import project_engine as _project_engine, refuted_types, shown_value, violated_assertions
from .runners import RunnerUnavailable, run_plan, session

DEFAULT_ENGINE = "duckdb"

COMMANDS = ("run", "verify")

#: Counterexamples shown per violated assertion by `verify`, unless --limit is given.
VERIFY_LIMIT = 5

#: Seconds a proof is searched for: by each `verify`, and when --prove asks.
PROOF_SECONDS = 2.0
ASKED_PROOF_SECONDS = 10.0

out = Console()
err = Console(stderr=True)


def print_error(message: object) -> None:
    err.print(str(message), style="red", markup=False, highlight=False, soft_wrap=True)


def print_warning(message: object) -> None:
    err.print(str(message), style="yellow", markup=False, highlight=False, soft_wrap=True)


def fail(message: object) -> None:
    print_error(message)
    sys.exit(1)


# ---------------------------------------------------------------------------
# Helpers
# ---------------------------------------------------------------------------


def read_source(file: str) -> str:
    if file == "-":
        return sys.stdin.read()
    try:
        with open(file, encoding="utf-8") as f:
            return f.read()
    except OSError as e:
        if file in COMMANDS:
            fail(f"{e}: the file comes before the command, 'synalog FILE {file} PREDICATE'")
        fail(f"{e}: check the path, relative to the current directory")
    except UnicodeDecodeError as e:
        fail(f"{file} is not UTF-8 text ({e}): save it as UTF-8")


def _dotenv_dirs(args: tuple[str, ...], inline: str | None) -> list[str]:
    """Directories to look for a `.env`: the program file's, then the cwd.

    When a FILE argument names a real file (not stdin, not an inline program,
    not a subcommand), its directory is the project root and wins; the current
    directory is always searched too so subcommands and `-c`/stdin still pick up
    a local `.env`.
    """
    dirs: list[str] = []
    if inline is None and args and args[0] != "-" and os.path.isfile(args[0]):
        dirs.append(os.path.dirname(os.path.abspath(args[0])))
    dirs.append(os.getcwd())
    return dirs


def import_roots(file: str | None, flag_roots: tuple[str, ...]) -> list[str]:
    """Directories where `import` statements look up .l files.

    Explicit --import-root flags win. Otherwise the project's folder comes
    first — the one holding the `layer.toml` of the program's folder or of
    the current directory — so `import tables.orders.Orders;` reads the
    project's `tables/orders.l` from any of its files; then the program file's
    directory and the current directory.
    """
    if flag_roots:
        return list(flag_roots)
    program_dir = os.path.dirname(os.path.abspath(file)) if file and file != "-" else None
    roots = []
    project_file = project.find(*([program_dir] if program_dir else []), os.getcwd())
    if project_file is not None:
        roots.append(str(project_file.parent))
    for directory in (program_dir, os.getcwd()):
        if directory and directory not in roots:
            roots.append(directory)
    return roots


def render_table(columns: list[str], rows: list[tuple]) -> Table:
    count = len(rows)
    table = Table(
        box=box.HEAVY_HEAD if out.is_terminal else box.ASCII2,
        caption=f"{count} row" + ("" if count == 1 else "s"),
        caption_justify="left",
    )
    for column in columns:
        table.add_column(column, overflow="fold")
    for row in rows:
        table.add_row(
            *(Text("null", style="dim") if v is None else Text(str(v)) for v in row)
        )
    return table


def _load_callback(ctx, param, value):
    loads = []
    for spec in value:
        table, sep, path = spec.partition("=")
        if not sep or not table or not path:
            raise click.BadParameter(f"expected TABLE=PATH, got '{spec}' (e.g. orders=data/orders.csv)")
        if not os.path.isfile(path):
            raise click.BadParameter(f"no such file: {path} (check the path, relative to the current directory)")
        loads.append((table, path))
    return loads


# ---------------------------------------------------------------------------
# Project scaffolding (init)
# ---------------------------------------------------------------------------


def cmd_init(args: tuple[str, ...], project_file: Path | None) -> int:
    """Scaffold a layer project: its folders, layer.toml and .env.template.

    \b
    synalog init [PATH]   create a layer project here (or at PATH)

    The project is five folders — data/, tables/, entities/, relationships/,
    rules/ — a layer.toml naming it after its folder, a .env.template
    listing every engine's secrets to copy to .env, a .gitignore keeping
    .env out of git, and an AGENTS.md explaining the layer to coding agents
    (CLAUDE.md links to it). The layer.toml documents every engine's
    connection, commented out — without one the project runs in memory on
    DuckDB, the default. An existing layer.toml is kept and refuses the
    command: nothing is overwritten.
    """
    if len(args) > 1:
        raise click.UsageError("usage: synalog init [PATH]")
    target = Path(args[0]) if args else Path.cwd()
    target.mkdir(parents=True, exist_ok=True)
    if (target / "layer.toml").exists():
        fail(f"{target / 'layer.toml'} already exists: edit it, or give another folder ('synalog init PATH')")
    for folder in ("data", "tables", "entities", "relationships", "rules"):
        (target / folder).mkdir(parents=True, exist_ok=True)
        gitkeep = target / folder / ".gitkeep"
        if not gitkeep.exists():
            gitkeep.touch()
    (target / "layer.toml").write_text(project.template(target.name), encoding="utf-8")
    env_template = target / ".env.template"
    if not env_template.exists():
        env_template.write_text(project.env_template(), encoding="utf-8")
    gitignore = target / ".gitignore"
    if not gitignore.exists():
        gitignore.write_text(
            "# Secrets — copy .env.template to .env and fill it in;"
            " never commit .env.\n.env\n",
            encoding="utf-8",
        )
    agents_md = target / "AGENTS.md"
    if not agents_md.exists():
        agents_md.write_text(project.agents_md(target.name), encoding="utf-8")
    claude_md = target / "CLAUDE.md"
    if not claude_md.exists():
        try:
            os.symlink("AGENTS.md", claude_md)
        except (OSError, NotImplementedError):  # no symlink privilege
            claude_md.write_text("@AGENTS.md\n", encoding="utf-8")
    click.echo(
        f"Initialized {target} (data, tables, entities, relationships, rules"
        " + layer.toml, .env.template, .gitignore, AGENTS.md, CLAUDE.md)"
    )
    return 0


# ---------------------------------------------------------------------------
# The project's connection (connect)
# ---------------------------------------------------------------------------


def project_connection(engine: str, project_file: Path | None) -> dict | None:
    """The project's connection when it is to `engine` (its secrets read
    then, and only then); None otherwise: a local engine needs none."""
    if project_file is None or _project_engine(project_file) != engine:
        return None
    return project.resolve(project_file.parent)


def _connection_fields(pairs: tuple[str, ...]) -> dict:
    fields = {}
    for pair in pairs:
        key, sep, value = pair.partition("=")
        if not sep or not key:
            raise click.UsageError(f"'{pair}' is not key=value (e.g. host=db.example.com)")
        fields[key.strip()] = value
    return fields


def _engine_fields() -> str:
    lines = ["Engines and their fields (* secret: written to .env, never to layer.toml):"]
    for name, spec in project.ENGINES.items():
        lines.append(f"  {name:<11} " + ", ".join(f.key + ("*" if f.secret else "") for f in spec.fields))
    return "\n".join(lines)


def _candidate(engine: str, fields: dict, folder: Path) -> tuple[dict, dict[str, str]]:
    """The connection the given fields describe, resolved as it would be once
    written — defaults filled, secrets taken from the fields first, then the
    environment — and the fields' secrets named by variable: some drivers
    (BigQuery's client) read only the environment."""
    overlay = {
        project.secret_env(engine, f.key): str(fields[f.key])
        for f in project.ENGINES[engine].fields
        if f.secret and fields.get(f.key) not in (None, "")
    }
    resolved = project.details({"engine": engine, **fields}, env={**os.environ, **overlay}, folder=folder)
    return {"engine": engine, **resolved}, overlay


@contextlib.contextmanager
def _env_overlaid(values: dict[str, str]):
    """``values`` set in the process environment for the block, then restored."""
    saved = {key: os.environ.get(key) for key in values}
    os.environ.update(values)
    try:
        yield
    finally:
        for key, value in saved.items():
            if value is None:
                os.environ.pop(key, None)
            else:
                os.environ[key] = value


def cmd_connect(args: tuple[str, ...], project_file: Path | None) -> int:
    """Give the project its database, in its layer.toml.

    \b
    synalog connect                            show the project's connection (secrets hidden)
    synalog connect <engine> key=value ...     connect the project: layer.toml, secrets in .env
    synalog connect test                       test the project's connection
    synalog connect clear                      remove the connection (back to in-memory engines)

    The project is the folder of the nearest layer.toml, else the current
    directory. Secret fields (a password, a token) go to its .env, kept out
    of git; the others to layer.toml, meant to be committed. The connection
    is tested before it is written: a database that does not answer writes
    nothing.
    """
    folder = project_file.parent if project_file is not None else Path.cwd()
    if not args:
        conn = project.connection(project_file) if project_file is not None else None
        if conn is None:
            click.echo("No connection: synalog runs in memory (duckdb). " + _CONNECT_USAGE)
            return 0
        click.echo(f"{project_file}")
        for key, value in conn.items():
            click.echo(f"  {key} = {value}")
        for f in project.ENGINES[conn["engine"]].fields:
            if f.secret:
                state = "set" if os.environ.get(project.secret_env(conn["engine"], f.key)) else "not set"
                click.echo(f"  {f.key}: {project.secret_env(conn['engine'], f.key)} {state}")
        return 0
    if args[0] == "clear":
        if len(args) != 1:
            raise click.UsageError("usage: synalog connect clear")
        project.clear(folder)
        click.echo(f"Removed the connection of {folder / project.PROJECT_FILE}")
        return 0
    if args[0] == "test":
        if len(args) != 1:
            raise click.UsageError("usage: synalog connect test")
        return _connect_test(project_file)
    engine, fields = args[0], _connection_fields(args[1:])
    if engine not in project.ENGINES:
        fail(f"'{engine}' takes no connection; engines that do: {', '.join(project.ENGINES)}\n" + _engine_fields())
    try:
        fields = project.check(engine, fields)
        candidate, overlay = _candidate(engine, fields, folder)
    except project.ProjectError as e:
        fail(f"{e}\n" + _engine_fields())
    try:
        with _env_overlaid(overlay):  # BigQuery's client reads the environment
            runners.probe(engine, candidate)
    except RunnerUnavailable as e:
        fail(e)
    except Exception as e:  # noqa: BLE001 - a driver or server error: report it, no traceback
        fail(f"{type(e).__name__}: {e}")
    # Checked and tested: the write cannot fail.
    path = project.write(folder, engine, fields)
    notes = ["secrets in .env"] if project.secrets(engine, fields) else []
    click.echo(f"Connected {path} to {engine} ({', '.join([*notes, 'connection tested'])})")
    return 0


def _connect_test(project_file: Path | None) -> int:
    """`synalog connect test`: probe the project's connection as written."""
    try:
        conn = project.resolve(project_file.parent) if project_file is not None else None
    except project.ProjectError as e:
        fail(e)
    if conn is None:
        click.echo("No connection: synalog runs in memory (duckdb). " + _CONNECT_USAGE)
        return 0
    try:
        runners.probe(conn["engine"], conn)
    except RunnerUnavailable as e:
        fail(e)
    except Exception as e:  # noqa: BLE001 - a driver or server error: report it, no traceback
        fail(f"{type(e).__name__}: {e}")
    where = conn.get("host") or conn.get("server_hostname") or conn.get("project") or conn["path"]
    click.echo(f"Connection to {conn['engine']} ({where}) works")
    return 0


_CONNECT_USAGE = "Load its data files with: synalog load FILE ...; or connect the project with: synalog connect <engine> key=value ..."


# ---------------------------------------------------------------------------
# Data files (load)
# ---------------------------------------------------------------------------


def cmd_load(args: tuple[str, ...], project_file: Path | None, engine: str | None) -> int:
    """Load data files as tables of the project's own database.

    \b
    synalog load data/orders.csv         the table `orders`
    synalog load data/*.csv              a table for each file
    synalog load sales=data/2024.csv     the table `sales`

    csv, tsv, json, jsonl, ndjson and parquet. The database is a file at the
    project's root, data.duckdb (data.sqlite with --engine sqlite), created by
    the first load, connected in layer.toml and kept out of git. Loading a file
    again replaces its table. A table without a file in tables/ gets one, its
    columns' types declared.
    """
    from .discover import catalog, file_name, tables, write_tables

    if not args:
        raise click.UsageError("usage: synalog load [TABLE=]FILE ...")
    if project_file is None:
        fail("load makes the database of a project, and there is none here: create it with 'synalog init'")
    folder = project_file.parent
    try:
        connected = _project_engine(project_file)
        if connected not in (None, "duckdb", "sqlite"):
            fail(f"the project is connected to {connected}: load the files there with its own tools")
        if connected and engine and engine != connected:
            fail(f"the project's database is a {connected} one: leave --engine out")
        engine = connected or engine or DEFAULT_ENGINE
        if engine not in ("duckdb", "sqlite"):
            fail(f"files are loaded into a duckdb or a sqlite database, not {engine}: give --engine duckdb, or leave it out")
        connection = project.resolve(folder) or {"engine": engine, **project.details({"engine": engine}, folder=folder)}
        rows = loading.load(Path(connection["path"]), engine, loading.sources(args))
        if connected is None:
            name = Path(connection["path"]).name
            project.write(folder, engine, {"path": name})
            project.ensure_gitignore(folder, (f"{name}*",))
        found, skipped = tables([row for row in catalog(engine, connection) if not row[0] and row[1] in rows])
        missing = [table for table in found if not (folder / "tables" / f"{file_name(table.name)}.l").exists()]
        write_tables(folder / "tables", missing)
    except (ValueError, RunnerUnavailable, OSError) as e:
        fail(e)
    except Exception as e:  # noqa: BLE001 - a driver error: report it, no traceback
        fail(f"{type(e).__name__}: {e}")
    for table, count in rows.items():
        click.echo(f"Loaded {table} ({count} row{'' if count == 1 else 's'})")
    click.echo(f"into {connection['path']}")
    for table in found:
        click.echo(f"{'Wrote' if table in missing else 'Kept'} tables/{file_name(table.name)}.l")
    for note in skipped:
        click.echo(note)
    return 0


# ---------------------------------------------------------------------------
# Schema discovery (discover)
# ---------------------------------------------------------------------------


def cmd_discover(args: tuple[str, ...], project_file: Path | None, engine: str | None) -> int:
    """Write the project's table files from its database's schema.

    \b
    synalog discover                     read the database of the project (layer.toml)

    Each table becomes a file of the project's tables/ folder (a file that
    exists keeps its front matter).
    """
    from .discover import catalog, tables, write_tables

    if args:
        raise click.UsageError("usage: synalog discover (in a project: its layer.toml names the database)")
    try:
        engine = engine or _project_engine(project_file)
    except ValueError as e:
        fail(e)
    if engine is None:
        fail(
            "discover reads the project's database, and there is none. " + _CONNECT_USAGE
        )
    if project_file is None:
        fail("discover writes the tables/ of a project, and there is none here: create it with 'synalog init'")
    if (connected := _project_engine(project_file)) != engine:
        fail(f"the project is not connected to {engine}, but to {connected or 'nothing'}: leave --engine out, or connect it. " + _CONNECT_USAGE)
    try:
        rows = catalog(engine, project_connection(engine, project_file))
        found, skipped = tables(rows)
        folder = project_file.parent / "tables"
        result = write_tables(folder, found)
    except (ValueError, RunnerUnavailable, OSError) as e:
        fail(e)
    except Exception as e:  # surface a driver/server error without a traceback
        fail(f"{type(e).__name__}: {e}")
    click.echo(f"Wrote {len(result['written'])} table file(s) to {folder}")
    for note in skipped:
        click.echo(note)
    if result["gone"]:
        click.echo(
            "Not in the database any more (kept, other files may import them): "
            + ", ".join(result["gone"])
        )
    return 0


# ---------------------------------------------------------------------------
# Entry point
# ---------------------------------------------------------------------------


@click.command()
@click.version_option(__version__, prog_name="synalog")
@click.argument("args", nargs=-1, metavar="[FILE] [COMMAND] [PREDICATES]...")
@click.option(
    "-c",
    "--command",
    "inline",
    metavar="PROGRAM",
    help="Pass the program text inline instead of FILE, like python -c.",
)
@click.option(
    "--engine",
    type=click.Choice(sorted(SUPPORTED_ENGINES)),
    help="Target SQL dialect (default: the project's engine,"
    f" else {DEFAULT_ENGINE}).",
)
@click.option("--limit", type=int, help="Limit result rows.")
@click.option("--offset", type=int, help="Skip result rows.")
@click.option(
    "--csv",
    "as_csv",
    is_flag=True,
    help="With run: print results as CSV instead of a rendered table.",
)
@click.option(
    "--search",
    "search_pattern",
    metavar="REGEX",
    help="With run: keep only rows where some column matches"
    " the regular expression REGEX (engine-native regex, not SQL LIKE).",
)
@click.option(
    "--import-root",
    "import_root",
    multiple=True,
    metavar="DIR",
    help="Directory where 'import' statements look up .l files (repeatable;"
    " default: the program file's directory, then the current directory).",
)
@click.option(
    "--prove",
    "proving",
    is_flag=True,
    help="With verify: search longer for proofs, and say of each assertion"
    " that holds why it is not proved.",
)
@click.option(
    "--check-all",
    "checking_all",
    is_flag=True,
    help="With verify: also run on the data the assertions that are proved.",
)
@click.option(
    "--load",
    "loads",
    multiple=True,
    metavar="TABLE=PATH",
    callback=_load_callback,
    help="Load a csv/tsv/json/jsonl/parquet file as TABLE before running"
    " (repeatable), outside a project: in one, use synalog load.",
)
def main(args, inline, engine, limit, offset, as_csv, search_pattern, proving, checking_all,
         import_root, loads):
    """Synalog: logic programming compiling to SQL.

    \b
    One-shot commands, in logica's FILE-first order:
      synalog program.l run Predicate ...     execute and print a table
      synalog program.l run Predicate --csv   execute and print CSV
      synalog program.l verify [Predicate ...] check the @Assert statements
      synalog init [PATH]                     scaffold a layer project
      synalog connect ENGINE KEY=VALUE ...    connect the project to its database
      synalog load [TABLE=]FILE ...           load data files into the project's database
      synalog discover                        write a project's tables/ from its database

    run and verify validate the whole program first, aborting with the
    verifier's errors if it is invalid. run also checks the @Assert statements
    against the database and refuses a program that violates one.

    verify runs every @Assert of the program (or of the given predicates) against
    the database and prints the counterexamples of those that do not hold
    (--limit of them, 5 by default); it exits 1 if any assertion is violated.
    Built with the prover, it also says which hold on every database, by the
    rules alone or given other assertions, and does not run those on the data;
    --prove says why the others do not, --check-all runs them all.

    Add --search REGEX to run to keep only rows where some
    column matches REGEX (engine-native regex, not a SQL LIKE pattern), e.g.
    'synalog program.l run Customers --search "(?i)acme"'.

    '-' as FILE reads the program from stdin; -c PROGRAM passes the program
    text inline instead of FILE.

    A project is a folder with a 'layer.toml' (found from the program file's
    directory, then the current directory, and their parents): its
    [connection] gives the engine and the connection details, its secrets come
    from the environment (SYNALOG_<ENGINE>_<FIELD>). A '.env' file in the
    program file's directory, the project's or the current directory is loaded
    automatically; real environment variables take precedence over it.
    """
    from . import config

    dirs = _dotenv_dirs(args, inline)
    project_file = project.find(*dirs)
    if project_file is not None:
        dirs.insert(1 if len(dirs) > 1 else 0, str(project_file.parent))
    config.load_dotenv(*dirs)
    if args and args[0] == "init" and inline is None:
        sys.exit(cmd_init(args[1:], project_file))
    if args and args[0] == "connect" and inline is None:
        sys.exit(cmd_connect(args[1:], project_file))
    if args and args[0] == "introspect" and inline is None:
        raise click.UsageError("'synalog introspect' is now 'synalog discover': run that")
    if args and args[0] == "discover" and inline is None:
        sys.exit(cmd_discover(args[1:], project_file, engine))
    if args and args[0] == "load" and inline is None:
        sys.exit(cmd_load(args[1:], project_file, engine))
    if loads and project_file is not None:
        files = " ".join(f"{table}={shlex.quote(path)}" for table, path in loads)
        fail(f"a project loads its files once, into its database: synalog load {files}, then the same command without --load")
    try:
        default_engine = _project_engine(project_file)
    except ValueError as e:
        fail(e)
    if inline is None:
        if not args:
            click.echo(click.get_current_context().get_help())
            return
        file = args[0]
        if len(args) < 2:
            raise click.UsageError(f"missing command (one of: {', '.join(COMMANDS)})")
        command, predicates = args[1], args[2:]
        source = read_source(file)
    else:
        if not args:
            raise click.UsageError(f"missing command (one of: {', '.join(COMMANDS)})")
        file, (command, predicates) = None, (args[0], args[1:])
        source = inline
    if command not in COMMANDS:
        if inline is not None and (command == "-" or os.path.exists(command)):
            raise click.UsageError("FILE and -c are mutually exclusive: give one of them.")
        raise click.UsageError(
            f"unknown command '{command}' (one of: {', '.join(COMMANDS)})"
        )
    if inline is not None and predicates and os.path.exists(predicates[0]):
        raise click.UsageError("FILE and -c are mutually exclusive: give one of them.")
    if not predicates and command != "verify":
        raise click.UsageError("Missing argument 'PREDICATES...': name the predicates after the command.")
    if proving and command != "verify":
        raise click.UsageError("--prove applies to verify only: remove it, or use verify")
    if checking_all and command != "verify":
        raise click.UsageError("--check-all applies to verify only: remove it, or use verify")
    if as_csv and command != "run":
        raise click.UsageError("--csv applies to run only: remove it, or use run")

    roots = import_roots(file, import_root)

    def warn_of_changes(open_session) -> None:
        """Warn of the data files modified since the project loaded them."""
        connection = project_connection(open_session.engine, project_file)
        if connection and "path" in connection:
            for message in loading.changed(Path(connection["path"]), open_session):
                print_warning(message)

    def validate_or_fail(eng: str) -> None:
        """Run the verifier over the whole program; abort on any error."""
        errors, warnings = check(source, engine=eng, import_root=roots)
        for warning in warnings:
            print_warning(warning)
        if errors:
            for error in errors:
                print_error(error)
            sys.exit(1)

    held: dict[str, dict] = {}

    def types_in(eng: str, open_session) -> dict:
        """The types the database has, looked up once."""
        if eng not in held:
            held[eng] = column_types.types_held(source, eng, open_session, roots)
        return held[eng]

    def run_pred(predicate: str, eng: str, open_session, assertion: str | None = None, rows_limit=None):
        """Run a predicate's plan (or an assertion's counterexamples) in the
        session: each recursion stops as soon as it converges."""
        steps = plan(
            source,
            predicate,
            limit=limit if rows_limit is None else rows_limit,
            offset=offset if assertion is None else None,
            engine=eng,
            import_root=roots,
            pattern=search_pattern if assertion is None else None,
            assertion=assertion,
            types=types_in(eng, open_session),
        )
        return run_plan(steps, open_session)

    proofs: dict[str, dict] = {}

    def proof_from_axioms(label: str, eng: str, open_session) -> dict:
        """The proof of an assertion, each assertion it takes that is proved
        in turn replaced by what that proof takes: what is left, only the data
        confirms."""
        if label not in proofs:
            predicate, _, name = label.rpartition(".")
            seconds = ASKED_PROOF_SECONDS if proving else PROOF_SECONDS
            found = prove(source, predicate, name, engine=eng, import_root=roots, seconds=seconds, types=types_in(eng, open_session))
            given, assumed = set(), set(zip(found["assuming"], ((kind, tuple(columns)) for kind, columns in found["types"])))
            for axiom in found["given"]:
                below = proof_from_axioms(axiom, eng, open_session)
                given |= set(below["given"]) if below["proved"] else {axiom}
                assumed |= set(zip(below["assuming"], below["types"]))
            assumed = sorted(assumed)
            proofs[label] = found | {
                "given": sorted(given),
                "assuming": [said for said, _ in assumed],
                "types": [types for _, types in assumed],
            }
        return proofs[label]

    def verify(eng: str, open_session) -> bool:
        """Run the assertions against the database; False if any is violated."""
        stated = assertions(source, engine=eng, import_root=roots)
        selected = [assertion for assertion in stated if not predicates or assertion["predicate"] in predicates]
        unknown = set(predicates) - {assertion["predicate"] for assertion in selected}
        if unknown:
            asserted = sorted({assertion["predicate"] for assertion in stated})
            where = (
                f"the predicates with one are {', '.join(asserted)}; name one of them"
                if asserted
                else "the program states no @Assert; add one, or leave the predicates out"
            )
            raise ValueError(f"No assertion for {', '.join(sorted(unknown))}: {where}")
        shown = VERIFY_LIMIT if limit is None else limit
        connection = project_connection(eng, project_file)
        matching, wrong, unknown = column_types.compare(source, eng, open_session, connection, roots, predicates)
        ok = not wrong
        for message in wrong:
            out.print(f"✗ {message}", style="red", markup=False, highlight=False, soft_wrap=True)
        for message in unknown:
            out.print(f"- {message}", style="yellow", markup=False, highlight=False, soft_wrap=True)
        if matching:
            types = "type matches" if matching == 1 else "types match"
            out.print(f"✓ {matching} declared {types} the database", style="green", markup=False, highlight=False)
        ran: dict[str, tuple] = {}

        def counterexamples(label: str) -> tuple:
            """Those of an assertion, run once: it may be an axiom of others."""
            if label not in ran:
                predicate, _, name = label.rpartition(".")
                # One row past the limit tells whether there are more.
                ran[label] = run_pred(predicate, eng, open_session, assertion=name, rows_limit=shown + 1)
            return ran[label]

        for assertion in selected:
            label = f"{assertion['predicate']}.{assertion['name']}"
            if assertion["status"] != "unchecked":
                detail = f": {assertion['detail']}" if assertion["detail"] else ""
                out.print(f"- {label} {assertion['status']}{detail}", style="yellow", markup=False, highlight=False)
                continue
            found = proof_from_axioms(label, eng, open_session) if _synalog.HAS_PROVER or proving else {"proved": False, "detail": None}
            proved, detail, where, broken, text = found["proved"], found["detail"], "", [], False
            if proved:
                detail, text = refuted_types(found, open_session)
                if wrong or unknown:  # the SQL and the proof take them for true
                    detail = "a proof needs the declared types to match the database's"
                proved = detail is None
            if proved:
                where = " and ".join([*(f"{axiom} holds" for axiom in found["given"]), *found["assuming"]])
                broken = [axiom for axiom in found["given"] if counterexamples(axiom)[1]]
            if proved and not broken and not text and not checking_all:
                # No row is read, but a table or a column that is missing is an error.
                run_pred(assertion["predicate"], eng, open_session, assertion=assertion["name"], rows_limit=0)
                rows = []
            else:
                columns, rows = counterexamples(label)
            if not rows:
                out.print(f"✓ {label} holds", style="green", markup=False, highlight=False)
                if proved:
                    said = f"proved for every database{f' where {where}' if where else ''}"
                    out.print(f"  {said}", markup=False, highlight=False, soft_wrap=True)
                elif proving:
                    out.print(f"  not proved: {detail}", markup=False, highlight=False, soft_wrap=True)
                continue
            ok = False
            more = "at least " if len(rows) > shown else ""
            count = min(len(rows), shown)
            out.print(
                f"✗ {label} is violated: {statement_text(assertion['statement'])}\n"
                f"  {more}{count} counterexample{'' if count == 1 else 's'}:",
                style="red",
                markup=False,
                highlight=False,
            )
            # Values from the database read as values, never as report text.
            out.print(render_table(columns, [tuple(shown_value(v) for v in row) for row in rows[:shown]]))
            if broken:
                said = f"the rules guarantee it where {where}: fix {' and '.join(broken)} first"
                out.print(f"  {said}", markup=False, highlight=False, soft_wrap=True)
            elif proved:
                cause = "a column of text has a collation, or the proof is wrong" if text else "the proof is wrong"
                said = f"yet it was proved{f' where {where}' if where else ''}: {cause}; report a wrong proof as a bug of Synalog"
                out.print(f"  {said}", style="red", markup=False, highlight=False, soft_wrap=True)
        return ok

    try:
        # A deprecated @Engine still names the engine when --engine does not.
        resolved = engine or declared_engine(source, roots) or default_engine or DEFAULT_ENGINE
        if command == "verify":
            validate_or_fail(resolved)
            with session(resolved, project_connection(resolved, project_file), loads) as s:
                warn_of_changes(s)
                ok = verify(resolved, s)
            if not ok:
                sys.exit(1)
        else:  # run
            validate_or_fail(resolved)
            with session(resolved, project_connection(resolved, project_file), loads) as s:
                warn_of_changes(s)
                # run has a database: a violated assertion refuses the program.
                violated = violated_assertions(source, resolved, roots, open_session=s)
                if violated:
                    for error in violated:
                        print_error(error)
                    sys.exit(1)
                for predicate in predicates:
                    columns, rows = run_pred(predicate, resolved, s)
                    if as_csv:
                        writer = csv.writer(sys.stdout)
                        writer.writerow(columns)
                        writer.writerows(rows)
                    else:
                        out.print(render_table(columns, rows))
    except (ValueError, RunnerUnavailable, OSError) as e:
        fail(e)
    except Exception as e:  # a driver or server error: report it, no traceback
        fail(f"{type(e).__name__}: {e}")


if __name__ == "__main__":
    main()
