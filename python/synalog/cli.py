# License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

"""Command-line interface for synalog, built on click and rich.

One-shot mode:

    synalog program.l print Predicate ...   print compiled SQL
    synalog program.l run Predicate ...     execute and print a table
    synalog program.l run Predicate --csv   execute and print CSV

Both ``print`` and ``run`` validate the whole program first and abort with the
verifier's errors if it is invalid.

``-`` as the file reads the program from stdin; ``-c PROGRAM`` passes the
program text inline (like ``python -c``), replacing FILE. ``--engine``
is the SQL dialect the program runs on (default: the one a deprecated
``@Engine`` names, else the project's, else duckdb). ``--load table=path`` loads a
csv/tsv/json/jsonl/parquet file as a table before running. ``import
path.to.file.Pred;`` statements resolve ``path/to/file.l`` against the
program file's directory, then the current directory (override with
``--import-root``).

Interactive mode (like ``python``): run ``synalog`` with no arguments; the
options above also apply to the session.
"""

from __future__ import annotations

import contextlib
import csv
import os
import re
import sys
from pathlib import Path

import click
from rich import box
from rich.console import Console
from rich.syntax import Syntax
from rich.table import Table
from rich.text import Text

from . import __version__, project, runners
from ._synalog import (
    SUPPORTED_ENGINES,
    check,
    compile,
    parse,
    plan,
    search,
    assertions,
    declared_engine,
    statement_text,
)
from .checking import project_engine as _project_engine, shown_value, violated_assertions
from .runners import RunnerUnavailable, run_plan, run_sql, session

DEFAULT_ENGINE = "duckdb"

COMMANDS = ("print", "run", "verify")

#: Counterexamples shown per violated assertion by `verify`, unless --limit is given.
VERIFY_LIMIT = 5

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


def print_sql(sql: str) -> None:
    if out.is_terminal:
        out.print(Syntax(sql, "sql", background_color="default"))
    else:
        click.echo(sql)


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


def _candidate(engine: str, fields: dict) -> tuple[dict, dict[str, str]]:
    """The connection the given fields describe, resolved as it would be once
    written — defaults filled, secrets taken from the fields first, then the
    environment — and the fields' secrets named by variable: some drivers
    (BigQuery's client) read only the environment."""
    overlay = {
        project.secret_env(engine, f.key): str(fields[f.key])
        for f in project.ENGINES[engine].fields
        if f.secret and fields.get(f.key) not in (None, "")
    }
    resolved = project.details({"engine": engine, **fields}, env={**os.environ, **overlay})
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
        candidate, overlay = _candidate(engine, fields)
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
    where = conn.get("host") or conn.get("server_hostname") or conn.get("project")
    click.echo(f"Connection to {conn['engine']} ({where}) works")
    return 0


_CONNECT_USAGE = "Connect the project with: synalog connect <engine> key=value ..."


# ---------------------------------------------------------------------------
# Schema introspection (introspect)
# ---------------------------------------------------------------------------


