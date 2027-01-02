"""Google's reference implementation of BigQuery's SQL: GoogleSQL's
`execute_query` (github.com/google/googlesql), the judge of the queries that the
BigQuery emulator gets wrong (see `pytest_runtest_call` in conftest.py).

It runs queries, and is no BigQuery: no dataset, no JavaScript, no client. What
it cannot run is `Unjudged`, and left to the emulator.
"""

from __future__ import annotations

import datetime
import functools
import hashlib
import os
import platform
import re
import subprocess
import tempfile
import urllib.request
from decimal import Decimal
from pathlib import Path

from synalog.runners import BigQuerySession

VERSION = "2026.12.3"
#: The file of each platform and its SHA-256.
FILES = {
    ("Linux", "x86_64"): ("execute_query_linux", "4808f5af785e8a60ad3a6359fafd0cbe1566140ba6ec9870627525fc13c4016b"),
    ("Darwin", "arm64"): ("execute_query_macos", "34557ee604b7d4c776f07c907406c2796aeacc531d804673ddf4da28fa2bd46b"),
}
FOLDER = Path(__file__).parents[2] / ".cache" / "googlesql" / VERSION

#: What needs a dataset, or JavaScript.
NOT_A_QUERY = re.compile(r"^\s*(CREATE (?!TEMP FUNCTION)|DROP |INSERT |DELETE |UPDATE |DECLARE )|^CREATE TEMP FUNCTION .* LANGUAGE js ", re.MULTILINE)


class Unjudged(BaseException):
    """A query the tool cannot run. Not an `Exception`: a test that expects its
    query to fail must not take it for that failure."""


@functools.cache
def tool() -> Path:
    """The tool, downloaded once."""
    file = FILES.get((platform.system(), platform.machine()))
    if file is None:
        raise Unjudged(f"GoogleSQL has no build for {platform.system()} {platform.machine()}")
    name, digest = file
    path = FOLDER / name
    if not path.exists():
        url = f"https://github.com/google/googlesql/releases/download/{VERSION}/{name}"
        with urllib.request.urlopen(url, timeout=300) as response:
            content = response.read()
        if (found := hashlib.sha256(content).hexdigest()) != digest:
            raise RuntimeError(f"{url}: SHA-256 {found}, expected {digest}")
        FOLDER.mkdir(parents=True, exist_ok=True)
        # Renamed once whole: another worker may be looking for it.
        with tempfile.NamedTemporaryFile(dir=FOLDER, delete=False) as part:
            part.write(content)
        os.chmod(part.name, 0o755)
        os.replace(part.name, path)
    return path


def _execute(sql: str, *options: str) -> str:
    command = [str(tool()), "--product_mode=external", *options, "--", sql]
    done = subprocess.run(command, capture_output=True, text=True, timeout=120)
    return done.stdout + done.stderr


def query(sql: str) -> tuple[list[str], list[tuple]]:
    """The columns and rows of a query, its values as BigQuery's client gives them."""
    if (other := NOT_A_QUERY.search(sql)) is not None:
        raise Unjudged(f"not a query: {other[0].strip()}")
    rows = _rows(_execute(sql, "--mode=execute", "--output_mode=textproto"))
    if not rows:
        # Nothing is written for no row, nor for an error, which its tables tell.
        table = _execute(sql, "--mode=execute")
        if (error := re.search(r"^ERROR: .*", table, re.MULTILINE | re.DOTALL)) is not None:
            if error[0].startswith("ERROR: OUT_OF_RANGE: "):
                raise RuntimeError(error[0])
            raise Unjudged(error[0])
        if len(re.findall("^│", table, re.MULTILINE)) > 1:
            raise Unjudged("rows it cannot write, as a null in a list")
    # Its rows leave the nulls out, and do not tell a date from a number: the
    # analysis has the type of each column.
    analysis = _execute(sql, "--mode=analyze")
    tree = analysis.rpartition("\n├─output_column_list=\n")[2].split("\n└─query=")[0]
    columns = re.findall(r"^│ [├└]─\S+ AS (.+) \[(.+)\]$", tree, re.MULTILINE)
    types = {name.strip("`"): _type(of) for name, of in columns}
    if not types:
        raise Unjudged(f"no column in its analysis: {analysis[:200]}")
    return list(types), [tuple(_record(row, types).values()) for row in rows]


