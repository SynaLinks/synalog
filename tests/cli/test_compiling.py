"""`compile` in a project: the SQL is for the types its database has."""

import pytest

import synalog

SOURCE = "Q(n:) :- orders(n:), n ~ Int;\nS(v: ToInt64(s)) :- orders(s:);\nConstant(v: 1);\n"
TYPES = {"orders": {"s": "Str"}}


class Described:
    """A server whose table `orders` has a text column."""

    def __init__(self):
        self.asked = []

    def __enter__(self):
        return self

    def __exit__(self, *_):
        pass

    def run(self, sql):
        self.asked.append(sql)
        return ["name", "type"], [("s", "String")]


@pytest.fixture
def server(tmp_path, monkeypatch):
    (tmp_path / "synalog.toml").write_text('[connection]\nengine = "clickhouse"\nhost = "db"\n')
    monkeypatch.chdir(tmp_path)
    monkeypatch.setenv("SYNALOG_CLICKHOUSE_PASSWORD", "unused")
    described = Described()
    monkeypatch.setattr("synalog.compiling.session", lambda engine, connection: described)
    return described


def test_the_types_are_the_database_s(server):
    known = {"engine": "clickhouse", "types": TYPES}
    assert synalog.compile(SOURCE, "S") == synalog.compile(SOURCE, "S", **known)
    assert synalog.compile(SOURCE, "S") != synalog.compile(SOURCE, "S", engine="clickhouse", types={})
    assert synalog.compile_many(SOURCE, ["S"]) == {"S": synalog.compile(SOURCE, "S")}
    assert synalog.compile_all(SOURCE)["S"] == synalog.compile(SOURCE, "S")
    assert synalog.search(SOURCE, "S", "1") == synalog.search(SOURCE, "S", "1", **known)
    assert all(sql.startswith("DESCRIBE orders") for sql in server.asked)


def test_the_types_of_a_column_in_backticks():
    source = "S(v: ToInt64(x)) :- orders(`Order ID`: x);"
    plain, text = (synalog.compile(source, "S", engine="clickhouse", types=t) for t in ({}, {"orders": {"Order ID": "Str"}}))
    assert plain != text


def test_the_database_is_asked_only_when_it_matters(server):
    synalog.compile("Constant(v: 1);", "Constant")
    synalog.compile(SOURCE, "S", types=TYPES)
    synalog.compile(SOURCE, "S", engine="psql")  # the project's is another
    assert server.asked == []


def test_a_database_out_of_reach_is_an_error(server, monkeypatch):
    def refused(engine, connection):
        raise ConnectionError("refused")

    monkeypatch.setattr("synalog.compiling.session", refused)
    with pytest.raises(ConnectionError):
        synalog.compile(SOURCE, "S")


def test_the_searches_of_assertions_are_for_the_types_too(server):
    source = 'T(s:) :- orders(s:);\nP(v: ToInt64(s)) :- T(s:);\n@Assert(P, positive: "∀ v, P v → v > 0");\n'
    known = {"engine": "clickhouse", "types": TYPES}
    sql = synalog.counterexamples(source, "P", "positive")
    assert sql == synalog.counterexamples(source, "P", "positive", **known)
    assert sql != synalog.counterexamples(source, "P", "positive", engine="clickhouse", types={})
    assert synalog.counterexamples_all(source) == synalog.counterexamples_all(source, **known) == {("P", "positive"): sql}
    assert synalog.compile_many(source, ["P", "T"]) == synalog.compile_all(source, **known)
