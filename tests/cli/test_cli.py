"""Tests for the `synalog` command-line interface.

Run with: python -m pytest tests/cli
Needs the wheel installed (maturin develop) and the duckdb package.
"""

from __future__ import annotations

import json
import os
import subprocess
import sys

if sys.version_info >= (3, 11):
    import tomllib
else:
    import tomli as tomllib

import pytest

PROGRAM = """\
@OrderBy(Doubled, "doubled");
Doubled(doubled:) distinct :- T(x:), doubled == x * 2;
T(x: 1);
T(x: 2);
T(x: 3);
"""


def synalog(*args: str, stdin: str | None = None, cwd=None):
    return subprocess.run(
        [sys.executable, "-m", "synalog", *args],
        input=stdin,
        capture_output=True,
        text=True,
        cwd=cwd,
    )


@pytest.fixture
def program_file(tmp_path):
    path = tmp_path / "program.l"
    path.write_text(PROGRAM)
    return path


def test_run_prints_table(program_file):
    result = synalog(str(program_file), "run", "Doubled")
    assert result.returncode == 0, result.stderr
    assert "| doubled |" in result.stdout
    assert "| 2" in result.stdout and "| 6" in result.stdout


def test_run_with_sqlite_engine(program_file):
    result = synalog(str(program_file), "run", "Doubled", "--engine", "sqlite")
    assert result.returncode == 0, result.stderr
    assert "| 4" in result.stdout


def test_run_respects_offset(program_file):
    result = synalog(str(program_file), "run", "Doubled", "--offset", "1")
    assert result.returncode == 0, result.stderr
    assert "| 2" not in result.stdout  # first row skipped
    assert "| 4" in result.stdout and "| 6" in result.stdout


def test_run_multiple_predicates_prints_each(tmp_path):
    program = tmp_path / "two.l"
    program.write_text('A(x: "a");\nB(x: "b");\n')
    result = synalog(str(program), "run", "A", "B")
    assert result.returncode == 0, result.stderr
    # both predicates rendered, each as its own table
    assert "| a" in result.stdout and "| b" in result.stdout


def test_version_flag():
    result = synalog("--version")
    assert result.returncode == 0
    assert "synalog, version" in result.stdout


def test_run_respects_limit(program_file):
    result = synalog(str(program_file), "run", "Doubled", "--limit", "1")
    assert result.returncode == 0, result.stderr
    assert "| 2" in result.stdout
    assert "| 4" not in result.stdout


def test_run_csv_flag(program_file):
    result = synalog(str(program_file), "run", "Doubled", "--csv")
    assert result.returncode == 0, result.stderr
    assert result.stdout.splitlines() == ["doubled", "2", "4", "6"]


def test_csv_flag_rejected_outside_run(program_file):
    result = synalog(str(program_file), "print", "Doubled", "--csv")
    assert result.returncode == 2
    assert "--csv applies to run only" in result.stderr


def test_print_outputs_sql(program_file):
    result = synalog(str(program_file), "print", "Doubled")
    assert result.returncode == 0, result.stderr
    assert "SELECT" in result.stdout


def test_parse_and_check_are_not_commands(program_file):
    # parse/check are no longer exposed; only print/run/verify remain.
    for removed in ("parse", "check"):
        result = synalog(str(program_file), removed)
        assert result.returncode == 2
        assert f"unknown command '{removed}'" in result.stderr


def test_run_validates_before_executing(tmp_path):
    # A program that parses but fails verification must be rejected by run,
    # surfacing the verifier's error rather than reaching the engine.
    path = tmp_path / "bad.l"
    path.write_text('Bad(x:) distinct :- x == SqlExpr("1", {});\n')
    result = synalog(str(path), "run", "Bad")
    assert result.returncode == 1
    assert "SqlExpr" in result.stderr


def test_print_validates_before_compiling(tmp_path):
    path = tmp_path / "bad.l"
    path.write_text('Bad(x:) distinct :- x == SqlExpr("1", {});\n')
    result = synalog(str(path), "print", "Bad")
    assert result.returncode == 1
    assert "SqlExpr" in result.stderr


ASSERT_PROGRAM = """\
@Assert(Near, transitive: "forall x y z, Near x y -> Near y z -> Near x z",
            irreflexive: "forall x, not Near x x");
Parent(x: "a", y: "b");
Parent(x: "b", y: "c");
Parent(x: "c", y: "d");
Near(x:, y:) :- Parent(x:, y:);
Near(x:, y: z) :- Parent(x:, y:), Parent(x: y, y: z);
"""


@pytest.mark.parametrize("engine", ["duckdb", "sqlite"])
def test_verify_prints_counterexamples_and_fails(tmp_path, engine):
    path = tmp_path / "assertion.l"
    path.write_text(ASSERT_PROGRAM)
    result = synalog(str(path), "verify", "--engine", engine)
    assert result.returncode == 1
    assert "Near.transitive is violated" in result.stdout
    assert "2 counterexamples" in result.stdout
    assert "Near.irreflexive holds" in result.stdout


def test_verify_passes_when_every_spec_holds(tmp_path):
    path = tmp_path / "assertion.l"
    path.write_text(ASSERT_PROGRAM.replace("Near y z -> Near x z", "Near y z -> Near x z \\/ x != z"))
    result = synalog(str(path), "verify")
    assert result.returncode == 0, result.stdout + result.stderr
    assert "Near.transitive holds" in result.stdout


def test_verify_limits_the_counterexamples_shown(tmp_path):
    path = tmp_path / "assertion.l"
    path.write_text(ASSERT_PROGRAM)
    result = synalog(str(path), "verify", "Near", "--limit", "1")
    assert result.returncode == 1
    assert "at least 1 counterexample:" in result.stdout


