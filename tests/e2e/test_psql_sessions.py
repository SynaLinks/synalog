"""PostgreSQL sessions as `synalog.execute` opens them (`PsqlSession`): two
plans running at once, a source changing while a plan runs, a session that
may only read."""

from __future__ import annotations

import os
import threading
import uuid
from urllib.parse import urlparse

import pytest

pytestmark = pytest.mark.engine("psql")


def _connection(user=None, password=None) -> dict:
    dsn = urlparse(
        os.environ.get(
            "SYNALOG_E2E_PSQL_DSN",
            "postgresql://synalog:synalog@localhost:{}/synalog".format(os.environ.get("SYNALOG_E2E_PSQL_PORT", "5433")),
        )
    )
    return {
        "host": dsn.hostname,
        "port": dsn.port or 5432,
        "database": dsn.path.lstrip("/"),
        "user": user or dsn.username,
        "password": password if user else dsn.password,
        "schema": "public",
    }


@pytest.fixture
def admin(runner_for):
    import psycopg

    runner_for("psql")  # skips when the server is unavailable
    c = _connection()
    conn = psycopg.connect(
        host=c["host"], port=c["port"], dbname=c["database"], user=c["user"], password=c["password"], autocommit=True
    )
    yield conn
    conn.close()


def test_concurrent_plans_take_turns_on_a_grounded_table(admin):
    """Two runs grounding the same predicate write the same table: the second
    waits for the first to end, and each reads its own rows. Also when the
    table does not exist yet."""
    import synalog
    from synalog.runners import PsqlSession, run_plan

    sources = {
        "A": "@Ground(Q); Q(x: 1); R(x:) :- Q(x:);",
        "B": "@Ground(Q); Q(x: 2); R(x:) :- Q(x:);",
    }
    ready = {name: threading.Event() for name in sources}
    release = {name: threading.Event() for name in sources}
    answers = {}

    class PausingSession(PsqlSession):
        """Waits before the final SELECT: the runs interleave."""

        def __init__(self, name):
            self.name = name
            super().__init__(_connection())

        def run(self, script):
            if script.lstrip().startswith("SELECT") and ".Q AS Q" in script:
                ready[self.name].set()
                if not release[self.name].wait(30):
                    raise RuntimeError("coordination timed out")
            return super().run(script)

    def query(name):
        try:
            with PausingSession(name) as s:
                answers[name] = run_plan(synalog.plan(sources[name], "R", engine="psql"), s)[1]
        except Exception as e:  # noqa: BLE001 - reported by the assertion
            answers[name] = e

    admin.execute("DROP TABLE IF EXISTS synalog_home.Q")
    threads = {name: threading.Thread(target=query, args=(name,)) for name in sources}
    threads["A"].start()
    assert ready["A"].wait(30), answers
    threads["B"].start()
    assert not ready["B"].wait(1), "B built its table while A was reading it"
    release["A"].set()
    threads["A"].join(30)
    assert ready["B"].wait(30), answers
    release["B"].set()
    threads["B"].join(30)
    assert answers == {"A": [(1,)], "B": [(2,)]}


def test_a_new_record_type_is_created_once(admin):
    """A run that creates a type does not hold up, nor fail, another that
    needs the same one."""
    import synalog
    from synalog.runners import PsqlSession, run_plan

    plan = synalog.plan(f"Q(r: {{f_{uuid.uuid4().hex[:8]}: 1}});", "Q", engine="psql")
    answers = []

    class NestedSession(PsqlSession):
        """Another run of the plan goes from start to end within this one."""

        def run(self, script):
            if script.lstrip().startswith("SELECT"):
                with PsqlSession(_connection()) as other:
                    other.cur.execute("SET lock_timeout = '10s'")
                    answers.append(run_plan(plan, other)[1])
            return super().run(script)

    with NestedSession(_connection()) as s:
        answers.append(run_plan(plan, s)[1])
    assert len(answers) == 2 and answers[0] == answers[1]


def test_plan_reads_one_snapshot(admin):
    """A source updated between the steps of a plan is read in one version."""
    import synalog
    from synalog.runners import PsqlSession, run_plan

    table = f"snapshot_source_{uuid.uuid4().hex[:8]}"
    admin.execute(f"CREATE TABLE {table} (x integer)")
    try:
        admin.execute(f"INSERT INTO {table} VALUES (1)")
        source = (
            f"@Ground(Q); Source(x:) :- {table}(x:); Q(x:) :- Source(x:);"
            " R(old: x, new: y) :- Q(x:), Source(x: y);"
        )

        class UpdatingSession(PsqlSession):
            """Another session updates the source before the final SELECT."""

            def run(self, script):
                if script.lstrip().startswith("SELECT") and "AS old" in script:
                    admin.execute(f"UPDATE {table} SET x = 2")
                return super().run(script)

        with UpdatingSession(_connection()) as s:
            assert run_plan(synalog.plan(source, "R", engine="psql"), s)[1] == [(1, 1)]
    finally:
        admin.execute(f"DROP TABLE {table}")


def test_read_only_session_runs_a_query(admin):
    """A role whose transactions are read-only runs a query that writes no
    table, on a database Synalog never set up: the session's setup writes
    nothing it must."""
    import synalog
    from synalog.runners import PsqlSession, run_plan

    suffix = uuid.uuid4().hex[:8]
    role, database = f"synalog_reader_{suffix}", f"synalog_read_only_{suffix}"
    admin.execute(f"CREATE ROLE {role} LOGIN PASSWORD 'reader'")
    admin.execute(f"CREATE DATABASE {database}")
    try:
        admin.execute(f"ALTER ROLE {role} SET default_transaction_read_only = on")
        steps = synalog.plan("Q(x: 1);", "Q", engine="psql")
        with PsqlSession(_connection(role, "reader") | {"database": database}) as s:
            assert run_plan(steps, s)[1] == [(1,)]
    finally:
        admin.execute(f"DROP DATABASE {database}")
        admin.execute(f"DROP ROLE {role}")