def cmd_introspect(args: tuple[str, ...], project_file: Path | None) -> int:
    """Write the project's table files from its database's schema.

    \b
    synalog introspect                   introspect the project's connection (layer.toml)

    Each table becomes a file of the project's tables/ folder (a file that
    exists keeps its front matter).
    """
    from .introspect import INTROSPECTABLE, catalog, tables, write_tables

    if args:
        raise click.UsageError("usage: synalog introspect (in a project: its layer.toml names the database)")
    try:
        engine = _project_engine(project_file)
    except ValueError as e:
        fail(e)
    if engine is None:
        fail("introspect reads the project's database, and there is none. " + _CONNECT_USAGE)
    if engine not in INTROSPECTABLE:
        fail(
            f"'{engine}' cannot be introspected: write its tables/ by hand;"
            f" engines with a catalog: {', '.join(INTROSPECTABLE)}"
        )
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
    help="With print/run: keep only rows where some column matches"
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
    "--load",
    "loads",
    multiple=True,
    metavar="TABLE=PATH",
    callback=_load_callback,
    help="Load a csv/tsv/json/jsonl/parquet file as TABLE before running"
    " (repeatable).",
)
def main(args, inline, engine, limit, offset, as_csv, search_pattern,
         import_root, loads):
    """Synalog: logic programming compiling to SQL.

    \b
    One-shot commands, in logica's FILE-first order:
      synalog program.l print Predicate ...   print compiled SQL
      synalog program.l run Predicate ...     execute and print a table
      synalog program.l run Predicate --csv   execute and print CSV
      synalog program.l verify [Predicate ...] check the @Assert statements
      synalog init [PATH]                     scaffold a layer project
      synalog connect ENGINE KEY=VALUE ...    connect the project to its database
      synalog introspect [ENGINE]             write a project's tables/ from its database

    print, run and verify validate the whole program first, aborting with the
    verifier's errors if it is invalid. run also checks the @Assert statements
    against the database and refuses a program that violates one.

    verify runs every @Assert of the program (or of the given predicates) against
    the database and prints the counterexamples of those that do not hold
    (--limit of them, 5 by default); it exits 1 if any assertion is violated.

    Add --search REGEX to print/run to keep only rows where some
    column matches REGEX (engine-native regex, not a SQL LIKE pattern), e.g.
    'synalog program.l run Customers --search "(?i)acme"'.

    '-' as FILE reads the program from stdin; -c PROGRAM passes the program
    text inline instead of FILE. With no arguments, starts an interactive
    session (the options apply to it too).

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
        sys.exit(cmd_introspect(args[1:], project_file))
    try:
        default_engine = _project_engine(project_file)
    except ValueError as e:
        fail(e)
    if inline is None:
        if not args:
            sys.exit(Repl(engine or default_engine or DEFAULT_ENGINE, project_file, import_roots(None, import_root), loads).run())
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
    if as_csv and command != "run":
        raise click.UsageError("--csv applies to run only: remove it, or use run")

    roots = import_roots(file, import_root)

    def compile_pred(predicate: str, eng: str) -> str:
        """Compile a predicate to SQL, applying --search when given."""
        if search_pattern is not None:
            return search(
                source,
                predicate,
                search_pattern,
                limit=limit,
                offset=offset,
                engine=eng,
                import_root=roots,
            )
        return compile(
            source,
            predicate,
            limit=limit,
            offset=offset,
            engine=eng,
            import_root=roots,
        )

    def validate_or_fail(eng: str) -> None:
        """Run the verifier over the whole program; abort on any error."""
        errors, warnings = check(source, engine=eng, import_root=roots)
        for warning in warnings:
            print_warning(warning)
        if errors:
            for error in errors:
                print_error(error)
            sys.exit(1)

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
        )
        return run_plan(steps, open_session)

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
        ok = True
        for assertion in selected:
            label = f"{assertion['predicate']}.{assertion['name']}"
            if assertion["status"] != "unchecked":
                detail = f": {assertion['detail']}" if assertion["detail"] else ""
                out.print(f"- {label} {assertion['status']}{detail}", style="yellow", markup=False, highlight=False)
                continue
            # One row past the limit tells whether there are more.
            columns, rows = run_pred(
                assertion["predicate"], eng, open_session, assertion=assertion["name"], rows_limit=shown + 1
            )
            if not rows:
                out.print(f"✓ {label} holds", style="green", markup=False, highlight=False)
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
        return ok

    try:
        # A deprecated @Engine still names the engine when --engine does not.
        resolved = engine or declared_engine(source, roots) or default_engine or DEFAULT_ENGINE
        if command == "verify":
            validate_or_fail(resolved)
            with session(resolved, project_connection(resolved, project_file), loads) as s:
                ok = verify(resolved, s)
            if not ok:
                sys.exit(1)
        elif command == "print":
            validate_or_fail(resolved)
            for predicate in predicates:
                sql = compile_pred(predicate, resolved)
                print_sql(sql.rstrip(";\n") + ";")
        else:  # run
            validate_or_fail(resolved)
            with session(resolved, project_connection(resolved, project_file), loads) as s:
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


# ---------------------------------------------------------------------------
# REPL
# ---------------------------------------------------------------------------

REPL_HELP = """\
Type a rule ending with ';' to add it to the program.
Type a predicate name to compile and run it.

Commands:
  .help              show this message
  .show              show the current program
  .sql <Pred>        print the SQL compiled for a predicate
  .search <Pred> <re> run <Pred>, keeping rows where a column matches regex <re>
  .engine <name>     switch engine ({engines})
  .load <tbl> <path> load a csv/tsv/json/jsonl/parquet file as a table
  .clear             discard the program and loaded tables
  .exit              leave (also Ctrl-D)
