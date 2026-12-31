"""What synalog refuses through its Python API only: a message that names an
engine, or a file that a program of tests/programs cannot be."""

import pytest

import synalog

ENGINES = ["sqlite", "duckdb", "psql", "bigquery", "trino", "presto", "databricks", "clickhouse", "mysql"]


def refusal(call, *args, **options):
    with pytest.raises(ValueError) as refused:
        call(*args, **options)
    return str(refused.value)


# These engines have no `printf`: synalog writes the format out itself.
@pytest.mark.parametrize("engine", ["psql", "trino", "presto", "mysql"])
@pytest.mark.parametrize(
    "call, message",
    [
        ('Format("%s %s", 1)', "Format expects 2 argument(s) for its placeholders, got 1"),
        ('Format("%x", 1)', "Format on this engine supports %s, %d and %f placeholders"),
        ('Format("%s" ++ "%s", 1, 2)', "Format on this engine requires a literal format string"),
    ],
)
def test_a_format_that_cannot_be_written_out(engine, call, message):
    assert message in refusal(synalog.compile, f"Q(x: {call});", "Q", engine=engine)


@pytest.mark.parametrize("engine", [e for e in ENGINES if e != "duckdb"])
def test_a_function_of_duckdb_alone(engine):
    message = refusal(synalog.compile, "Q(x: UniqueNumber());", "Q", engine=engine)
    assert f"'UniqueNumber' does not run on {engine}, only on duckdb" in message


@pytest.mark.parametrize("call", [synalog.compile, synalog.plan])
def test_an_unknown_engine(call):
    message = refusal(call, "Q(x: 1);", "Q", engine="oracle")
    assert "Unsupported engine 'oracle'. Supported engines: " in message
    assert all(engine in message for engine in ENGINES)


def test_a_proof_on_an_engine_without_one():
    source = "Q(x:) :- t(x:), x > 1;\n@Assert(Q, s: '∀ x, Q x → x > 0');"
    detail = synalog.prove(source, "Q", "s", engine="bigquery")["detail"]
    assert detail.startswith("proofs follow the queries of ") and "not of bigquery" in detail


def test_a_proof_of_what_a_limit_keeps():
    source = "Q(x:) :- t(x:), x > 1;\n@Limit(Q, 1);\n@Assert(Q, s: '∀ x, Q x → x > 0');"
    assert "which rows @Limit(Q) keeps is not followed" in synalog.prove(source, "Q", "s")["detail"]


def test_a_proof_with_too_many_digits():
    source = "Q(x:) :- t(x:), x > 0.12345678901234567890123;\n@Assert(Q, s: '∀ x, Q x → x > 0');"
    assert "has more digits than every engine keeps" in synalog.prove(source, "Q", "s")["detail"]


def test_an_imported_file_that_is_no_text(tmp_path):
    (tmp_path / "bad.l").write_bytes(b'P(x: "\xff");')
    message = refusal(synalog.compile, "import bad.P;\nQ(x:) :- P(x:);", "Q", import_root=[str(tmp_path)])
    assert "Failed to read file" in message and "UTF-8" in message