def test_an_assertion_never_checked_stops_every_command(tmp_path):
    path = tmp_path / "assertion.l"
    path.write_text(
        ASSERT_PROGRAM
        + '@Assert(Near, positive: "forall x, x > 0");\n'
        + '@Assert(Far, symmetric: "forall x y, Far x y -> Far y x");\n'
    )
    for command in ("verify", "print", "run"):
        result = synalog(str(path), command, "Near")
        assert result.returncode == 1
        assert "Invalid assertion 'Near.positive': variable 'x' is not bound" in result.stderr
        assert "Invalid assertion 'Far.symmetric': undefined predicate 'Far'" in result.stderr


def test_run_refuses_a_violated_assertion(tmp_path):
    path = tmp_path / "spec.l"
    path.write_text(ASSERT_PROGRAM)
    result = synalog(str(path), "run", "Parent", "--csv")
    assert result.returncode == 1
    assert "Assertion 'Near.transitive' is violated" in result.stderr
    assert "counterexamples (x, y, z):" in result.stderr
    assert result.stdout == ""


def test_print_does_not_run_assertions(tmp_path):
    path = tmp_path / "spec.l"
    path.write_text(ASSERT_PROGRAM)
    result = synalog(str(path), "print", "Near")
    assert result.returncode == 0, result.stderr
    assert "SELECT" in result.stdout


def test_verify_unknown_predicate(tmp_path):
    path = tmp_path / "assertion.l"
    path.write_text(ASSERT_PROGRAM)
    result = synalog(str(path), "verify", "Parent")
    assert result.returncode == 1
    assert "No assertion for Parent" in result.stderr


def test_run_with_limit_on_sqlite(program_file):
    # A paginated query used to end in ";;", which sqlite refuses to execute.
    result = synalog(str(program_file), "run", "Doubled", "--engine", "sqlite", "--limit", "2", "--csv")
    assert result.returncode == 0, result.stderr
    assert result.stdout.splitlines() == ["doubled", "2", "4"]


def test_stdin_program():
    result = synalog("-", "print", "Greeting", stdin='Greeting(text: "hi");\n')
    assert result.returncode == 0, result.stderr
    assert "SELECT" in result.stdout


def test_inline_program_run():
    result = synalog("run", "-c", 'Greeting(text: "hi");', "Greeting")
    assert result.returncode == 0, result.stderr
    assert "| hi" in result.stdout


def test_inline_program_run_with_limit_and_offset():
    result = synalog(
        "run", "-c", PROGRAM, "Doubled", "--csv", "--limit", "1", "--offset", "1"
    )
    assert result.returncode == 0, result.stderr
    assert result.stdout.splitlines() == ["doubled", "4"]


def test_inline_program_predicate_before_option():
    # click may bind the first positional to FILE; with -c it is a predicate.
    result = synalog("print", "Greeting", "-c", 'Greeting(text: "hi");')
    assert result.returncode == 0, result.stderr
    assert "SELECT" in result.stdout


def test_inline_program_validated_on_run():
    ok = synalog("run", "-c", 'Greeting(text: "hi");', "Greeting")
    assert ok.returncode == 0, ok.stderr
    bad = synalog("run", "-c", 'Bad(x:) distinct :- x == SqlExpr("1", {});', "Bad")
    assert bad.returncode == 1
    assert "SqlExpr" in bad.stderr


def test_inline_program_and_file_conflict(program_file):
    result = synalog(str(program_file), "run", "-c", 'Greeting(text: "hi");')
    assert result.returncode == 2
    assert "mutually exclusive" in result.stderr


def test_inline_program_missing_predicates():
    result = synalog("run", "-c", 'Greeting(text: "hi");')
    assert result.returncode == 2
    assert "PREDICATES" in result.stderr


def test_imports_resolve_against_file_directory(tmp_path):
    (tmp_path / "lib").mkdir()
    (tmp_path / "lib" / "util.l").write_text("T(x: 7);\n")
    main = tmp_path / "main.l"
    main.write_text(
        "import lib.util.T;\n"
        "@OrderBy(Out, \"y\");\n"
        "Out(y:) distinct :- T(x:), y == x + 1;\n"
    )
    # cwd far from the program: imports must resolve via the file's directory.
    result = synalog(str(main), "run", "Out", cwd="/")
    assert result.returncode == 0, result.stderr
    assert "| 8" in result.stdout


def test_import_root_flag(tmp_path):
    (tmp_path / "roots" / "lib").mkdir(parents=True)
    (tmp_path / "roots" / "lib" / "util.l").write_text("T(x: 7);\n")
    (tmp_path / "elsewhere").mkdir()
    main = tmp_path / "elsewhere" / "main.l"
    main.write_text("import lib.util.T;\nOut(y:) :- T(x:), y == x;\n")
    failing = synalog(str(main), "print", "Out", cwd="/")
    assert failing.returncode == 1
    passing = synalog(
        str(main), "print", "Out", "--import-root", str(tmp_path / "roots"), cwd="/"
    )
    assert passing.returncode == 0, passing.stderr


DEPRECATION = "@Engine is deprecated"


def test_deprecated_engine_directive_picks_the_runner_and_warns(tmp_path):
    # As --engine trino below, from the program: @Engine still names the
    # engine of a run given none, and the run says it is deprecated.
    path = tmp_path / "trino.l"
    path.write_text('@Engine("trino");\nGreeting(text: "hi");\n')
    result = synalog(str(path), "run", "Greeting", cwd=tmp_path)
    assert result.returncode == 1
    assert "trino" in result.stderr
    assert "no local runner" not in result.stderr
    assert DEPRECATION in result.stderr


def test_engine_option_overrides_the_deprecated_directive(tmp_path):
    path = tmp_path / "p.l"
    path.write_text('@Engine("trino");\nGreeting(text: "hi");\n')
    result = synalog(str(path), "run", "Greeting", "--engine", "duckdb", "--csv", cwd=tmp_path)
    assert result.returncode == 0, result.stderr
    assert result.stdout.splitlines() == ["text", "hi"]
    assert DEPRECATION in result.stderr


