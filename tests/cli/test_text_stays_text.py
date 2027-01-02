"""A program's text never changes the SQL around it, on any engine.

Each program is compiled with plain strings, then with strings made to break
out of their quotes or to be read as a part of a template: what is outside the
quotes must be the same SQL.
"""

from __future__ import annotations

import random
import re

import pytest

import synalog

ENGINES = ["duckdb", "sqlite", "psql", "mysql", "clickhouse", "trino", "presto", "databricks", "bigquery"]

HOSTILE = [
    "{0}", "{1}", "{2}", "{}", "{left}", "{right}", "{name}", "{body}", "{arg}", "{value}", "%s", "'", "''", "\\", "\\'",
    "`", "--", "/*", "*/ x", "${x}", "$$", "#", "E'", "\n", "\r\n  a", ";", "' || 'x", "{0}{1}'", "\\\\'", "null",
    "/* overflow */", "synalog_v",
]  # fmt: skip

#: `@` is a string.
PROGRAMS = [
    "Q(x: @ ++ @, y: @ == @, z: @ < @, i: @ is @, n: @ in [@, @]);",
    "Q(x:) :- x in [@, @], x != @;",
    "Q(x: {a: @, b: [@]}, y: [{a: [@]}, {a: [@]}]);",
    "Q(y: [[@], [@]], z: [@] in [[@], [@]]);",
    "Q(x: (if @ == @ then @ else @));",
    "Q(x: Replace(@, @, @), y: Substr(@, 1, 2), z: Lpad(@, 5, @), l: Length(@), r: Repeat(@, 2));",
    "Q(x: StartsWith(@, @), y: EndsWith(@, @), z: Strpos(@, @), l: Like(@, @), g: Greatest(@, @));",
    "Q(x: Levenshtein(@, @), y: JaroWinkler(@, @), z: Split(@, @), j: Join([@, @], @));",
    "Q(x: RegexpExtract(@, @), y: RegexpReplace(@, @, @), z: RegexpContains(@, @));",
    'Q(x: Format("%s-%s", @, @), y: Upper(@), c: Coalesce(@, @), t: TryCast(@, "BIGINT"), n: ToInt64(@));',
    "Q(x: Sort([@, @]), y: Unique([@, @]), z: Element([@, @], 1), s: Size([@]));",
    "T(a: @, b: @);\nQ(x? List= a, y? Set= b, z? ArgMax= a -> b, n? Count= a, m? Mode= b) distinct :- T(a:, b:);",
    "T(a: @);\nT(a: @);\nP(a:) distinct :- T(a:), a != @;\nQ(a:, b: Max{x :- x in [@, a]}) :- P(a:), ~T(a: @);",
    'F(x) = x ++ @;\n@OrderBy(Q, "x");\nQ(x: F(@));',
    '@DefineFlag("f", @);\nQ(x: FlagValue("f"));',
]


def outside_quotes(sql: str, engine: str) -> str:
    """The SQL, each quoted text as one `Q`."""
    out, i = [], 0
    while i < len(sql):
        if sql[i] not in "'\"`":
            out.append(sql[i])
            i += 1
            continue
        quote, escapes = sql[i], engine in ("databricks", "bigquery", "clickhouse")
        if engine == "psql" and quote == "'" and out and out[-1] == "E":
            escapes = True
            out.pop()
        i += 1
        while True:
            assert i < len(sql), f"a quote never closes: {sql}"
            if escapes and sql[i] == "\\":
                i += 2
            elif sql[i] == quote and sql[i + 1 : i + 2] == quote:
                i += 2
            elif sql[i] == quote:
                break
            else:
                i += 1
        out.append("Q")
        i += 1
    return re.sub(r"\s+", " ", "".join(out))


def compiled(program: str, strings: list[str], engine: str) -> str:
    parts = program.split("@")
    # `@OrderBy`, `@DefineFlag`: a directive, not a string.
    source, texts = parts[0], iter(strings)
    for part in parts[1:]:
        source += f"@{part}" if part[:1].isupper() else f'"""{next(texts)}"""{part}'
    return outside_quotes(synalog.compile(source, "Q", engine=engine), engine)


@pytest.mark.parametrize("engine", ENGINES)
@pytest.mark.parametrize("program", PROGRAMS)
def test_the_sql_around_a_text_is_the_same(engine, program):
    if engine == "bigquery" and "[[" in program:
        pytest.skip("BigQuery has no list of lists")
    count = len(re.findall(r"@(?![A-Z])", program))
    plain = compiled(program, [f"text{i}" for i in range(count)], engine)
    rng = random.Random(program)
    for _ in range(12):
        strings = [rng.choice(HOSTILE) for _ in range(count)]
        assert compiled(program, strings, engine) == plain, strings