_LINE = re.compile(r'^ *(?:(?P<close>\})|(?P<name>\w+)(?: (?P<open>\{)|: (?P<value>.*)))$')


def _rows(text: str) -> list[dict]:
    """The rows of its `textproto` output: each a dict of lists, a field of a
    list being written once per value."""
    inside = [{}]
    for line in text.splitlines():
        if (found := _LINE.match(line)) is None:
            return []
        if found["close"]:
            inside.pop()
            continue
        value = {} if found["open"] else found["value"]
        inside[-1].setdefault(found["name"], []).append(value)
        if found["open"]:
            inside.append(value)
    return inside[0].get("row", [])


def _record(row: dict, types: dict) -> dict:
    """A row or a record, whose fields are all known: it names one otherwise
    when the name does not suit it."""
    if not row.keys() <= types.keys():
        raise Unjudged(f"fields {list(row)} of {list(types)}")
    return {name: _value(row.get(name, []), of) for name, of in types.items()}


def _type(text: str):
    """A type: its name, `[type]` for a list, or `{field: type}` for a record."""
    found, rest = _read_type(text)
    assert not rest, f"{text}: {rest!r} is left"
    return found


def _read_type(text: str):
    if text.startswith("ARRAY<"):
        of, rest = _read_type(text[len("ARRAY<") :])
        return [of], rest.removeprefix(">")
    if text.startswith("STRUCT<"):
        fields, rest = {}, text[len("STRUCT<") :]
        while not rest.startswith(">"):
            quoted, plain, rest = re.match(r"(?:`([^`]*)`|(\w+)) (.*)", rest).groups()
            fields[quoted or plain], rest = _read_type(rest)
            rest = rest.removeprefix(", ")
        return fields, rest[1:]
    name = re.match(r"\w+", text)[0]
    return name, re.sub(r"^\([^)]*\)", "", text[len(name) :])


_ESCAPES = {"n": b"\n", "r": b"\r", "t": b"\t"}


def _bytes(text: str) -> bytes:
    """The bytes of a quoted string."""
    return b"".join(
        bytes([int(octal, 8)]) if octal else _ESCAPES.get(escaped, escaped.encode()) if escaped else plain.encode()
        for octal, escaped, plain in re.findall(r"\\([0-7]{3})|\\(.)|([^\\]+)", text[1:-1])
    )


def _value(values: list, of):
    """The value of a field, from those written for it: none is a null."""
    if isinstance(of, list):
        # BigQuery's client gives a null list as an empty one.
        return [_value([value], of[0]) for value in values]
    if not values:
        return None
    (value,) = values
    if isinstance(of, dict):
        return _record(value, of)
    if of == "STRING":
        return _bytes(value).decode()
    if of == "BOOL":
        return value == "true"
    if of == "INT64":
        return int(value)
    if of == "DOUBLE":
        return float(value)
    if of in ("NUMERIC", "BIGNUMERIC"):
        digits = int.from_bytes(_bytes(value), "little", signed=True)
        return Decimal(f"{digits}E-{9 if of == 'NUMERIC' else 38}")
    if of == "DATE":
        return datetime.date(1970, 1, 1) + datetime.timedelta(days=int(value))
    if of == "TIMESTAMP":
        return datetime.datetime(1970, 1, 1, tzinfo=datetime.timezone.utc) + datetime.timedelta(microseconds=int(value))
    raise Unjudged(f"a value of type {of}")


class GoogleSqlSession(BigQuerySession):
    """synalog's session, on the tool."""

    def __init__(self):
        self.client = self

    def query(self, sql: str):
        columns, rows = query(sql)
        schema = [type("Field", (), {"name": name}) for name in columns]
        result = type("Rows", (list,), {"schema": schema})(dict(zip(columns, row)) for row in rows)
        return type("Job", (), {"result": lambda _: result})()

    def get_table(self, name):
        raise Unjudged(f"no table: {name}")

    def close(self):
        pass