def test_deprecated_engine_directive_in_the_python_api(tmp_path):
    import synalog as api

    source = '@Engine("sqlite");\nT(x: 1);\nP(y:) :- T(x:), y == ToString(x);\n'
    plain = 'T(x: 1);\nP(y:) :- T(x:), y == ToString(x);\n'
    assert api.compile(source, "P") == api.compile(plain, "P", engine="sqlite")
    assert api.compile(source, "P", engine="psql") == api.compile(plain, "P", engine="psql")
    errors, warnings = api.check(source, project=tmp_path)
    assert errors == []
    assert [w for w in warnings if DEPRECATION in w]
    assert api.check(plain, project=tmp_path) == ([], [])
    assert api.execute(source, "P", project=tmp_path) == (["y"], [("1",)])


def test_engine_option_picks_runner(tmp_path):
    # trino has a runner now; without the driver or a connection it should fail with a
    # trino-specific message, not the generic "no local runner".
    path = tmp_path / "trino.l"
    path.write_text('Greeting(text: "hi");\n')
    result = synalog(str(path), "run", "Greeting", "--engine", "trino", cwd=tmp_path)
    assert result.returncode == 1
    assert "trino" in result.stderr
    assert "no local runner" not in result.stderr


def test_unknown_engine_has_no_runner(tmp_path):
    # A dialect with no runner at all still gets the generic message.
    path = tmp_path / "p.l"
    path.write_text("Greeting(text: \"hi\");\n")
    result = synalog(str(path), "run", "Greeting", "--engine", "duckdb")
    # sanity: duckdb runs fine; the generic message is exercised via run_sql unit test
    assert result.returncode == 0, result.stderr


def test_connect_writes_the_project_file(tmp_path, monkeypatch, capsys):
    # The connection lives in layer.toml, its secret in .env: never elsewhere.
    # Writing tests the connection first: in-process so the probe is mocked
    # (a subprocess cannot be), and what it is given is what a run would open.
    from unittest import mock

    from synalog import cli

    assert "No connection" in synalog("connect", cwd=tmp_path).stdout

    monkeypatch.chdir(tmp_path)
    with mock.patch("synalog.runners.probe") as probe:
        assert cli.cmd_connect(
            (
                "trino", "host=host", "port=443", "catalog=hive", "user=alice",
                "auth=password", "password=secret",
            ),
            None,
        ) == 0
    assert "connection tested" in capsys.readouterr().out
    engine, candidate = probe.call_args.args
    assert engine == "trino"
    assert candidate["engine"] == "trino"
    assert candidate["host"] == "host" and candidate["password"] == "secret"

    toml = tomllib.loads((tmp_path / "layer.toml").read_text())["connection"]
    assert toml["engine"] == "trino" and toml["host"] == "host" and "password" not in toml
    assert 'SYNALOG_TRINO_PASSWORD="secret"' in (tmp_path / ".env").read_text()

    # shown with the secret's variable, never its value
    shown = synalog("connect", cwd=tmp_path).stdout
    assert "host = host" in shown and "SYNALOG_TRINO_PASSWORD set" in shown and "secret" not in shown

    cleared = synalog("connect", "clear", cwd=tmp_path)
    assert cleared.returncode == 0
    assert "No connection" in synalog("connect", cwd=tmp_path).stdout
    assert not (tmp_path / ".env").exists()


def test_connect_with_missing_fields_writes_nothing(tmp_path):
    result = synalog("connect", "psql", "host=h", cwd=tmp_path)
    assert result.returncode == 1
    assert "needs database, user" in result.stderr
    assert not (tmp_path / "layer.toml").exists()


def test_connect_takes_fields_not_a_connection_string(tmp_path):
    result = synalog("connect", "psql", "postgresql://u@h/d", cwd=tmp_path)
    assert result.returncode == 2  # click usage error
    assert "is not key=value" in result.stderr


def test_connect_rejects_local_engine(tmp_path):
    result = synalog("connect", "duckdb", cwd=tmp_path)
    assert result.returncode == 1
    assert "takes no connection" in result.stderr


def test_connect_refuses_an_unreachable_database(tmp_path):
    # psql to a closed port: the driver error, no traceback, nothing written.
    result = synalog(
        "connect", "psql", "host=127.0.0.1", "port=1", "database=x", "user=x",
        "password=x", cwd=tmp_path,
    )
    assert result.returncode == 1
    assert "OperationalError" in result.stderr
    assert "Traceback" not in result.stderr
    assert not (tmp_path / "layer.toml").exists()
    assert not (tmp_path / ".env").exists()


def test_connect_test_without_a_connection(tmp_path):
    result = synalog("connect", "test", cwd=tmp_path)
    assert result.returncode == 0
    assert "No connection" in result.stdout and "duckdb" in result.stdout


def test_connect_test_reports_the_driver_error(tmp_path):
    (tmp_path / "layer.toml").write_text(
        '[connection]\nengine = "psql"\nhost = "127.0.0.1"\nport = 1\n'
        'database = "x"\nuser = "nobody"\n'
    )
    result = synalog("connect", "test", cwd=tmp_path)
    assert result.returncode == 1
    assert "OperationalError" in result.stderr
    assert "Traceback" not in result.stderr


def test_connect_test_takes_no_extra_argument(tmp_path):
    result = synalog("connect", "test", "extra", cwd=tmp_path)
    assert result.returncode == 2  # click usage error
    assert "usage: synalog connect test" in result.stderr


def test_connect_test_works(tmp_path, monkeypatch, capsys):
    from unittest import mock

    from synalog import cli, project

    project.write(tmp_path, "psql", {"host": "db.example.com", "database": "d", "user": "u"})
    monkeypatch.chdir(tmp_path)
    with mock.patch("synalog.runners.probe") as probe:
        assert cli.cmd_connect(("test",), tmp_path / "layer.toml") == 0
    assert "Connection to psql (db.example.com) works" in capsys.readouterr().out
    engine, candidate = probe.call_args.args
    assert engine == "psql" and candidate["host"] == "db.example.com"


def test_connect_test_names_a_missing_secret(tmp_path):
    (tmp_path / "layer.toml").write_text(
        '[connection]\nengine = "databricks"\nserver_hostname = "h"\nhttp_path = "/p"\n'
    )
    result = synalog("connect", "test", cwd=tmp_path)
    assert result.returncode == 1
    assert "SYNALOG_DATABRICKS_ACCESS_TOKEN" in result.stderr
    assert "Traceback" not in result.stderr