"""

_PREDICATE_QUERY = re.compile(r"^[A-Z][A-Za-z0-9_]*;?$")


class Repl:
    def __init__(
        self,
        engine: str | None,
        project_file: Path | None,
        roots: list[str],
        loads: list[tuple[str, str]],
    ):
        self.statements: list[str] = []
        self.engine = engine or DEFAULT_ENGINE
        self.project_file = project_file
        self.roots = roots
        self.loads = list(loads)

    @property
    def source(self) -> str:
        return "\n".join(self.statements)

    def run(self) -> int:
        try:
            import readline  # noqa: F401  (line editing + history)
        except ImportError:
            pass

        out.print(
            f"Synalog {__version__} on [bold]{self.engine}[/bold]"
            ". Type .help for help.",
            highlight=False,
        )
        while True:
            try:
                line = input(">>> ")
            except EOFError:
                print()
                return 0
            except KeyboardInterrupt:
                print("\nKeyboardInterrupt")
                continue
            try:
                if not self.dispatch(line):
                    return 0
            except KeyboardInterrupt:
                print("\nKeyboardInterrupt")

    def dispatch(self, line: str) -> bool:
        """Handle one input line; returns False to leave the REPL."""
        stripped = line.strip()
        if not stripped:
            return True
        if stripped.startswith("."):
            return self.command(stripped)
        if _PREDICATE_QUERY.match(stripped):
            self.query(stripped.rstrip(";"))
            return True
        self.add_statement(self.read_statement(line))
        return True

    def read_statement(self, first_line: str) -> str:
        """Keep reading continuation lines until the statement ends with ';'."""
        lines = [first_line]
        while not lines[-1].rstrip().endswith(";"):
            try:
                lines.append(input("... "))
            except EOFError:
                print()
                break
        return "\n".join(lines)

    def add_statement(self, statement: str) -> None:
        candidate = self.source + "\n" + statement if self.statements else statement
        try:
            errors, _ = check(candidate, engine=self.engine, import_root=self.roots)
        except ValueError as e:
            # An import is only "used" once a later rule references it; in an
            # interactive session that rule comes after, so defer this check.
            if "imported but not used" in str(e):
                self.statements.append(statement)
                return
            print_error(e)
            return
        if errors:
            for error in errors:
                print_error(error)
            return
        self.statements.append(statement)

    def query(self, predicate: str, pattern: str | None = None) -> None:
        try:
            steps = plan(
                self.source, predicate, engine=self.engine, import_root=self.roots, pattern=pattern
            )
            connection = project_connection(self.engine, self.project_file)
            with session(self.engine, connection, self.loads) as s:
                columns, rows = run_plan(steps, s)
        except (ValueError, RunnerUnavailable, OSError) as e:
            print_error(e)
            return
        except Exception as e:  # driver errors: report, keep the session alive
            print_error(f"{type(e).__name__}: {e}")
            return
        out.print(render_table(columns, rows))

    def command(self, line: str) -> bool:
        name, _, argument = line.partition(" ")
        argument = argument.strip()
        if name in (".exit", ".quit"):
            return False
        if name == ".help":
            click.echo(REPL_HELP.format(engines=", ".join(SUPPORTED_ENGINES)), nl=False)
        elif name == ".show":
            for table, path in self.loads:
                click.echo(f"# loaded: {table} <- {path}")
            click.echo(self.source if self.statements else "(empty program)")
        elif name == ".sql":
            if not argument:
                print_error("usage: .sql <Predicate>")
            else:
                try:
                    print_sql(
                        compile(
                            self.source,
                            argument,
                            engine=self.engine,
                            import_root=self.roots,
                        )
                    )
                except ValueError as e:
                    print_error(e)
        elif name == ".search":
            predicate, _, pattern = argument.partition(" ")
            pattern = pattern.strip()
            if not predicate or not pattern:
                print_error("usage: .search <Predicate> <regex>")
            else:
                self.query(predicate, pattern)
        elif name == ".engine":
            if argument not in SUPPORTED_ENGINES:
                print_error(
                    f"unknown engine '{argument}';"
                    f" supported: {', '.join(SUPPORTED_ENGINES)}"
                )
            else:
                self.engine = argument
        elif name == ".load":
            table, _, path = argument.partition(" ")
            path = path.strip()
            if not table or not path:
                print_error("usage: .load <table> <path>")
            elif not os.path.exists(path):
                print_error(f"no such file: {path} (check the path, relative to the current directory)")
            else:
                # replace an earlier load of the same table
                self.loads = [(t, p) for t, p in self.loads if t != table]
                self.loads.append((table, path))
        elif name == ".clear":
            self.statements = []
            self.loads = []
        else:
            print_error(f"unknown command '{name}': try .help")
        return True


if __name__ == "__main__":
    main()