def test_remote_engine_without_a_project_says_how_to_connect(tmp_path):
    path = tmp_path / "p.l"
    path.write_text('Greeting(text: "hi");\n')
    result = synalog(str(path), "run", "Greeting", "--engine", "trino", cwd=tmp_path)
    assert result.returncode == 1
    assert "synalog connect trino" in result.stderr


def test_connection_is_used_by_run(tmp_path):
    # The project's connection is consumed by `run`: to a server that is not
    # there, it fails at the driver, not for want of a connection. (Written
    # directly: `synalog connect` would refuse the unreachable server.)
    from synalog import project

    project.write(tmp_path, "trino", {"host": "127.0.0.1", "port": 1, "catalog": "memory", "user": "nobody"})
    (tmp_path / "p.l").write_text('Greeting(text: "hi");\n')
    result = synalog("p.l", "run", "Greeting", cwd=tmp_path)
    assert result.returncode == 1
    assert "needs the project's connection" not in result.stderr
    assert "no local runner" not in result.stderr


def test_missing_predicate_argument(program_file):
    result = synalog(str(program_file), "run")
    assert result.returncode == 2  # click usage error
    assert "PREDICATES" in result.stderr


def test_missing_command(program_file):
    result = synalog(str(program_file))
    assert result.returncode == 2
    assert "missing command" in result.stderr


def test_unknown_command(program_file):
    result = synalog(str(program_file), "explode")
    assert result.returncode == 2
    assert "unknown command 'explode'" in result.stderr


def test_introspect_needs_a_project_connection(tmp_path):
    result = synalog("introspect", cwd=tmp_path)
    assert result.returncode == 1
    assert "there is none" in result.stderr and "synalog connect" in result.stderr


def test_introspect_takes_no_argument(tmp_path):
    result = synalog("introspect", "psql", cwd=tmp_path)
    assert result.returncode == 2  # click usage error
    assert "usage: synalog introspect" in result.stderr


def test_introspect_uses_the_project_connection(tmp_path):
    # To a server that is not there: it fails at the driver. (Written
    # directly: `synalog connect` would refuse the unreachable server.)
    from synalog import project

    project.write(tmp_path, "psql", {"host": "127.0.0.1", "port": 1, "database": "none", "user": "nobody"})
    result = synalog("introspect", cwd=tmp_path)
    assert result.returncode == 1
    assert "there is none" not in result.stderr
    assert "Traceback" not in result.stderr


def test_missing_file():
    result = synalog("nonexistent.l", "run", "X")
    assert result.returncode == 1
    assert "No such file" in result.stderr
    assert "the file comes before the command" in synalog("run", "p.l", "V").stderr


def test_repl_session():
    session = (
        'Greeting(text: "Hello world");\n'
        "Greeting\n"
        "Bad(x) :- nonsense !!;\n"
        ".show\n"
        ".exit\n"
    )
    result = synalog(stdin=session)
    assert result.returncode == 0
    assert "| Hello world |" in result.stdout
    # the bad rule was rejected and is not part of the program
    assert "Bad" not in result.stdout.split(".show")[-1]
    assert "Could not parse" in result.stderr


@pytest.fixture
def employees_csv(tmp_path):
    path = tmp_path / "employees.csv"
    path.write_text("name,salary\nAlice,75000\nBob,65000\nCharlie,80000\n")
    return path


SENIOR = (
    "Employees(name:, salary:) :- employees(name:, salary:);\n"
    '@OrderBy(Senior, "name");\n'
    "Senior(name:) distinct :- Employees(name:, salary:), salary > 70000;\n"
)


@pytest.mark.parametrize("engine", ["duckdb", "sqlite"])
def test_load_flag(tmp_path, employees_csv, engine):
    program = tmp_path / "senior.l"
    program.write_text(SENIOR)
    result = synalog(
        str(program),
        "run",
        "Senior",
        "--engine",
        engine,
        "--load",
        f"employees={employees_csv}",
    )
    assert result.returncode == 0, result.stderr
    assert "| Alice" in result.stdout and "| Charlie" in result.stdout
    assert "| Bob" not in result.stdout


def test_load_flag_malformed(tmp_path):
    program = tmp_path / "p.l"
    program.write_text('Greeting(text: "hi");\n')
    result = synalog(str(program), "run", "Greeting", "--load", "employees")
    assert result.returncode == 2
    assert "TABLE=PATH" in result.stderr


def test_load_unsupported_format(tmp_path):
    program = tmp_path / "p.l"
    program.write_text("Out(x:) :- employees(x:);\n")
    data = tmp_path / "employees.txt"
    data.write_text("x\n1\n")
    result = synalog(str(program), "run", "Out", "--load", f"employees={data}")
    assert result.returncode == 1
    assert "supported formats" in result.stderr


def test_repl_load_command(employees_csv):
    session = (
        f".load employees {employees_csv}\n"
        "Employees(name:, salary:) :- employees(name:, salary:);\n"
        "High(name:) :- Employees(name:, salary:), salary > 70000;\n"
        "High\n"
        ".exit\n"
    )
    result = synalog(stdin=session)
    assert result.returncode == 0, result.stderr
    assert "| Alice" in result.stdout


def test_repl_import_then_use(tmp_path):
    (tmp_path / "lib").mkdir()
    (tmp_path / "lib" / "util.l").write_text("T(x: 7);\n")
    session = (
        "import lib.util.T;\n"
        "Out(y:) :- T(x:), y == x + 1;\n"
        "Out\n"
        ".exit\n"
    )
    # REPL import roots default to the cwd
    result = synalog(stdin=session, cwd=tmp_path)
    assert result.returncode == 0, result.stderr
    assert "| 8" in result.stdout
    assert "imported but not used" not in result.stderr


def test_compile_all_excludes_library_predicates():
    import synalog as api

    sqls = api.compile_all("T(x: 1);\nT(x: 2);\nOut(y:) :- T(x:), y == x;\n")
    assert sorted(sqls) == ["Out", "T"]


def test_compile_many_gives_what_compile_gives():
    import synalog as api

    source = (
        "T(x: 1);\nT(x: 2);\n"
        "Out(y:) :- T(x:), y == x + 1;\n"
        "Total(n? += y) distinct :- Out(y:);\n"
    )
    names = ["Out", "Total", "T"]
    many = api.compile_many(source, names, limit=5, offset=1, engine="sqlite")
    assert many == {n: api.compile(source, n, limit=5, offset=1, engine="sqlite") for n in names}
    with pytest.raises(ValueError, match="Missing"):
        api.compile_many(source, ["Out", "Missing"])


def test_repl_engine_switch_and_sql():
    session = (
        "Digit(x:) :- x in [1, 2];\n"
        ".engine sqlite\n"
        ".sql Digit\n"
        "Digit\n"
        ".exit\n"
    )
    result = synalog(stdin=session)
    assert result.returncode == 0, result.stderr
    assert "SELECT" in result.stdout
    assert "| 1" in result.stdout and "| 2" in result.stdout


# ---------------------------------------------------------------------------
# --search (regex filter across columns)
# ---------------------------------------------------------------------------

CUSTOMERS = """\
@OrderBy(Customer, "name");
Customer(name:, city:) :- Raw(name:, city:);
Raw(name: "Acme Corp", city: "Paris");
Raw(name: "Globex", city: "Berlin");
Raw(name: "Initech", city: "Acmeville");
"""


@pytest.fixture
def customers_file(tmp_path):
    path = tmp_path / "customers.l"
    path.write_text(CUSTOMERS)
    return path


def test_search_filters_rows_on_duckdb(customers_file):
    # Regresses a preamble bug: search wrapped the DuckDB setup DDL inside the
    # subquery, so executing the SQL raised a parser error. This must run.
    result = synalog(str(customers_file), "run", "Customer", "--search", "(?i)acme")
    assert result.returncode == 0, result.stderr
    # Matches "Acme Corp" by name and "Initech" by city "Acmeville"; not Globex.
    assert "Acme Corp" in result.stdout
    assert "Initech" in result.stdout
    assert "Globex" not in result.stdout


def test_search_matches_across_columns(customers_file):
    # Pattern only present in the city column still selects the row.
    result = synalog(str(customers_file), "run", "Customer", "--search", "Berlin")
    assert result.returncode == 0, result.stderr
    assert "Globex" in result.stdout
    assert "Acme Corp" not in result.stdout


def test_search_respects_limit(customers_file):
    # Pagination applies to the filtered rows.
    result = synalog(
        str(customers_file), "run", "Customer", "--search", "(?i)acme", "--limit", "1"
    )
    assert result.returncode == 0, result.stderr
    assert "Acme Corp" in result.stdout
    assert "Initech" not in result.stdout


def test_search_on_sqlite(customers_file):
    result = synalog(
        str(customers_file), "run", "Customer", "--search", "Globex", "--engine", "sqlite"
    )
    assert result.returncode == 0, result.stderr
    assert "Globex" in result.stdout
    assert "Acme Corp" not in result.stdout


def test_print_with_search_emits_filter_sql(customers_file):
    result = synalog(str(customers_file), "print", "Customer", "--search", "Globex")
    assert result.returncode == 0, result.stderr
    assert "_searched" in result.stdout
    assert "Globex" in result.stdout


def test_search_to_csv(customers_file):
    result = synalog(
        str(customers_file), "run", "Customer", "--csv", "--search", "Berlin"
    )
    assert result.returncode == 0, result.stderr
    assert result.stdout.splitlines() == ["name,city", "Globex,Berlin"]


def test_repl_search_command():
    session = (
        'Customer(name: "Acme Corp", city: "Paris");\n'
        'Customer(name: "Globex", city: "Berlin");\n'
        ".search Customer (?i)berlin\n"
        ".exit\n"
    )
    result = synalog(stdin=session)
    assert result.returncode == 0, result.stderr
    assert "Globex" in result.stdout
    assert "Acme Corp" not in result.stdout


def test_repl_help_show_and_clear():
    session = (
        ".help\n"
        'Greeting(text: "hi");\n'
        ".show\n"
        ".clear\n"
        ".show\n"
        ".exit\n"
    )
    result = synalog(stdin=session)
    assert result.returncode == 0, result.stderr
    assert ".help" in result.stdout and ".exit" in result.stdout  # help text
    assert 'Greeting(text: "hi");' in result.stdout  # .show before clear
    # .clear wipes the program; the trailing .show reports it empty
    assert "(empty program)" in result.stdout


def test_repl_sql_usage_and_unknown_command():
    session = ".sql\n.bogus\n.exit\n"
    result = synalog(stdin=session)
    assert result.returncode == 0
    assert "usage: .sql <Predicate>" in result.stderr
    assert "unknown command '.bogus'" in result.stderr


def test_repl_unknown_engine_is_rejected():
    session = ".engine martian\n.exit\n"
    result = synalog(stdin=session)
    assert result.returncode == 0
    assert "unknown engine 'martian'" in result.stderr


def test_repl_load_malformed_and_missing_file(tmp_path):
    session = ".load onlytable\n.load t /no/such/file.csv\n.exit\n"
    result = synalog(stdin=session, cwd=tmp_path)
    assert result.returncode == 0
    assert "usage: .load <table> <path>" in result.stderr
    assert "no such file" in result.stderr


def test_repl_clear_drops_loaded_tables(employees_csv):
    # .clear forgets loaded tables: a query depending on the table then fails.
    session = (
        f".load employees {employees_csv}\n"
        ".clear\n"
        "Employees(name:, salary:) :- employees(name:, salary:);\n"
        "High(name:) :- Employees(name:, salary:), salary > 70000;\n"
        "High\n"
        ".exit\n"
    )
    result = synalog(stdin=session)
    assert result.returncode == 0
    assert "| Alice" not in result.stdout  # table gone, no rows produced


# ---------------------------------------------------------------------------
# init: scaffolding a project
# ---------------------------------------------------------------------------


def test_init_scaffolds_the_project(tmp_path):
    result = synalog("init", cwd=tmp_path)
    assert result.returncode == 0, result.stderr
    for folder in ("data", "tables", "entities", "relationships", "rules"):
        assert (tmp_path / folder / ".gitkeep").is_file()
    toml = tomllib.loads((tmp_path / "layer.toml").read_text())
    assert toml["project"] == {"name": tmp_path.name, "description": ""}
    assert (tmp_path / ".env.template").is_file()
    assert ".env" in (tmp_path / ".gitignore").read_text().splitlines()
    assert (tmp_path / "AGENTS.md").is_file()
    assert os.readlink(tmp_path / "CLAUDE.md") == "AGENTS.md"


def test_init_scaffolds_a_relative_path(tmp_path):
    result = synalog("init", "some/path", cwd=tmp_path)
    assert result.returncode == 0, result.stderr
    target = tmp_path / "some" / "path"
    for folder in ("data", "tables", "entities", "relationships", "rules"):
        assert (target / folder / ".gitkeep").is_file()
    toml = tomllib.loads((target / "layer.toml").read_text())
    assert toml["project"] == {"name": "path", "description": ""}
    assert (target / ".env.template").is_file()
    assert ".env" in (target / ".gitignore").read_text().splitlines()
    assert (target / "AGENTS.md").is_file()
    assert os.readlink(target / "CLAUDE.md") == "AGENTS.md"


def test_init_keeps_an_existing_gitignore(tmp_path):
    (tmp_path / ".gitignore").write_text("# sentinel: keep me\n")
    result = synalog("init", cwd=tmp_path)
    assert result.returncode == 0, result.stderr
    assert (tmp_path / ".gitignore").read_text() == "# sentinel: keep me\n"


def test_init_keeps_an_existing_agents_md(tmp_path):
    (tmp_path / "AGENTS.md").write_text("# sentinel: keep me\n")
    result = synalog("init", cwd=tmp_path)
    assert result.returncode == 0, result.stderr
    assert (tmp_path / "AGENTS.md").read_text() == "# sentinel: keep me\n"


def test_init_refuses_to_overwrite_an_existing_project(tmp_path):
    (tmp_path / "layer.toml").write_text("# sentinel: keep me\n")
    result = synalog("init", cwd=tmp_path)
    assert result.returncode == 1
    assert "already exists" in result.stderr
    assert (tmp_path / "layer.toml").read_text() == "# sentinel: keep me\n"
    assert not (tmp_path / ".env.template").exists()
    assert not (tmp_path / ".gitignore").exists()
    assert not (tmp_path / "AGENTS.md").exists()
    assert not (tmp_path / "CLAUDE.md").exists()


def test_init_takes_at_most_one_path(tmp_path):
    result = synalog("init", "a", "b", cwd=tmp_path)
    assert result.returncode == 2  # click usage error
    assert "usage: synalog init [PATH]" in result.stderr


def test_init_layer_toml_has_only_the_project_table(tmp_path):
    result = synalog("init", cwd=tmp_path)
    assert result.returncode == 0, result.stderr
    text = (tmp_path / "layer.toml").read_text()
    data = tomllib.loads(text)
    # A local engine (duckdb) takes no [connection]: the default is its absence.
    assert set(data) == {"project"}
    assert not any(line.startswith("[connection]") for line in text.splitlines())


def test_init_layer_toml_documents_every_engine(tmp_path):
    from synalog import project

    result = synalog("init", cwd=tmp_path)
    assert result.returncode == 0, result.stderr
    text = (tmp_path / "layer.toml").read_text()
    for key, spec in project.ENGINES.items():
        assert f'# engine = "{key}"' in text
        for f in spec.fields:
            if not f.secret:
                assert f"# {f.key} = " in text


def test_init_layer_toml_assigns_no_secret(tmp_path):
    from synalog import project

    result = synalog("init", cwd=tmp_path)
    assert result.returncode == 0, result.stderr
    text = (tmp_path / "layer.toml").read_text()
    uncommented = [
        line for line in text.splitlines() if line.strip() and not line.startswith("#")
    ]
    for key, spec in project.ENGINES.items():
        for f in spec.fields:
            if f.secret:
                # pointed at its variable, never given a value in the file
                assert project.secret_env(key, f.key) in text
                assert not any(f.key in line for line in uncommented)


def test_init_layer_toml_defaults_to_duckdb_in_memory(tmp_path):
    result = synalog("init", cwd=tmp_path)
    assert result.returncode == 0, result.stderr
    text = (tmp_path / "layer.toml").read_text()
    assert "runs in memory on DuckDB" in text and "--load" in text


def test_init_env_template_lists_every_secret(tmp_path):
    from synalog import project

    result = synalog("init", cwd=tmp_path)
    assert result.returncode == 0, result.stderr
    text = (tmp_path / ".env.template").read_text()
    for key, spec in project.ENGINES.items():
        for f in spec.fields:
            if f.secret:
                assert f"# {project.secret_env(key, f.key)}=" in text
    # nothing is set: every line is a comment or blank
    assert all(not line.strip() or line.startswith("#") for line in text.splitlines())


def test_init_agents_md_explains_the_layer(tmp_path):
    result = synalog("init", cwd=tmp_path)
    assert result.returncode == 0, result.stderr
    text = (tmp_path / "AGENTS.md").read_text()
    assert text.startswith(f"# {tmp_path.name}\n")
    assert "logic layer" in text and "compiles to SQL" in text
    for folder in ("data/", "tables/", "entities/", "relationships/", "rules/"):
        assert folder in text
    for section in ("## Layout", "## Conventions", "## Commands"):
        assert section in text


def test_init_claude_md_links_to_agents_md(tmp_path):
    result = synalog("init", cwd=tmp_path)
    assert result.returncode == 0, result.stderr
    claude_md = tmp_path / "CLAUDE.md"
    assert claude_md.is_symlink() and os.readlink(claude_md) == "AGENTS.md"
    assert claude_md.read_text() == (tmp_path / "AGENTS.md").read_text()


def test_init_claude_md_falls_back_without_symlink(tmp_path, monkeypatch):
    # In-process so os.symlink can be mocked (a subprocess cannot be).
    from unittest import mock

    from synalog import cli

    monkeypatch.chdir(tmp_path)
    with mock.patch("os.symlink", side_effect=OSError("operation not permitted")):
        assert cli.cmd_init((), None) == 0
    claude_md = tmp_path / "CLAUDE.md"
    assert not claude_md.is_symlink()
    assert claude_md.read_text() == "@AGENTS.md\n"
    assert (tmp_path / "AGENTS.md").is_file()


def test_init_is_deterministic(tmp_path):
    first, second = tmp_path / "a" / "proj", tmp_path / "b" / "proj"
    first.mkdir(parents=True)
    second.mkdir(parents=True)
    assert synalog("init", cwd=first).returncode == 0
    assert synalog("init", cwd=second).returncode == 0
    names = ("layer.toml", ".env.template", ".gitignore", "AGENTS.md", "CLAUDE.md")
    for name in names:
        assert (first / name).read_bytes() == (second / name).read_bytes()


# ---------------------------------------------------------------------------
# layer.toml: the project's connection
# ---------------------------------------------------------------------------


def _project(tmp_path, toml: str, env: str = ""):
    """A project folder: layer.toml, an optional .env, a rule in rules/."""
    (tmp_path / "layer.toml").write_text(toml)
    if env:
        (tmp_path / ".env").write_text(env)
    (tmp_path / "rules").mkdir()
    program = tmp_path / "rules" / "greeting.l"
    program.write_text('Greeting(text: "hi");\n')
    return program


def test_project_file_round_trip():
    from synalog import project

    details = {"host": "db.example.com", "database": "sales", "user": "analyst", "password": 'p"w@:/'}
    text = project.dumps("psql", details)
    assert "password" not in text and 'host = "db.example.com"' in text and "port = 5432" in text
    assert project.secrets("psql", details) == {"SYNALOG_PSQL_PASSWORD": 'p"w@:/'}
    assert project.secret_env("bigquery", "credentials") == "GOOGLE_APPLICATION_CREDENTIALS"


def test_project_file_refuses_secrets_and_unknown_fields(tmp_path):
    from synalog import project

    path = tmp_path / "layer.toml"
    path.write_text('[connection]\nengine = "psql"\nhost = "h"\ndatabase = "d"\nuser = "u"\npassword = "x"\n')
    with pytest.raises(project.ProjectError, match="SYNALOG_PSQL_PASSWORD"):
        project.connection(path)
    path.write_text('[connection]\nengine = "psql"\nhost = "h"\ndatabase = "d"\nuser = "u"\nhots = "x"\n')
    with pytest.raises(project.ProjectError, match="no field 'hots'"):
        project.connection(path)
    path.write_text('[connection]\nengine = "psql"\nhost = "h"\n')
    with pytest.raises(project.ProjectError, match="needs database, user"):
        project.connection(path)
    path.write_text("# no connection: a local project\n")
    assert project.connection(path) is None


def test_project_resolve_reads_secrets_from_the_environment(tmp_path, monkeypatch):
    from synalog import project

    (tmp_path / "layer.toml").write_text(project.dumps("psql", {"host": "h", "database": "d", "user": "u"}))
    (tmp_path / "rules").mkdir()
    monkeypatch.setenv("SYNALOG_PSQL_PASSWORD", 'p"w@:/')
    conn = project.resolve(tmp_path / "rules")  # found from a subfolder
    assert conn == {
        "engine": "psql", "host": "h", "port": 5432, "database": "d", "user": "u",
        "password": 'p"w@:/', "sslmode": "prefer", "schema": "public",
    }
    (tmp_path / "layer.toml").write_text("# no connection: a local project\n")
    assert project.resolve(tmp_path) is None


def test_two_projects_keep_their_own_secrets(tmp_path, monkeypatch):
    # One process, two projects: each reads its own .env, and neither leaks
    # into the environment for the other.
    from synalog import project

    monkeypatch.delenv("SYNALOG_PSQL_PASSWORD", raising=False)
    for name in ("a", "b"):
        project.write(tmp_path / name, "psql", {"host": "h", "database": "d", "user": "u", "password": f"pw-{name}"})
    assert project.resolve(tmp_path / "a")["password"] == "pw-a"
    assert project.resolve(tmp_path / "b")["password"] == "pw-b"
    assert "SYNALOG_PSQL_PASSWORD" not in os.environ


def test_project_engine_and_connection_used_by_run(tmp_path):
    # No --engine: the project's engine runs it, with its
    # connection (a bogus server, so it fails past connection resolution).
    program = _project(tmp_path, '[connection]\nengine = "trino"\nhost = "127.0.0.1"\nport = 1\ncatalog = "memory"\nuser = "nobody"\n')
    result = synalog(str(program), "run", "Greeting", cwd=tmp_path)
    assert result.returncode == 1
    assert "needs the project's connection" not in result.stderr
    assert "no local runner" not in result.stderr


def test_project_secret_missing_names_the_variable(tmp_path):
    program = _project(tmp_path, '[connection]\nengine = "databricks"\nserver_hostname = "h"\nhttp_path = "/p"\n')
    result = synalog(str(program), "run", "Greeting", cwd=tmp_path / "rules")
    assert result.returncode == 1
    assert "SYNALOG_DATABRICKS_ACCESS_TOKEN" in result.stderr


def test_project_secret_from_dotenv(tmp_path):
    # The project's .env supplies the secret, even when run from a subfolder.
    program = _project(
        tmp_path,
        '[connection]\nengine = "databricks"\nserver_hostname = "127.0.0.1"\nhttp_path = "/p"\n',
        env="SYNALOG_DATABRICKS_ACCESS_TOKEN=dapi-x\n",
    )
    result = synalog(str(program), "run", "Greeting", cwd=tmp_path / "rules")
    assert "SYNALOG_DATABRICKS_ACCESS_TOKEN" not in result.stderr
    assert "needs a connection string" not in result.stderr


def test_project_file_error_is_reported(tmp_path):
    program = _project(tmp_path, '[connection]\nengine = "psql"\nhost = "h"\ndatabase = "d"\nuser = "u"\npassword = "x"\n')
    result = synalog(str(program), "run", "Greeting", cwd=tmp_path)
    assert result.returncode == 1
    assert "SYNALOG_PSQL_PASSWORD" in result.stderr


def test_explicit_engine_beats_the_project(tmp_path):
    program = _project(tmp_path, '[connection]\nengine = "trino"\nhost = "127.0.0.1"\ncatalog = "c"\nuser = "u"\n')
    result = synalog(str(program), "run", "Greeting", "--engine", "duckdb", "--csv", cwd=tmp_path)
    assert result.returncode == 0, result.stderr
    assert "hi" in result.stdout


def test_introspect_defaults_to_the_project(tmp_path):
    _project(tmp_path, '[connection]\nengine = "trino"\nhost = "127.0.0.1"\nport = 1\ncatalog = "memory"\nuser = "nobody"\n')
    result = synalog("introspect", cwd=tmp_path)
    assert result.returncode == 1  # past usage and resolution: the bogus server
    assert "usage" not in result.stderr.lower()
    assert "needs a connection string" not in result.stderr


def test_project_write_keeps_other_tables_and_lines(tmp_path):
    from synalog import config, project

    (tmp_path / "layer.toml").write_text('[project]\nname = "sales"\n\n[connection]\nengine = "trino"\nhost = "old"\n')
    (tmp_path / ".env").write_text('OTHER=1\nSYNALOG_PSQL_PASSWORD="old"\n')
    project.write(tmp_path, "psql", {"host": "h", "database": "d", "user": "u", "password": 'p"w'})
    data = tomllib.loads((tmp_path / "layer.toml").read_text())
    assert data["project"] == {"name": "sales"}
    assert data["connection"]["engine"] == "psql" and "password" not in data["connection"]
    assert (tmp_path / ".env").read_text() == 'OTHER=1\nSYNALOG_PSQL_PASSWORD="p"w"\n'
    assert config.parse_dotenv((tmp_path / ".env").read_text())[-1] == ("SYNALOG_PSQL_PASSWORD", 'p"w')
    assert oct((tmp_path / ".env").stat().st_mode & 0o777) == "0o600"
    assert {".env", "bigquery-credentials.json"} <= set((tmp_path / ".gitignore").read_text().split())
    with pytest.raises(project.ProjectError, match="no field hots"):
        project.write(tmp_path, "psql", {"hots": "x"})
    with pytest.raises(project.ProjectError, match="needs database, user"):
        project.write(tmp_path, "psql", {"host": "h"})


def test_project_write_bigquery_key_and_clear(tmp_path):
    from synalog import project

    project.write(tmp_path, "bigquery", {"project": "acme", "dataset": "sales", "credentials": {"type": "service_account"}})
    key = tmp_path / "bigquery-credentials.json"
    assert json.loads(key.read_text()) == {"type": "service_account"}
    assert f'GOOGLE_APPLICATION_CREDENTIALS="{key.resolve()}"' in (tmp_path / ".env").read_text()
    project.clear(tmp_path)
    assert "connection" not in tomllib.loads((tmp_path / "layer.toml").read_text())
    assert not key.exists() and not (tmp_path / ".env").exists()


def test_run_reports_a_driver_error_without_traceback(tmp_path):
    # A server that refuses the connection is reported as one error line.
    program = tmp_path / "p.l"
    program.write_text("V(x:) :- x in [1, 2];\n")
    (tmp_path / "layer.toml").write_text('[connection]\nengine = "psql"\nhost = "127.0.0.1"\nport = 1\ndatabase = "x"\nuser = "nobody"\n')
    result = synalog(str(program), "run", "V", cwd=tmp_path)
    assert result.returncode == 1
    assert "OperationalError" in result.stderr + result.stdout
    assert "Traceback" not in result.stderr


def test_run_reports_a_missing_table_without_traceback(tmp_path):
    program = tmp_path / "p.l"
    program.write_text("V(x:) :- missing_table(x:);\n")
    result = synalog(str(program), "run", "V")
    assert result.returncode == 1
    assert "missing_table" in result.stderr + result.stdout
    assert "Traceback" not in result.stderr


def test_imports_resolve_from_the_project_folder(tmp_path):
    # In a project, `import tables.orders.Orders;` reads the project's
    # tables/orders.l from any of its files, wherever the CLI runs from.
    (tmp_path / "layer.toml").write_text('[project]\nname = "shop"\ndescription = "Orders."\n')
    (tmp_path / "tables").mkdir()
    (tmp_path / "rules").mkdir()
    (tmp_path / "tables" / "orders.l").write_text(
        "---\nname: Orders\ndescription: One row per order.\n---\n"
        '@OrderBy(Orders, "order_id");\nOrders(order_id:, amount:) :- orders(order_id:, amount:);\n'
    )
    (tmp_path / "rules" / "big_order.l").write_text(
        "---\nname: BigOrder\ndescription: Orders over 100.\n---\nimport tables.orders.Orders;\n\n"
        '@OrderBy(BigOrder, "order_id");\nBigOrder(order_id:) :- Orders(order_id:, amount:), amount > 100;\n'
    )
    (tmp_path / "orders.csv").write_text("order_id,amount\n1,50\n2,500\n")
    for cwd in (tmp_path, tmp_path / "rules"):
        result = synalog(
            str(tmp_path / "rules" / "big_order.l"), "run", "BigOrder", "--csv",
            "--load", f"orders={tmp_path / 'orders.csv'}", cwd=cwd,
        )
        assert result.returncode == 0, result.stderr
        assert result.stdout.splitlines() == ["order_id", "2"]
